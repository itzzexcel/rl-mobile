package radiant;

import android.media.AudioFormat;
import android.media.AudioTimestamp;
import android.media.AudioTrack;
import android.os.Build;
import java.lang.ref.WeakReference;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * Listens to the PCM that TIDAL hands to Android, right after each write. That audio plays a second or so later, so
 * beats are known before they sound, and the track's own clock tells which part is being heard, Bluetooth delay
 * included when Android reports it. The sound itself is never changed.
 */
public final class BeatTap {
    private static final int MAX_STREAMS = 4;
    private static final long CLOCK_POLL_NS = 250_000_000L;
    /** Older timestamps are not trusted. */
    private static final long CLOCK_MAX_AGE_NS = 10_000_000_000L;
    /** Clock corrections above this are taken at once; smaller ones are blended in. */
    private static final double CLOCK_JUMP_SEC = 0.06;

    /** One per AudioTrack, newest first. A crossfade has two playing at once. */
    private static final BeatTap[] streams = new BeatTap[MAX_STREAMS];

    private final WeakReference<AudioTrack> track;
    private final int channels;
    private final int encoding;
    private final int rate;
    private final int decimation;
    final BeatFeatures features;
    private float sum;
    private int summed;

    private final AudioTimestamp timestamp = new AudioTimestamp();
    private long lastPollNs;
    private boolean hasClock;
    /** Heard position in seconds minus the system clock in seconds. */
    private double clockOffset;

    private BeatTap(AudioTrack track) {
        this.track = new WeakReference<AudioTrack>(track);
        channels = Math.max(1, track.getChannelCount());
        encoding = track.getAudioFormat();
        rate = Math.max(1, track.getSampleRate());
        decimation = Math.max(1, Math.round(rate / 46000f));
        features = new BeatFeatures((float) rate / decimation);
    }

    /** Playback thread. {@code buffer} is already past the {@code written} bytes. */
    public static void onWrite(AudioTrack track, ByteBuffer buffer, int written) {
        if (written <= 0) return;
        try {
            streamOf(track).add(buffer, written);
        } catch (Throwable t) {
            // Visual only: playback must never fail because of it
        }
    }

    private static BeatTap streamOf(AudioTrack track) {
        synchronized (streams) {
            for (BeatTap s : streams) {
                if (s != null && s.track.get() == track) return s;
            }
            System.arraycopy(streams, 0, streams, 1, MAX_STREAMS - 1);
            return streams[0] = new BeatTap(track);
        }
    }

    /** The newest stream that is really playing, or null. */
    static BeatTap current() {
        synchronized (streams) {
            for (BeatTap s : streams) {
                if (s != null && s.isPlaying()) return s;
            }
        }
        return null;
    }

    private boolean isPlaying() {
        AudioTrack t = track.get();
        return t != null && t.getPlayState() == AudioTrack.PLAYSTATE_PLAYING && features.count() > 0;
    }

    private void add(ByteBuffer buffer, int written) {
        int bytes = bytesPerSample();
        if (bytes == 0) return;
        ByteBuffer b = buffer.duplicate().order(ByteOrder.LITTLE_ENDIAN);
        int end = buffer.position();
        for (int at = end - written; at + bytes * channels <= end; at += bytes * channels) {
            // The first two channels carry the beat
            float s = sample(b, at);
            if (channels > 1) s = (s + sample(b, at + bytes)) * 0.5f;
            sum += s;
            if (++summed == decimation) {
                features.add(sum / decimation);
                sum = 0f;
                summed = 0;
            }
        }
    }

    private int bytesPerSample() {
        if (encoding == AudioFormat.ENCODING_PCM_16BIT) return 2;
        if (encoding == AudioFormat.ENCODING_PCM_FLOAT) return 4;
        if (Build.VERSION.SDK_INT >= 31) {
            if (encoding == AudioFormat.ENCODING_PCM_24BIT_PACKED) return 3;
            if (encoding == AudioFormat.ENCODING_PCM_32BIT) return 4;
        }
        return 0; // compressed (Dolby passthrough): nothing to read
    }

    private float sample(ByteBuffer b, int at) {
        if (encoding == AudioFormat.ENCODING_PCM_16BIT) return b.getShort(at) / 32768f;
        if (encoding == AudioFormat.ENCODING_PCM_FLOAT) return b.getFloat(at);
        if (bytesPerSample() == 3) return ((b.get(at) & 0xFF) << 8 | (b.get(at + 1) & 0xFF) << 16 | b.get(at + 2) << 24) / 2147483648f;
        return b.getInt(at) / 2147483648f;
    }

    /** Seconds of this stream that have been heard, or negative while unknown. UI thread. */
    double heardSec(long nowNs) {
        if (!hasClock || nowNs - lastPollNs > CLOCK_POLL_NS) pollClock(nowNs);
        return hasClock ? clockOffset + nowNs * 1e-9 : -1.0;
    }

    private void pollClock(long nowNs) {
        AudioTrack t = track.get();
        // A gap in the polling means the picture was hidden or the music paused: start from a fresh reading
        if (nowNs - lastPollNs > CLOCK_POLL_NS * 8) hasClock = false;
        lastPollNs = nowNs;
        if (t == null) return;
        double measured;
        if (t.getTimestamp(timestamp) && timestamp.framePosition > 0 && Math.abs(nowNs - timestamp.nanoTime) < CLOCK_MAX_AGE_NS) {
            measured = (double) timestamp.framePosition / rate - timestamp.nanoTime * 1e-9;
        } else if (!hasClock) {
            long head = t.getPlaybackHeadPosition() & 0xFFFFFFFFL;
            if (head == 0) return;
            measured = (double) head / rate - nowNs * 1e-9;
        } else {
            return;
        }
        double off = measured - clockOffset;
        clockOffset = !hasClock || Math.abs(off) > CLOCK_JUMP_SEC ? measured : clockOffset + off * 0.2;
        hasClock = true;
    }

    /** Forget the clock, for when playback stops or resumes. */
    void loseClock() {
        hasClock = false;
    }
}

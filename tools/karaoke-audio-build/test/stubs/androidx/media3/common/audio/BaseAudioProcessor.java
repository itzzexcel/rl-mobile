package androidx.media3.common.audio;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;

/**
 * Functional JVM stand-in for Media3's BaseAudioProcessor (test harness only): same buffer
 * semantics as the real class (replaceOutputBuffer reuses one buffer, getOutput hands it over once).
 */
public abstract class BaseAudioProcessor implements AudioProcessor {
    protected AudioFormat inputAudioFormat = AudioFormat.NOT_SET;
    protected AudioFormat outputAudioFormat = AudioFormat.NOT_SET;
    private ByteBuffer buffer = EMPTY_BUFFER;
    private ByteBuffer outputBuffer = EMPTY_BUFFER;
    private boolean inputEnded;
    /** Incremented whenever unconsumed output gets replaced (would be lost audio in Media3). */
    public int lostOutputBuffers = 0;

    @Override
    public final AudioFormat configure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException {
        this.inputAudioFormat = inputAudioFormat;
        this.outputAudioFormat = onConfigure(inputAudioFormat);
        return outputAudioFormat;
    }

    @Override
    public boolean isActive() {
        return outputAudioFormat != AudioFormat.NOT_SET;
    }

    @Override
    public final void queueEndOfStream() {
        inputEnded = true;
        onQueueEndOfStream();
    }

    @Override
    public ByteBuffer getOutput() {
        ByteBuffer out = outputBuffer;
        outputBuffer = EMPTY_BUFFER;
        return out;
    }

    @Override
    public boolean isEnded() {
        return inputEnded && outputBuffer == EMPTY_BUFFER;
    }

    @Override
    public final void flush() {
        outputBuffer = EMPTY_BUFFER;
        inputEnded = false;
        onFlush();
    }

    @Override
    public final void reset() {
        flush();
        buffer = EMPTY_BUFFER;
        inputAudioFormat = AudioFormat.NOT_SET;
        outputAudioFormat = AudioFormat.NOT_SET;
        onReset();
    }

    public AudioFormat onConfigure(AudioFormat inputAudioFormat) throws UnhandledAudioFormatException {
        return AudioFormat.NOT_SET;
    }

    public void onQueueEndOfStream() {
    }

    public void onFlush() {
    }

    public void onReset() {
    }

    public final ByteBuffer replaceOutputBuffer(int count) {
        if (outputBuffer != EMPTY_BUFFER && outputBuffer.hasRemaining()) {
            lostOutputBuffers++;
        }
        if (buffer.capacity() < count) {
            buffer = ByteBuffer.allocateDirect(count).order(ByteOrder.nativeOrder());
        } else {
            buffer.clear();
        }
        outputBuffer = buffer;
        return buffer;
    }
}

package radiant;

import java.util.Arrays;

/**
 * Finds the beats of the song around the current moment, whatever the style: tempo and beat positions together, from
 * the last seconds and the audio that is buffered but not heard yet. Port of reactivo's desktop RhythmTracker.
 */
final class BeatTracker {
    static final int PAST = 350; // ~8s
    static final int FUTURE = 130; // ~3s, usually less is buffered
    private static final int WINDOW = PAST + FUTURE;
    /** Beats between 0.4s and 0.8s (150 to 75 BPM); faster or slower tempos land here one octave away. */
    private static final double MIN_PERIOD_SEC = 0.4;
    private static final double MAX_PERIOD_SEC = 0.8;
    private static final double DEFAULT_PERIOD_SEC = 0.5;
    private static final int TEMPO_STEP = 20;
    private static final int TEMPO_REACH = 130;
    private static final int TEMPOS = 64;
    private static final float TEMPO_WEIGHT = 0.45f;
    /** Every beat may be up to this many tempo steps (~9%) faster or slower than the last, at a growing cost. */
    private static final int DRIFT_STEPS = 8;
    private static final double DRIFT_COST = 40;
    /** Cost of a sudden change to any other tempo. */
    private static final float JUMP_COST = 1.6f;
    /** Hard limit between accents. More than three flashes per second look like a strobe and can trigger seizures. */
    static final double MIN_ACCENT_GAP_SEC = 0.36;
    /** Syncopated hits: how strong they must be next to the beats, how much of a beat apart, and how big they get. */
    private static final float OFFBEAT_MIN_HIT = 0.55f;
    private static final float OFFBEAT_GAP = 0.7f;
    private static final float OFFBEAT_STRENGTH = 0.85f;
    /** Hits below this share of the song's usual strong hit are not shown, so a bridge without drums stays calm. */
    private static final float MIN_VISIBLE_HIT = 0.25f;
    /** A song whose kick reaches this has drums: there only the kick makes accents, not voices or guitars. */
    private static final float DRUMS_KICK_REFERENCE = 0.3f;
    /** Keeps near silence from being amplified into accents. */
    private static final float MIN_KICK_REFERENCE = 0.05f;
    private static final float MIN_ENERGY_REFERENCE = 0.01f;
    private static final float RIPPLE = 0.08f;
    /** The loudest parts of a song are forgotten slowly, because tracks may follow each other without a break. */
    private static final double SONG_MEMORY_SEC = 60;

    /** Accents found by the last {@link #update}, in time order. */
    int accentCount;
    final double[] accentFrame = new double[WINDOW];
    final float[] accentStrength = new float[WINDOW];
    final float[] accentPeriod = new float[WINDOW];
    /** Usual bass loudness, to compare the current one with. */
    float bassReference = MIN_ENERGY_REFERENCE;
    float voiceReference = MIN_ENERGY_REFERENCE;
    float kickReference = MIN_KICK_REFERENCE;
    /** Loudness of the strongest part of the song so far. */
    float songEnergy = MIN_ENERGY_REFERENCE;

    private final BeatFeatures source;
    private final double fps;
    private int length;
    private int lastEnd;
    private float songKick;
    private float songRise;
    private float songHit;
    private float hitReference = 1f;
    private float energyReference = MIN_ENERGY_REFERENCE;
    private final double[] gaps = new double[TEMPOS];
    private final float[] driftCost = new float[DRIFT_STEPS + 1];
    private final float[] onsets = new float[WINDOW];
    private final float[] kicks = new float[WINDOW];
    private final float[] rises = new float[WINDOW];
    private final float[] energies = new float[WINDOW];
    private final float[] basses = new float[WINDOW];
    private final float[] voices = new float[WINDOW];
    private final float[] hits = new float[WINDOW];
    private final float[] accents = new float[WINDOW];
    private final float[] periods = new float[WINDOW];
    private final float[] tempoScores = new float[(WINDOW / TEMPO_STEP + 2) * TEMPOS];
    private final float[] similarity;
    private final float[] scores = new float[WINDOW * TEMPOS];
    private final byte[] cameFrom = new byte[WINDOW * TEMPOS];
    private final int[] best = new int[WINDOW];
    private final int[] beats = new int[WINDOW];
    private int beatCount;

    BeatTracker(BeatFeatures source) {
        this.source = source;
        fps = source.framesPerSec;
        similarity = new float[(int) Math.ceil(MAX_PERIOD_SEC * fps * 4) + 3];
        double step = Math.log(MAX_PERIOD_SEC / MIN_PERIOD_SEC) / (TEMPOS - 1);
        for (int t = 0; t < TEMPOS; t++) gaps[t] = MIN_PERIOD_SEC * fps * Math.exp(t * step);
        for (int d = 0; d <= DRIFT_STEPS; d++) driftCost[d] = (float) (DRIFT_COST * (d * step) * (d * step));
    }

    /** Looks at everything around {@code center} and refreshes the accents. */
    void update(int center) {
        int end = Math.min(source.count(), center + FUTURE);
        int first = Math.max(0, center - PAST);
        length = end - first;
        accentCount = 0;
        if (length < 3 * fps) return;

        for (int i = 0; i < length; i++) {
            energies[i] = source.energy(first + i);
            kicks[i] = source.kick(first + i);
            basses[i] = source.bass(first + i);
            voices[i] = source.voice(first + i);
            float before = source.energy(first + i - 2);
            // Held low notes make the loudness ripple a little; that is not a hit
            rises[i] = before > 0 ? Math.max(0f, energies[i] * (1f - RIPPLE) - before) : 0f;
        }
        energyReference = reference(energies, MIN_ENERGY_REFERENCE * 2) * 0.7f;
        bassReference = reference(basses, MIN_ENERGY_REFERENCE / 4) * 0.7f;
        voiceReference = reference(voices, MIN_ENERGY_REFERENCE / 4) * 0.7f;
        float kickReference = reference(kicks, MIN_KICK_REFERENCE);
        float riseReference = reference(rises, MIN_ENERGY_REFERENCE);
        float kept = (float) Math.exp(-Math.max(0, end - lastEnd) / (SONG_MEMORY_SEC * fps));
        lastEnd = end;
        songKick = Math.max(songKick * kept, kickReference);
        this.kickReference = songKick;
        songRise = Math.max(songRise * kept, riseReference);
        songHit *= kept;
        songEnergy = Math.max(songEnergy * kept, energyReference);
        float drumless = Math.max(0f, 1f - songKick / DRUMS_KICK_REFERENCE);
        for (int i = 0; i < length; i++) {
            // Drums and bass lead; the overall rise carries songs without them (guitars, pianos, claps)
            onsets[i] = Math.min(1f, kicks[i] / kickReference * 0.6f + rises[i] / riseReference * 0.35f);
            hits[i] = kicks[i] / songKick * 0.6f + rises[i] / songRise * 0.35f * drumless;
        }
        measureTempos();
        placeBeats();
        placeAccents();
        for (int i = 0; i < length; i++) {
            if (accents[i] <= 0f) continue;
            int peak = peakNear(i);
            // Everything rests when the music does
            float level = Math.min(1f, energies[peak] / energyReference * 2.5f);
            accentFrame[accentCount] = first + refine(peak);
            accentStrength[accentCount] = accents[i] * level;
            accentPeriod[accentCount++] = (float) (periods[i] / fps);
        }
    }

    private float reference(float[] values, float floor) {
        double sum = 0;
        int n = 0;
        for (int i = 0; i < length; i++) {
            if (values[i] > 0) {
                sum += values[i] * values[i];
                n++;
            }
        }
        return (float) Math.max(floor, n > 0 ? Math.sqrt(sum / n) * 2.2 : 0);
    }

    /** Brightness of a hit given its share of a strong one: nothing below the threshold, then a smooth rise. */
    private static float visibleStrength(float hit) {
        float share = Math.min(1f, Math.max(0f, (hit - MIN_VISIBLE_HIT) / (1f - MIN_VISIBLE_HIT)));
        return share > 0 ? (float) (0.15 + 0.85 * Math.pow(share, 0.8)) : 0f;
    }

    /** How well each tempo repeats around each point of the window. */
    private void measureTempos() {
        int minLag = (int) Math.floor(gaps[0]);
        int maxLag = similarity.length - 2;
        for (int point = 0; point * TEMPO_STEP < length + TEMPO_STEP; point++) {
            int start = Math.min(length - (int) fps, Math.max(0, point * TEMPO_STEP - TEMPO_REACH));
            int stopAt = Math.min(length, point * TEMPO_STEP + TEMPO_REACH);
            float mean = 0f;
            for (int i = start; i < stopAt; i++) mean += onsets[i];
            mean /= stopAt - start;
            float power = 1e-3f;
            for (int i = start; i < stopAt; i++) power += (onsets[i] - mean) * (onsets[i] - mean);
            power /= stopAt - start;

            for (int lag = minLag; lag <= maxLag; lag++) {
                int stop = Math.min(stopAt, length - lag);
                float sum = 0f;
                for (int i = start; i < stop; i++) sum += (onsets[i] - mean) * (onsets[i + lag] - mean);
                similarity[lag] = stop - start > TEMPO_REACH / 2 ? sum / (stop - start) / power : 0f;
            }
            for (int tempo = 0; tempo < TEMPOS; tempo++) {
                double gap = gaps[tempo];
                double octave = Math.log(gap / fps / DEFAULT_PERIOD_SEC) / Math.log(2);
                double score = (at(gap) + at(gap * 2) + at(gap * 4) * 0.7) * Math.exp(-0.5 * octave * octave);
                tempoScores[point * TEMPOS + tempo] = (float) score * TEMPO_WEIGHT;
            }
        }
    }

    private float at(double lag) {
        int low = Math.min((int) lag, similarity.length - 2);
        return (float) (similarity[low] + (similarity[low + 1] - similarity[low]) * (lag - low));
    }

    /**
     * Dynamic programming over beats and tempo together: the chain that lands on the most hits while the time between
     * beats changes little. Deciding both at once lets it follow songs that speed up, slow down or jump.
     */
    private void placeBeats() {
        for (int i = 0; i < length; i++) {
            // Hits smeared over neighbouring frames still count
            float hit = onsets[i] + 0.4f * ((i > 0 ? onsets[i - 1] : 0f) + (i + 1 < length ? onsets[i + 1] : 0f));
            int point = Math.round((float) i / TEMPO_STEP) * TEMPOS;
            int bestHere = 0;
            for (int tempo = 0; tempo < TEMPOS; tempo++) {
                int before = i - (int) Math.round(gaps[tempo]);
                float score = 0f;
                int from = -1;
                if (before >= 0) {
                    int row = before * TEMPOS;
                    from = best[before];
                    score = scores[row + from] - JUMP_COST;
                    int last = Math.min(TEMPOS - 1, tempo + DRIFT_STEPS);
                    for (int other = Math.max(0, tempo - DRIFT_STEPS); other <= last; other++) {
                        float total = scores[row + other] - driftCost[Math.abs(other - tempo)];
                        if (total > score) {
                            score = total;
                            from = other;
                        }
                    }
                }
                // Weighted by the time each beat covers, otherwise fast tempos would win by having more beats
                float weight = (float) (gaps[tempo] / (DEFAULT_PERIOD_SEC * fps));
                int index = i * TEMPOS + tempo;
                scores[index] = score + (hit + tempoScores[point + tempo]) * weight;
                cameFrom[index] = (byte) from;
                if (scores[index] > scores[i * TEMPOS + bestHere]) bestHere = tempo;
            }
            best[i] = bestHere;
        }

        int beat = length - 1;
        for (int i = Math.max(0, length - (int) Math.ceil(gaps[TEMPOS - 1])); i < length; i++) {
            if (scores[i * TEMPOS + best[i]] > scores[beat * TEMPOS + best[beat]]) beat = i;
        }
        int tempo = best[beat];
        int filled = length;
        float[] strengths = new float[length];
        beatCount = 0;
        while (beat >= 0 && tempo >= 0) {
            strengths[beatCount] = hitAt(beat);
            beats[beatCount++] = beat;
            Arrays.fill(periods, beat, filled, (float) gaps[tempo]);
            filled = beat;
            int from = cameFrom[beat * TEMPOS + tempo];
            beat -= (int) Math.round(gaps[tempo]);
            tempo = from;
        }
        Arrays.fill(periods, 0, filled, filled < length ? periods[filled] : (float) (DEFAULT_PERIOD_SEC * fps));

        // The strongest fifth of the beats nearby counts as full strength
        Arrays.sort(strengths, 0, beatCount);
        float local = beatCount > 0 ? strengths[Math.min(beatCount - 1, (int) (beatCount * 0.8))] : 0f;
        songHit = Math.max(songHit, local);
        hitReference = Math.max(0.2f, Math.max(local, songHit * 0.8f));
    }

    /** Every beat that is really played gets an accent, and so do the strong hits between beats that belong to the groove. */
    private void placeAccents() {
        Arrays.fill(accents, 0, length, 0f);
        for (int b = 0; b < beatCount; b++) accents[beats[b]] = visibleStrength(relativeHit(beats[b]));

        // Strongest first, each one keeping its distance, so fast fills do not turn into flicker
        float ceiling = Float.MAX_VALUE;
        int ceilingAt = -1;
        while (true) {
            int pick = -1;
            for (int i = 2; i < length - 2; i++) {
                float h = hits[i];
                if (h < OFFBEAT_MIN_HIT * hitReference || h > ceiling || (h == ceiling && i <= ceilingAt)) continue;
                if (h <= hits[i - 1] || h < hits[i + 1] || h <= hits[i - 2] || h < hits[i + 2]) continue;
                if (pick < 0 || h > hits[pick]) pick = i;
            }
            if (pick < 0) return;
            ceiling = hits[pick];
            ceilingAt = pick;
            if (isGroove(pick) && isFree(pick)) accents[pick] = visibleStrength(relativeHit(pick)) * OFFBEAT_STRENGTH;
        }
    }

    private boolean isFree(int position) {
        int gap = (int) (periods[position] * OFFBEAT_GAP);
        int last = Math.min(length - 1, position + gap);
        for (int i = Math.max(0, position - gap); i <= last; i++) {
            if (accents[i] > 0) return false;
        }
        return true;
    }

    /** True when the hit comes back at the same place of a nearby bar, or stands out on its own. */
    private boolean isGroove(int position) {
        if (hits[position] >= hitReference) return true;
        for (int n = -4; n <= 4; n += 2) {
            if (n != 0 && hitAt(Math.round(position + n * periods[position])) >= OFFBEAT_MIN_HIT * hitReference) return true;
        }
        return false;
    }

    private float relativeHit(int position) {
        return Math.min(1f, hitAt(position) / hitReference);
    }

    private float hitAt(int beat) {
        float hit = 0f;
        for (int i = Math.max(0, beat - 2); i <= Math.min(length - 1, beat + 2); i++) hit = Math.max(hit, hits[i]);
        return hit;
    }

    /** The beat grid can be a frame or two away from the hit that is really heard. */
    private int peakNear(int position) {
        int peak = position;
        for (int i = Math.max(0, position - 2); i <= Math.min(length - 1, position + 2); i++) {
            if (hits[i] > hits[peak]) peak = i;
        }
        return peak;
    }

    /** Position of a peak between frames. */
    private double refine(int peak) {
        if (peak < 1 || peak + 1 >= length) return peak;
        double before = hits[peak - 1];
        double after = hits[peak + 1];
        double curve = before - 2 * hits[peak] + after;
        return curve < 0 ? peak + Math.max(-0.5, Math.min(0.5, 0.5 * (before - after) / curve)) : peak;
    }
}

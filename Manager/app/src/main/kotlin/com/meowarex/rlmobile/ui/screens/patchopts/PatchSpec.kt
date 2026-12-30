package com.meowarex.rlmobile.ui.screens.patchopts

import com.meowarex.rlmobile.nothing.NothingPhone
import android.content.Context
import android.os.Build
import androidx.compose.runtime.Immutable
import androidx.compose.runtime.Stable
import kotlinx.serialization.SerialName
import kotlinx.serialization.Serializable
import kotlinx.serialization.json.Json
import kotlin.math.roundToInt

@Serializable
data class PatchManifest(
    val version: Int = 1,
    val patches: List<PatchSpec> = emptyList(),
)

@Immutable
@Serializable
data class PatchSpec(
    val id: String,
    val order: Int = 0,
    val fileNames: List<String> = emptyList(),
    val extensionFiles: List<String> = emptyList(),
    val title: String,
    val description: String = "",
    @SerialName("default") val defaultEnabled: Boolean = false,
    /** ids of patches that get force-enabled when this one is enabled. */
    val requires: List<String> = emptyList(),
    /** ids of patches that get force-disabled when this one is enabled. */
    val disables: List<String> = emptyList(),
    val variants: List<VariantSpec> = emptyList(),
    val defaultVariantIndex: Int = 0,
    val advancedOptions: List<OptionSpec> = emptyList(),
    val category: String = CATEGORY_PATCH,
    val pathLocked: Boolean = false,
    /** Only works under these package names */
    val packageNames: List<String> = emptyList(),
    /** Watchapp shown under an integration. */
    val companionApp: CompanionAppSpec? = null,
    /** selectedVariants key, new one when the variants get reshaped */
    val variantKey: String? = null,
    /** Old variant index to new variant + toggles, once */
    val legacyVariants: Map<Int, LegacyVariant> = emptyMap(),
) {
    val isIntegration: Boolean get() = category == CATEGORY_INTEGRATION

    companion object {
        const val CATEGORY_PATCH = "patch"
        const val CATEGORY_INTEGRATION = "integration"
    }
}

/** Where an old variant choice lands now */
@Immutable
@Serializable
data class LegacyVariant(
    val variant: Int = 0,
    val toggles: Map<String, Boolean> = emptyMap(),
)

val PatchSpec.variantStoreKey: String get() = variantKey ?: id

@Immutable
@Serializable
data class CompanionAppSpec(
    val installTitle: String = "",
    val customizeTitle: String = "",
    /** Pebble appstore id. */
    val storeId: String? = null,
    /** Appstore feed url. */
    val storeSource: String? = null,
)

@Immutable
@Serializable
data class VariantSpec(
    val title: String,
    val fileNames: List<String> = emptyList(),
    val extensionFiles: List<String> = emptyList(),
    val enabled: Boolean = true,
    /**
     * Hidden from the picker on devices below this API level (AGSL needs 33)
     */
    val minSdk: Int = 0,
) {
    val supportedHere: Boolean get() = Build.VERSION.SDK_INT >= minSdk
}

/** A single advanced option. Discriminated by `"type"` in JSON. */
@Serializable
sealed interface OptionSpec {
    val key: String
    val title: String
    val description: String

    @Immutable
    @Serializable
    @SerialName("toggle")
    data class Toggle(
        override val key: String,
        override val title: String,
        override val description: String = "",
        val default: Boolean = false,
        /** Patch files applied only while this toggle is on (and its patch is enabled). */
        val fileNames: List<String> = emptyList(),
        /** Helper smali extracted only while this toggle is on. */
        val extensionFiles: List<String> = emptyList(),
        /** Render inline beneath the variant selector instead of inside the advanced sheet. */
        val inline: Boolean = false,
        /** Greyed out (with the lock dialog) unless this variant index is the selected one. */
        val requiresVariant: Int? = null,
        /** Greyed out unless the sibling option with this key is currently on. */
        val requiresOption: String? = null,
        /** Variant indices hidden from the picker while this toggle is on. */
        val hidesVariants: List<Int> = emptyList(),
        /** Variant title overrides (index -> title) applied while this toggle is on. */
        val relabelVariants: Map<Int, String> = emptyMap(),
        /** Placeholder name (without the surrounding `__`) baked into the `.patch` files. */
        val token: String? = null,
        /** Inline toggle above the variant picker */
        val aboveVariants: Boolean = false,
        /** Greyed out and pinned while this sibling toggle is on */
        val lockedByOption: String? = null,
        /** Pinned value, null means the default */
        val lockedValue: Boolean? = null,
        /** Patch files per variant, used while this toggle is on */
        val variantFileNames: Map<Int, List<String>> = emptyMap(),
        /** Patch files per variant, used while this toggle is off */
        val offVariantFileNames: Map<Int, List<String>> = emptyMap(),
    ) : OptionSpec

    @Immutable
    @Serializable
    @SerialName("slider")
    data class Slider(
        override val key: String,
        override val title: String,
        override val description: String = "",
        val default: Float = 0f,
        val min: Float = 0f,
        val max: Float = 100f,
        val steps: Int = 0,
        val displayAsPercent: Boolean = false,
        val unit: String? = null,
        /** Placeholder name (without the surrounding `__`) baked into the `.patch` files. */
        val token: String? = null,
        /** How the chosen value becomes the smali literal that replaces the token. */
        val encode: SmaliEncode? = null,
        /** Hidden unless this variant index is the selected one. */
        val requiresVariant: Int? = null,
    ) : OptionSpec {
        val valueRange: ClosedFloatingPointRange<Float> get() = min..max
    }

    @Immutable
    @Serializable
    @SerialName("choice")
    data class Choice(
        override val key: String,
        override val title: String = "",
        override val description: String = "",
        val entries: List<String> = emptyList(),
        val defaultIndex: Int = 0,
        val values: List<String> = emptyList(),
        val requiresOption: String? = null,
        val forceDropdown: Boolean = false,
        /** Render inline in the patch card instead of inside the advanced sheet */
        val inline: Boolean = false,
        val distinctFrom: String? = null,
        val token: String? = null,
    ) : OptionSpec

    @Immutable
    @Serializable
    @SerialName("color")
    data class Color(
        override val key: String,
        override val title: String = "",
        override val description: String = "",
        val default: Int = 0,
        /** Placeholder name (without the surrounding `__`) baked into the `.patch`/extension files. */
        val token: String? = null,
    ) : OptionSpec
}

val OptionSpec.isInline: Boolean
    get() = when (this) {
        is OptionSpec.Toggle -> inline
        is OptionSpec.Choice -> inline
        is OptionSpec.Slider, is OptionSpec.Color -> false
    }

@Serializable
enum class EncodeKind {
    @SerialName("floatBits")
    FloatBits,

    @SerialName("argbAlpha")
    ArgbAlpha,

    @SerialName("int")
    IntValue,
}

@Immutable
@Serializable
data class SmaliEncode(
    val kind: EncodeKind,
    val scale: Float = 1f,
) {
    fun encode(value: Float): String = when (kind) {
        // Float dp bit-pattern: const vX, <bits>; Dp.constructor-impl(F)F
        EncodeKind.FloatBits -> (value * scale).toRawBits().toString()
        // ARGB int with black RGB and a percentage-derived alpha: const vX, <argb>
        EncodeKind.ArgbAlpha -> ((value / 100f * 255f).roundToInt() shl 24).toString()
        // Plain (optionally scaled) integer literal.
        EncodeKind.IntValue -> (value * scale).roundToInt().toString()
    }
}

const val AVRCP_SEEK_PATCH_ID = "avrcp-seek"

val AVRCP_SEEK_PATCH_SPEC = PatchSpec(
    id = AVRCP_SEEK_PATCH_ID,
    order = 998,
    title = "Bluetooth Fast Forward / Rewind",
    description = "Exposes AVRCP Fast Forward & Rewind (±10s) on TIDAL's MediaSession for all seekable tracks. Nothing Headphone (1) paddle hold uses Nothing X instead, which needs notification access.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
)

const val BEAT_PULSE_PATCH_ID = "beat-pulse"

val BEAT_PULSE_PATCH_SPEC = PatchSpec(
    id = BEAT_PULSE_PATCH_ID,
    order = 997,
    title = "Beat Pulse",
    description = "The player background breathes with the beat of the song, in the style of Apple Music. Works with any player backdrop.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
    advancedOptions = listOf(
        OptionSpec.Slider(
            key = "strength",
            title = "Strength",
            description = "How far the background moves and lights up on each beat",
            default = 100f,
            min = 20f,
            max = 200f,
            steps = 17,
            displayAsPercent = true,
            token = "RL_BEAT_STRENGTH",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Slider(
            key = "offset",
            title = "Sync Offset",
            description = "Bluetooth delay is already compensated when Android reports it. Use a negative value if beats still show too early, a positive one if they show too late.",
            default = 0f,
            min = -500f,
            max = 500f,
            steps = 39,
            unit = "ms",
            token = "RL_BEAT_OFFSET",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
    ),
)

const val SMOOTH_LYRICS_PATCH_ID = "smooth-lyrics"

val SMOOTH_LYRICS_PATCH_SPEC = PatchSpec(
    id = SMOOTH_LYRICS_PATCH_ID,
    order = 997,
    title = "Smooth Lyrics",
    description = "Draws Radiant's syllable lyrics at your screen's full refresh rate. Replaces Rising Words and Lyrics Glow while Syllable sync is on.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
    advancedOptions = listOf(
        OptionSpec.Slider(
            key = "edge",
            title = "Edge Softness",
            description = "How wide the light's edge is as it runs through the words",
            default = 100f,
            min = 0f,
            max = 200f,
            steps = 19,
            displayAsPercent = true,
            token = "RL_SMOOTH_EDGE",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Slider(
            key = "lift",
            title = "Word Lift",
            description = "How far words rise as they are sung, and how much held notes swell",
            default = 100f,
            min = 0f,
            max = 200f,
            steps = 19,
            displayAsPercent = true,
            token = "RL_SMOOTH_LIFT",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Slider(
            key = "glow",
            title = "Held Note Glow",
            description = "How strongly held notes glow",
            default = 100f,
            min = 0f,
            max = 200f,
            steps = 19,
            displayAsPercent = true,
            token = "RL_SMOOTH_GLOW",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Slider(
            key = "unsung",
            title = "Unsung Brightness",
            description = "How bright words are before they are sung",
            default = 100f,
            min = 50f,
            max = 200f,
            steps = 14,
            displayAsPercent = true,
            token = "RL_SMOOTH_UNSUNG",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Slider(
            key = "fade",
            title = "Line Fade",
            description = "How much lines fade out the further they are from the current one",
            default = 100f,
            min = 0f,
            max = 200f,
            steps = 19,
            displayAsPercent = true,
            token = "RL_SMOOTH_FADE",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
        OptionSpec.Choice(
            key = "scroll",
            title = "Line Change",
            description = "Flowing moves the lines one after another. TIDAL keeps the original scroll.",
            entries = listOf("Flowing", "TIDAL"),
            values = listOf("0x1", "0x0"),
            defaultIndex = 0,
            token = "RL_SMOOTH_SCROLL",
        ),
        OptionSpec.Slider(
            key = "offset",
            title = "Sync Offset",
            description = "Use a positive value if the lyrics come too late, a negative one if they come too early",
            default = 0f,
            min = -500f,
            max = 500f,
            steps = 39,
            unit = "ms",
            token = "RL_SMOOTH_OFFSET",
            encode = SmaliEncode(EncodeKind.IntValue),
        ),
    ),
)

const val NOTHING_MODE_PATCH_ID = "nothing-mode"
const val NOTHING_TYPE_OPTION = "type"

/** Only offered on phones with Nothing OS. */
val NOTHING_MODE_PATCH_SPEC = PatchSpec(
    id = NOTHING_MODE_PATCH_ID,
    order = 997,
    title = "Nothing Mode",
    description = "Makes the player look like part of Nothing OS. Uses the typefaces that are already on your phone.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
    advancedOptions = listOf(
        OptionSpec.Choice(
            key = "background",
            title = "Player Background",
            description = "No dots is the plain moving cover. Accent also brings dots up where the music swells. Needs Beat Pulse.",
            entries = listOf("No dots", "Accent", "White dots", "Coloured dots"),
            values = listOf("0x0", "0x4", "0x1", "0x3"),
            defaultIndex = 0,
            inline = true,
            token = "RL_BEAT_DOTS",
        ),
        OptionSpec.Toggle(
            key = NOTHING_TYPE_OPTION,
            title = "Nothing Typefaces",
            description = "Geist for the title and artist, dot matrix for the times. Lyrics keep their own typeface.",
            default = true,
            inline = true,
        ),
    ),
)

const val NOTHING_REFRESH_PATCH_ID = "nothing-120hz"

/** Only offered on phones with Nothing OS. */
val NOTHING_REFRESH_PATCH_SPEC = PatchSpec(
    id = NOTHING_REFRESH_PATCH_ID,
    order = 997,
    title = "Uncapped 120 Hz",
    description = "Keeps TIDAL at your Nothing phone's fastest refresh rate while it is on screen. Uses more battery.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
)

const val DISCORD_PRESENCE_PATCH_ID = "discord-presence"

val DISCORD_PRESENCE_PATCH_SPEC = PatchSpec(
    id = DISCORD_PRESENCE_PATCH_ID,
    order = 996,
    title = "Discord Rich Presence",
    description = "Shows what you listen to on your Discord profile. Needs the Discord app installed and signed in on this phone. Can be turned off in TIDAL's settings. Idea by Inrixia.",
    // Off by default, because it makes public what the user listens to
    defaultEnabled = false,
    category = PatchSpec.CATEGORY_INTEGRATION,
    advancedOptions = listOf(
        OptionSpec.Choice(
            key = "status",
            title = "Status Text",
            description = "What Discord shows after \"Listening to\"",
            entries = listOf("Track by Artist", "Artist - Track", "Track", "Artist", "Album", "TIDAL"),
            values = listOf("{track} by {artist}", "{artist} - {track}", "{track}", "{artist}", "{album}", "TIDAL"),
            defaultIndex = 0,
            inline = true,
            token = "RL_DISCORD_TEXT",
        ),
        OptionSpec.Toggle(
            key = "paused",
            title = "Display When Paused",
            description = "Keeps the activity up, marked as paused, while the music is paused",
            default = true,
            token = "RL_DISCORD_PAUSED",
        ),
        OptionSpec.Toggle(
            key = "artistIcon",
            title = "Display Artist Icon",
            description = "Shows the artist's picture next to the cover",
            default = true,
            token = "RL_DISCORD_ARTIST",
        ),
        OptionSpec.Toggle(
            key = "playlistButton",
            title = "Display Playlist Button",
            description = "Adds a button that opens the playlist you are playing, if it is public",
            default = true,
            token = "RL_DISCORD_PLAYLIST",
        ),
    ),
)

const val KARAOKE_NPU_PATCH_ID = "karaoke-npu"

val KARAOKE_NPU_PATCH_SPEC = PatchSpec(
    id = KARAOKE_NPU_PATCH_ID,
    order = 999,
    title = "Karaoke (Hexagon NPU)",
    description = "Real-time 3-stem vocal mixer (Lead, Backing, Instrumental) on Snapdragon QNN-HTP or Exynos/Tensor NNAPI NPU, with Media3 audio hook and player quick menu.",
    defaultEnabled = true,
    category = PatchSpec.CATEGORY_PATCH,
)

fun List<PatchSpec>.withLocalKaraokePatch(): List<PatchSpec> {
    var result = this
    if (none { it.id == BEAT_PULSE_PATCH_ID }) result = result + BEAT_PULSE_PATCH_SPEC
    if (none { it.id == SMOOTH_LYRICS_PATCH_ID }) result = result + SMOOTH_LYRICS_PATCH_SPEC
    if (NothingPhone.isNothing) {
        if (none { it.id == NOTHING_MODE_PATCH_ID }) result = result + NOTHING_MODE_PATCH_SPEC
        if (none { it.id == NOTHING_REFRESH_PATCH_ID }) result = result + NOTHING_REFRESH_PATCH_SPEC
    }
    if (none { it.id == DISCORD_PRESENCE_PATCH_ID }) result = result + DISCORD_PRESENCE_PATCH_SPEC
    if (none { it.id == AVRCP_SEEK_PATCH_ID }) result = result + AVRCP_SEEK_PATCH_SPEC
    if (none { it.id == KARAOKE_NPU_PATCH_ID }) result = result + KARAOKE_NPU_PATCH_SPEC
    return result
}

/** Asset filename of the bundled fallback manifest snapshot (a copy of the release manifest.json). */
const val BUNDLED_MANIFEST_ASSET = "patches-manifest.json"

// Fallback patch list (snapshot of the release manifest bundled in the app's assets)
// Bundled, never changes, parse once
@Volatile private var builtinSpecsCache: List<PatchSpec>? = null

fun builtinPatchSpecs(context: Context, json: Json): List<PatchSpec> = builtinSpecsCache ?: try {
    context.assets.open(BUNDLED_MANIFEST_ASSET).use { it.readBytes() }
        .let { json.decodeFromString(PatchManifest.serializer(), it.decodeToString()) }
        .patches
        .sortedBy { it.order }
        .withLocalKaraokePatch()
        .also { builtinSpecsCache = it }
} catch (t: Throwable) {
    emptyList()
}

@Immutable
data class EffectiveVariant(val originalIndex: Int, val title: String, val enabled: Boolean = true)

fun PatchSpec.effectiveVariants(isOptionOn: (OptionSpec.Toggle) -> Boolean): List<EffectiveVariant> {
    if (variants.isEmpty()) return emptyList()
    val hidden = mutableSetOf<Int>()
    val relabel = mutableMapOf<Int, String>()
    for (option in advancedOptions) {
        if (option is OptionSpec.Toggle && isOptionOn(option)) {
            hidden += option.hidesVariants
            relabel += option.relabelVariants
        }
    }
    return variants.mapIndexedNotNull { index, variant ->
        // Everything downstream (variantIndex -> resolveVariantIndex) picks from this list, so
        // dropping an unsupported variant here also keeps the patcher from ever applying it.
        if (index in hidden || !variant.supportedHere) null
        else EffectiveVariant(index, relabel[index] ?: variant.title, variant.enabled)
    }
}

fun PatchSpec.resolveVariantIndex(stored: Int, isOptionOn: (OptionSpec.Toggle) -> Boolean): Int {
    val visible = effectiveVariants(isOptionOn)
    // never resolve onto a greyed/disabled variant
    if (visible.isEmpty() || visible.any { it.originalIndex == stored && it.enabled }) return stored
    val relabelKeys = buildSet {
        for (option in advancedOptions) {
            if (option is OptionSpec.Toggle && isOptionOn(option)) addAll(option.relabelVariants.keys)
        }
    }
    return visible.firstOrNull { it.originalIndex in relabelKeys && it.enabled }?.originalIndex
        ?: visible.firstOrNull { it.enabled }?.originalIndex
        ?: visible.first().originalIndex
}

/**
 * The variant this option belongs to
 */
val OptionSpec.variantGate: Int?
    get() = when (this) {
        is OptionSpec.Toggle -> requiresVariant
        is OptionSpec.Slider -> requiresVariant
        is OptionSpec.Choice -> null
        is OptionSpec.Color -> null
    }

fun OptionSpec.hiddenForVariant(selectedVariant: Int): Boolean =
    variantGate.let { it != null && it != selectedVariant }

fun PatchSpec.conflictingChoices(option: OptionSpec.Choice): List<OptionSpec.Choice> =
    advancedOptions.filterIsInstance<OptionSpec.Choice>().filter { other ->
        other.key != option.key &&
                (option.distinctFrom == other.key || other.distinctFrom == option.key)
    }

internal fun normalizeChoiceSelections(
    specs: List<PatchSpec>,
    values: Map<String, Int>,
    preferredKey: String? = null,
): Map<String, Int> {
    val normalized = values.toMutableMap()
    for (spec in specs) {
        val choices = spec.advancedOptions.filterIsInstance<OptionSpec.Choice>()
        fun fullKey(option: OptionSpec.Choice) = "${spec.id}/${option.key}"
        fun selected(option: OptionSpec.Choice): Int =
            (normalized[fullKey(option)] ?: option.defaultIndex)
                .coerceIn(0, option.entries.lastIndex.coerceAtLeast(0))

        for (leftIndex in choices.indices) {
            val left = choices[leftIndex]
            for (rightIndex in leftIndex + 1 until choices.size) {
                val right = choices[rightIndex]
                if (left.distinctFrom != right.key && right.distinctFrom != left.key) continue
                val selected = selected(left)
                if (selected == 0 || selected != selected(right)) continue

                val loser = if (preferredKey == fullKey(right)) left else right
                normalized[fullKey(loser)] = 0
            }
        }
    }
    return if (normalized == values) values else normalized
}

sealed interface OptionLock {
    data object Free : OptionLock
    data class NeedsVariant(val title: String) : OptionLock
    data class NeedsOption(val title: String) : OptionLock
    /** Pinned by another option, like Quick Menu */
    data class LockedBy(val title: String) : OptionLock
}

/** The toggle pinning this one right now, if any */
fun PatchSpec.lockingToggle(option: OptionSpec.Toggle, rawToggleOn: (OptionSpec.Toggle) -> Boolean): OptionSpec.Toggle? {
    val key = option.lockedByOption ?: return null
    val locker = advancedOptions.filterIsInstance<OptionSpec.Toggle>().firstOrNull { it.key == key } ?: return null
    return if (rawToggleOn(locker)) locker else null
}

fun PatchSpec.optionLock(
    option: OptionSpec,
    selectedVariant: Int,
    isOptionOn: (OptionSpec.Toggle) -> Boolean,
): OptionLock {
    if (option !is OptionSpec.Toggle) return OptionLock.Free
    lockingToggle(option, isOptionOn)?.let { return OptionLock.LockedBy(it.title) }
    option.requiresVariant?.let { required ->
        if (selectedVariant != required) {
            variants.getOrNull(required)?.let { return OptionLock.NeedsVariant(it.title) }
        }
    }
    option.requiresOption?.let { key ->
        val required = advancedOptions.filterIsInstance<OptionSpec.Toggle>().firstOrNull { it.key == key }
        if (required != null && !isOptionOn(required)) return OptionLock.NeedsOption(required.title)
    }
    return OptionLock.Free
}

@Stable
class PatchOptionState(
    val toggle: (PatchSpec, OptionSpec.Toggle) -> Boolean,
    val setToggle: (PatchSpec, OptionSpec.Toggle, Boolean) -> Unit,
    val slider: (PatchSpec, OptionSpec.Slider) -> Float,
    val setSlider: (PatchSpec, OptionSpec.Slider, Float) -> Unit,
    val choice: (PatchSpec, OptionSpec.Choice) -> Int,
    val setChoice: (PatchSpec, OptionSpec.Choice, Int) -> Unit,
    val color: (PatchSpec, OptionSpec.Color) -> Int,
    val setColor: (PatchSpec, OptionSpec.Color, Int) -> Unit,
    val isModified: (PatchSpec) -> Boolean,
    val reset: (PatchSpec) -> Unit,
) {
    companion object {
        /** Read-only stub returning defaults — for Compose previews. */
        val Preview = PatchOptionState(
            toggle = { _, option -> option.default },
            setToggle = { _, _, _ -> },
            slider = { _, option -> option.default },
            setSlider = { _, _, _ -> },
            choice = { _, option -> option.defaultIndex },
            setChoice = { _, _, _ -> },
            color = { _, option -> option.default },
            setColor = { _, _, _ -> },
            isModified = { false },
            reset = {},
        )
    }
}

// Move old variant choices over once, keeps user picks
fun migrateLegacyVariants(
    specs: List<PatchSpec>,
    selectedVariants: Map<String, Int>,
    optionBools: Map<String, Boolean>,
): Pair<Map<String, Int>, Map<String, Boolean>> {
    var variants = selectedVariants
    var bools = optionBools
    for (spec in specs) {
        val key = spec.variantStoreKey
        if (key == spec.id || spec.legacyVariants.isEmpty() || key in variants) continue
        val target = variants[spec.id]?.let(spec.legacyVariants::get) ?: continue
        variants = variants + (key to target.variant)
        for ((toggle, value) in target.toggles) {
            val full = "${spec.id}/$toggle"
            if (full !in bools) bools = bools + (full to value)
        }
    }
    return variants to bools
}

@file:Suppress("UnstableApiUsage")

import org.jetbrains.kotlin.gradle.dsl.JvmTarget
import java.util.Properties
import java.util.zip.ZipFile

plugins {
    alias(libs.plugins.android.application)
    alias(libs.plugins.compose.compiler)
    alias(libs.plugins.hiddenApi.refine)
    alias(libs.plugins.kotlin.parcelize)
    alias(libs.plugins.kotlin.serialization)
}

val isRelease = System.getenv("RELEASE")?.toBoolean() ?: false
val gitCurrentBranch = providers.execIgnoreCode("git", "symbolic-ref", "--quiet", "--short", "HEAD").takeIf { it.isNotEmpty() }
val gitLatestCommit = providers.execIgnoreCode("git", "rev-parse", "--short", "HEAD")
val gitHasLocalCommits = gitCurrentBranch?.let { branch ->
    val remoteBranchExists = providers.execIgnoreCode("git", "ls-remote", "--heads", "origin", branch)
        .isNotEmpty()

    remoteBranchExists && providers.execIgnoreCode("git", "log", "origin/$branch..HEAD").isNotEmpty()
} ?: false
val gitHasHasLocalChanges = providers.execIgnoreCode("git", "status", "-s").isNotEmpty()

/**
 * Snapdragon needs the QNN build of ONNX Runtime; Exynos and Tensor need the stock one, which has NNAPI. Their
 * Java classes are identical but their native libraries have the same names, so the stock ones are added here
 * under other names and karaoke/OrtRuntime.kt picks one at runtime.
 */
abstract class ExtractNnapiRuntime : DefaultTask() {
    @get:InputFiles
    abstract val aar: ConfigurableFileCollection

    @get:OutputDirectory
    abstract val outputDir: DirectoryProperty

    @TaskAction
    fun extract() {
        val dir = outputDir.get().dir("arm64-v8a").asFile.apply { mkdirs() }
        ZipFile(aar.singleFile).use { zip ->
            for ((from, to) in listOf(
                "libonnxruntime.so" to "libkaraoke_ort_nnapi.so",
                "libonnxruntime4j_jni.so" to "libkaraoke_ort4j_nnapi.so",
            )) {
                zip.getInputStream(zip.getEntry("jni/arm64-v8a/$from")).use { input ->
                    dir.resolve(to).outputStream().use(input::copyTo)
                }
            }
        }
    }
}

val nnapiRuntime: Configuration by configurations.creating { isTransitive = false }
val extractNnapiRuntime = tasks.register<ExtractNnapiRuntime>("extractNnapiRuntime") { aar.from(nnapiRuntime) }

// Fork identity. Raise forkBuild for every release: the Manager compares it with the "-karaoke.<n>" release tags
val forkBuild = 7

// Signing key of this fork, kept outside the repo: storeFile, storePassword, keyAlias, keyPassword
val forkSigning = Properties().apply {
    val file = File(System.getProperty("user.home"), ".rl-mobile/signing.properties")
    if (file.exists()) file.inputStream().use(::load)
}
fun signingValue(env: String, key: String): String? =
    System.getenv(env)?.takeIf { it.isNotEmpty() } ?: forkSigning.getProperty(key)

// The TIDAL version the bundled karaoke patches were checked against. Not read from patches/data.json on purpose:
// an upstream merge changes that file. Only edit this after scripts/check_tidal_compat.py passes.
val verifiedTidalVersion = 10017

android {
    namespace = "com.meowarex.rlmobile"
    // 37 is required to compile against compose 1.12.x. targetSdk deliberately stays at 36 —
    // this only widens the API surface available at compile time, it does not opt the app in to
    // Android 17's runtime behaviour changes.
    compileSdk = 37
    // Compose 1.13 needs 37.1
    compileSdkMinor = 1

    defaultConfig {
        applicationId = "com.itzzexcel.rlmobile"
        minSdk = 24
        targetSdk = 36
        versionCode = 20400
        versionName = "2.4.0"

        vectorDrawables {
            useSupportLibrary = true
        }

        buildConfigField("String", "TAG", "\"RLManager\"")
        buildConfigField("String", "SUPPORT_SERVER", "\"\"")

        buildConfigField("String", "PATCHES_REPO_OWNER", "\"meowarex\"")
        buildConfigField("String", "PATCHES_REPO_NAME", "\"rl-mobile\"")
        // Releases live here now <3
        buildConfigField("String", "RELEASES_URL", "\"https://mobile.release.radiant-lyrics.org\"")

        buildConfigField("String", "FORK_REPO", "\"itzzexcel/rl-mobile\"")
        buildConfigField("int", "FORK_BUILD", "$forkBuild")
        buildConfigField("int", "VERIFIED_TIDAL_VERSION", "$verifiedTidalVersion")

        buildConfigField("Boolean", "RELEASE", isRelease.toString())
        buildConfigField("String", "GIT_BRANCH", "\"$gitCurrentBranch\"")
        buildConfigField("String", "GIT_COMMIT", "\"$gitLatestCommit\"")
        buildConfigField("boolean", "GIT_LOCAL_COMMITS", "$gitHasLocalCommits")
        buildConfigField("boolean", "GIT_LOCAL_CHANGES", "$gitHasHasLocalChanges")
    }

    signingConfigs {
        create("release") {
            enableV1Signing = true
            enableV2Signing = true
            enableV3Signing = true
            enableV4Signing = true
            keyAlias = signingValue("SIGNING_KEY_ALIAS", "keyAlias")
            keyPassword = signingValue("SIGNING_KEY_PASSWORD", "keyPassword")
            storeFile = signingValue("SIGNING_STORE_FILE", "storeFile")?.let(::File)
            storePassword = signingValue("SIGNING_STORE_PASSWORD", "storePassword")
        }
    }

    buildTypes {
        val isRelease = System.getenv("RELEASE")?.toBoolean() ?: false
        val hasReleaseSigning = signingValue("SIGNING_STORE_PASSWORD", "storePassword") != null

        if (isRelease && !hasReleaseSigning)
            error("Missing keystore in a release workflow!")

        debug {
            applicationIdSuffix = ".debug"
        }

        release {
            isMinifyEnabled = true
            isShrinkResources = true
            isCrunchPngs = true
            signingConfig = signingConfigs.getByName(if (hasReleaseSigning) "release" else "debug")
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }

        create("staging") {
            isMinifyEnabled = true
            isShrinkResources = true
            isCrunchPngs = true
            signingConfig = signingConfigs.getByName("debug")
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
        }
    }

    androidComponents {
        onVariants {
            it.sources.jniLibs?.addGeneratedSourceDirectory(extractNnapiRuntime, ExtractNnapiRuntime::outputDir)
            // Later than any upstream versionCode, and higher with every fork build
            it.outputs.forEach { out -> out.versionCode.set(out.versionCode.get() * 100 + forkBuild) }
        }
        onVariants(selector().withBuildType("release")) {
            it.packaging.resources.excludes.apply {
                // Debug metadata
                add("/**/*.version")
                add("/kotlin-tooling-metadata.json")
                // Kotlin debugging (https://github.com/Kotlin/kotlinx.coroutines/issues/2274)
                add("/DebugProbesKt.bin")
                // Reflection symbol list (https://stackoverflow.com/a/41073782/13964629)
                add("/**/*.kotlin_builtins")
            }
        }
    }

    packaging {
        resources {
            // okhttp3 is used by some lib (no cookies so publicsuffixes.gz can be dropped)
            excludes += "/okhttp3/**"

            // Remnants of smali/baksmali lib
            excludes += "/*.properties"
            excludes += "/org/antlr/**"
            excludes += "/com/android/tools/smali/**"
            excludes += "/org/eclipse/jgit/**"

            // bouncycastle
            excludes += "/META-INF/versions/9/OSGI-INF/MANIFEST.MF"
            excludes += "/org/bouncycastle/**"
        }
        jniLibs {
            // x86 is dead
            excludes += "/lib/x86/*.so"

            // Required so Qualcomm Hexagon DSP / libQnnHtp.so can dlopen libQnnHtpV*Stub.so from nativeLibraryDir
            useLegacyPackaging = true
        }
    }

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_21
        targetCompatibility = JavaVersion.VERSION_21
    }

    buildFeatures {
        buildConfig = true
        compose = true
    }

    androidResources {
        generateLocaleConfig = true
    }

    lint {
        disable += "ModifierParameter"
        disable += "ExtraTranslation"
    }
}

composeCompiler {
    // Temporary workaround for https://youtrack.jetbrains.com/projects/KT/issues/KT-83266/
    // Remove once updated to Kotlin 2.3.10
    includeComposeMappingFile.set(false)
}

kotlin {
    compilerOptions {
        val reportsDir = layout.buildDirectory.asFile.get()
            .resolve("reports").absolutePath

        jvmTarget = JvmTarget.JVM_21
        optIn.addAll(
            "androidx.compose.animation.ExperimentalAnimationApi",
            "androidx.compose.foundation.ExperimentalFoundationApi",
            "androidx.compose.foundation.layout.ExperimentalLayoutApi",
            "androidx.compose.material3.ExperimentalMaterial3Api",
            "androidx.compose.material3.ExperimentalMaterial3ExpressiveApi",
            "kotlin.time.ExperimentalTime",
            "kotlinx.serialization.ExperimentalSerializationApi",
        )
        freeCompilerArgs.addAll(
            "-P", "plugin:androidx.compose.compiler.plugins.kotlin:reportsDestination=${reportsDir}",
            "-XXLanguage:+ExplicitBackingFields",
            "-XXLanguage:+PropertyParamAnnotationDefaultTargetMode", // @StringRes in field parameters of a class warning
        )
    }
}

tasks.withType<JavaCompile> {
    // Disable warnings about obsolete target version
    options.compilerArgs.add("-Xlint:-options")
}

// ARSCLib ships stub android classes, R8 hates them
val arsclibRaw: Configuration by configurations.creating { isTransitive = false }
val strippedArsclib = tasks.register<Jar>("strippedArsclib") {
    archiveFileName = "arsclib-stripped.jar"
    destinationDirectory = layout.buildDirectory.dir("libs-stripped")
    from({ arsclibRaw.map { zipTree(it) } }) {
        exclude("android/**", "org/xmlpull/**", "META-INF/MANIFEST.MF")
    }
}

dependencies {
    implementation(libs.bundles.accompanist)
    implementation(libs.bundles.androidx)
    implementation(libs.bundles.coil)
    implementation(libs.bundles.compose)
    implementation(libs.bundles.koin)
    implementation(libs.bundles.ktor)
    implementation(libs.bundles.shizuku)
    implementation(libs.bundles.voyager)
    implementation(libs.pebblekit2.client)

    implementation(libs.compose.ui.tooling.preview)
    debugImplementation(libs.compose.ui.tooling)
    debugImplementation(libs.compose.runtime.tracing)

    implementation(libs.androidx.paging.compose)
    implementation(libs.androidx.work.runtime)

    implementation(libs.kotlinx.immutable)
    implementation(libs.kotlinx.serialization.json)

    compileOnly(libs.hiddenApi.stub)
    implementation(libs.hiddenApi.refine)
    implementation(libs.hiddenApi.bypass)

    implementation(libs.apksig)
    arsclibRaw(libs.arsclib)
    implementation(files(strippedArsclib))
    implementation(libs.axml)
    implementation(libs.bouncycastle)
    implementation(libs.binaryResources)
    implementation(libs.dhizuku.api)
    implementation(libs.diff)
    implementation(libs.microg)
    implementation(libs.smali)
    implementation(libs.baksmali)
    implementation(libs.compose.pipette)
    implementation(libs.compose.shimmer)
    implementation(libs.libsu)
    implementation(libs.zip)
    implementation(libs.onnxruntime.android.qnn)
    nnapiRuntime(variantOf(libs.onnxruntime.android) { artifactType("aar") })

    testImplementation("junit:junit:4.13.2")

    coreLibraryDesugaring(libs.desugaring)
}

fun ProviderFactory.execIgnoreCode(vararg command: String): String = try {
    val result = exec {
        commandLine = command.toList()
        isIgnoreExitValue = true
    }

    result.standardOutput.asText.get().trim()
} catch (_: Exception) {
    ""
}

// Sync Local Cached Assets with Repo Releases to keep them up to date
val syncBundledManifest by tasks.registering(Copy::class) {
    val src = rootProject.rootDir.resolve("../patches/manifest.json")
    onlyIf { src.exists() }
    from(src)
    into(layout.projectDirectory.dir("src/main/assets"))
    rename { "patches-manifest.json" }
}
tasks.named("preBuild") { dependsOn(syncBundledManifest) }

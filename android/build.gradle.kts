allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Workaround for AGP 9 with android.builtInKotlin=false:
    // firebase_app_check 0.4.x, firebase_storage 13.x, and firebase_analytics
    // 12.x contain Kotlin sources but skip applying `kotlin-android` when
    // agpMajor >= 9, assuming built-in Kotlin is enabled. Explicitly apply KGP
    // (JVM 17) so their plugin classes compile for GeneratedPluginRegistrant.java.
    if (project.name == "firebase_app_check" ||
        project.name == "firebase_storage" ||
        project.name == "firebase_analytics") {
        pluginManager.withPlugin("com.android.library") {
            if (!pluginManager.hasPlugin("org.jetbrains.kotlin.android")) {
                pluginManager.apply("org.jetbrains.kotlin.android")
            }
            tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>().configureEach {
                compilerOptions.jvmTarget.set(
                    org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
                )
            }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

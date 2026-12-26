pluginManagement {
    repositories {
        google {
            content {
                includeGroupAndSubgroups("androidx")
                includeGroupAndSubgroups("com.android")
                includeGroupAndSubgroups("com.google")
            }
        }
        // Google's read-only GCS mirror of Maven Central avoids shared CI IP HTTP 429 limits.
        maven {
            name = "MavenCentralGCS"
            url = uri("https://maven-central.storage-download.googleapis.com/maven2/")
        }
        mavenCentral()
        // Restrict Gradle Plugin Portal to plugin markers and org/com.gradle groups so
        // ordinary JARs (e.g. kotlin-stdlib) are never redirected back to repo.maven.apache.org.
        gradlePluginPortal {
            content {
                includeGroupByRegex("com\\.gradle.*")
                includeGroupByRegex("org\\.gradle.*")
                includeModuleByRegex(".*", ".*\\.gradle\\.plugin")
            }
        }
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google {
            content {
                includeGroupAndSubgroups("androidx")
                includeGroupAndSubgroups("com.android")
                includeGroupAndSubgroups("com.google")
            }
        }
        // Primary Maven Central mirror on GCS (immune to GitHub runner IP throttling).
        maven {
            name = "MavenCentralGCS"
            url = uri("https://maven-central.storage-download.googleapis.com/maven2/")
        }
        // Fallback only for very newly published artifacts not yet synced to the mirror.
        mavenCentral()
        // Example for GitHub-hosted libraries (e.g. topjohnwu/libsu):
        // maven {
        //     url = uri("https://jitpack.io")
        //     content {
        //         includeGroup("com.github.topjohnwu.libsu")
        //     }
        // }
    }
}

rootProject.name = "agent-android"

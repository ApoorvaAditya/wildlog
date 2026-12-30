import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wildlog.development"
            resValue(type = "string", name = "app_name", value = "Wildlog Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wildlog.staging"
            resValue(type = "string", name = "app_name", value = "Wildlog Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.wildlog"
            resValue(type = "string", name = "app_name", value = "Wildlog")
        }
    }

    buildFeatures.resValues = true
}
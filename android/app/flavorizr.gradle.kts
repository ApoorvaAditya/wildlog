import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.template.template.development"
            resValue(type = "string", name = "app_name", value = "Template Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.template.template.staging"
            resValue(type = "string", name = "app_name", value = "Template Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.template.template"
            resValue(type = "string", name = "app_name", value = "Template")
        }
    }

    buildFeatures.resValues = true
}
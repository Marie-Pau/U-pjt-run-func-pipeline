resource "google_storage_bucket" "function_bucket" {
  name     = "${var.project_id}-cf-bucket"
  location = var.region
  force_destroy = true
}

resource "google_storage_bucket_object" "function_zip" {
  name   = "function.zip"
  bucket = google_storage_bucket.function_bucket.name
  source = "function_source.zip"
}

resource "google_cloudfunctions2_function" "hello" {
  name        = "hello-fn"
  location    = var.region
  description = "Cloud Function via Terraform"
  build_config {
    runtime     = "python311"
    entry_point = "hello_http"
    source {
      storage_source {
        bucket = google_storage_bucket.function_bucket.name
        object = google_storage_bucket_object.function_zip.name
      }
    }
  }
 service_config {
  available_memory = "256Mi"         # Entre 128Mi et 512Mi pour 0.083 CPU
  available_cpu    = "0.083"         # Valeur la plus basse possible (par défaut)

  timeout_seconds  = 60
  ingress_settings = "ALLOW_ALL"
}
}
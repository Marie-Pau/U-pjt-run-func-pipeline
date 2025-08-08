resource "google_cloudfunctions2_function_iam_member" "public_invoker" {
  project        = google_cloudfunctions2_function.hello.project
  location         = google_cloudfunctions2_function.hello.location
  cloud_function = google_cloudfunctions2_function.hello.name

  role   = "roles/cloudfunctions.invoker"
  member = "allUsers"
}

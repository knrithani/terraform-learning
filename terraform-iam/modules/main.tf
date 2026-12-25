resource "google_service_account" "main"{
    account_id = var.account_id
    display_name = var.display_name
    project = var.project_id
}

resource "google_project_iam_member" "roles"{
    for_each = var.roles

    project = var.project_id
    role  = "roles/${each.value}"
    member = "serviceAccount:${google_service_account.main.email}"
}
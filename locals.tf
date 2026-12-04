locals {
  project_tags = {
    project = "azure-storage-opentofu-lab"
  }

  shared_files = {
    "data.csv"   = "${path.module}/files/data.csv"
    "readme.txt" = "${path.module}/files/readme.txt"
    "sample.txt" = "${path.module}/files/sample.txt"
  }

  content_types = {
    csv = "text/csv"
    txt = "text/plain"
  }
}

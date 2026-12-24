variable "bucket_name" {
  type        = string
  description = "The name of the GCS bucket to create."
}

variable "region" {
  type        = string
  description = "The region where the GCS bucket will be created."
}

variable "labels" {
  type        = map(string)
  description = "A map of labels to assign to the GCS bucket."
  default     = {}
}

variable "enable_versioning" {
  type        = bool
  description = "Eanble object versioning"
  default     = true
}
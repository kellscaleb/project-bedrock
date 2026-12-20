variable "project_name" {
  description = "Name of the project associated with the ECR repositories"
  type        = string
}

variable "repository_names" {
  description = "Names of the container image repositories to create"
  type        = set(string)

  default = [
    "adservice",
    "cartservice",
    "checkoutservice",
    "currencyservice",
    "emailservice",
    "frontend",
    "loadgenerator",
    "paymentservice",
    "productcatalogservice",
    "recommendationservice",
    "shippingservice"
  ]
}

variable "image_tag_mutability" {
  description = "Whether repository image tags can be overwritten"
  type        = string
  default     = "IMMUTABLE"

  validation {
    condition = contains(
      ["MUTABLE", "IMMUTABLE"],
      var.image_tag_mutability
    )

    error_message = "Image tag mutability must be MUTABLE or IMMUTABLE."
  }
}

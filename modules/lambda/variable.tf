variable "function_name" {
  type = string
}

variable "role_arn" {
  type = string
}

variable "handler" {
  type    = string
  default = "index.handler"
}

variable "runtime" {
  type    = string
  default = "nodejs20.x"
}

variable "zip_path" {
  type = string
}

variable "environment_variables" {
  type    = map(string)
  default = {}
}
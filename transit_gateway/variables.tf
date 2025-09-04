variable "vpc_map" {
  type = map(object({
    vpc_id     = string
    subnet_ids = list(string)
  }))
}

variable "tags" { type = map(string) }

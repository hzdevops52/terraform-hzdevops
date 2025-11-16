terraform {}

locals {
  value = "hzdevops"
}

variable "string_list" {
  type    = list(string)
  default = ["server1", "server2", "server3", "server4", "server5"]
}

output "output" {
  #value = upper(local.value)
  #value = startswith(local.value, "hz")
  #value = split(" ", local.value)
  #value = max(1, 2, 3, 4, 5)
  #value = abs(-15.123)
  #value = length(var.string_list)
  #value = join(":", var.string_list)
  #value = contains(var.string_list, "server1")
  value = toset(var.string_list) #removed the duplicates
}

terraform {}

#list
variable "nbr-list" {
  type    = list(number)
  default = [1, 2, 3, 4, 5]
}

#list with object
variable "object-list" {
  type = list(object({
    fname = string
    lname = string
  }))

  default = [{
    fname = "hassan"
    lname = "zubair"
    }, {
    fname = "hassan"
    lname = "jutt"
  }]
}

#map
variable "map_list" {
  type = map(number)
  default = {
    "one"   = 1
    "two"   = 2
    "three" = 3
  }
}

#calculations
locals {
  mul   = 2 * 3
  add   = 2 + 5
  equal = 2 != 3

  #double
  double = [for num in var.nbr-list : num * 2]

  #odd no. only
  odd = [for num in var.nbr-list : num if num % 2 != 0]

  #To get only fname from person list
  fname_list = [for person in var.object-list : person.fname]

  #work with map
  map_info = [for key, value in var.map_list : value * 5]

  double_map = { for key, value in var.map_list : key => value * 2 }

}

output "output" {
  value = local.fname_list
}

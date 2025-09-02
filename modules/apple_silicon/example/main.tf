provider "scaleway" {}

module "apple" {
  source = "../"
  apple = [{
    id   = "0"
    name = "vpc-apple-silicon"
  }]
  private_network = [{
    id     = "2"
    name   = "pn-apple-silicon"
    vpc_id = "0"
  }]
  project_name = "myproject"
  vpc = [{
    id         = "4"
    name       = "TestAccServerEnableVPC"
    type       = "M2-M"
    enable_vpc = true
    private_network = [
      {
        private_network_id = "2"
      }
    ]
  }]
}
locals {

  lpsm              = "${var.landscape}-${var.platform}-${var.service}-${var.module}"
  lpsm-fqdn         = "${var.landscape}.${var.platform}.${var.service}.${var.module}"
  reverse-lpsm-fqdn = "${var.module}.${var.service}.${var.platform}.${var.landscape}"
  reverse-lpsm      = "${var.module}-${var.service}-${var.platform}-${var.landscape}"

  tags = {
    Name      = local.lpsm
    FQDN      = local.lpsm-fqdn
    ManagedBy = "Technetium"
  }
}
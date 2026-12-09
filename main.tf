resource "azurerm_marketplace_agreement" "marketplace_agreements" {
  for_each = var.marketplace_agreements

  offer     = each.value.offer
  plan      = each.value.plan
  publisher = each.value.publisher

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}


resource "azurerm_synapse_integration_runtime_self_hosted" "synapse_integration_runtime_self_hosteds" {
  for_each = var.synapse_integration_runtime_self_hosteds

  name                 = each.value.name
  synapse_workspace_id = each.value.synapse_workspace_id
  description          = each.value.description

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}


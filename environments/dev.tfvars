subscription_id = "528c79a3-9423-4a8a-8b24-adb22c357fdb"

location = "uksouth"

resource_group_name = "s268d01rg-uks-sa-ace"

infrastructure_resource_group_name = "s268d01rg-uks-sa-ace-lb"

ace_environment_name = "s268d01ace-sa01"

shared_resource_group_name = "s268d01rg-uks-sa-shared"

core_resource_group_name = "s268d01rg-uks-core"

log_analytics_workspace_name = "s268d01log-sa-shared"

key_vault_name = "s268d01kvs-sa-shared"

logs_destination = "azure-monitor"

diagnostic_log_categories = [
  "ContainerAppConsoleLogs",
  "ContainerAppSystemLogs",
  "ContainerAppHTTPLogs",
]

application_insights_name = "s268d01appi-sa-shared"

vnet_name = "s268d01-uks-core-vn-01"

ace_subnet_name = "s268d01-uks-ace-sn-01"

tags = {
  "Environment"      = "Dev"
  "Parent Business"  = "Funding and Allocations"
  "Portfolio"        = "Education and Skills Funding Agency"
  "Product"          = "School Account"
  "Service"          = "Funding and Allocations"
  "Service Line"     = "Funding"
  "Service Offering" = "School Account"
}
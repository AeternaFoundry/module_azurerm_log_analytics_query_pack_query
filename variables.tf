variable "log_analytics_query_pack_queries" {
  description = <<EOT
Map of log_analytics_query_pack_queries, attributes below
Required:
    - body
    - display_name
    - query_pack_id
Optional:
    - additional_settings_json
    - categories
    - description
    - name
    - resource_types
    - solutions
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    body                     = string
    display_name             = string
    query_pack_id            = string
    additional_settings_json = optional(string)
    categories               = optional(list(string))
    description              = optional(string)
    name                     = optional(string)
    resource_types           = optional(list(string))
    solutions                = optional(list(string))
    tags                     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.name == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.name)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        can(regex("^(/[^/]+/[^/]+)+$", v.query_pack_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        length(v.body) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.categories == null || (alltrue([for x in v.categories : contains(["applications", "audit", "container", "databases", "desktopanalytics", "management", "monitor", "network", "resources", "security", "virtualmachines", "windowsvirtualdesktop", "workloads"], x)]))
      )
    ])
    error_message = "must be one of: \"applications\", \"audit\", \"container\", \"databases\", \"desktopanalytics\", \"management\", \"monitor\", \"network\", \"resources\", \"security\", \"virtualmachines\", \"windowsvirtualdesktop\", \"workloads\""
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.resource_types == null || (alltrue([for x in v.resource_types : contains(["default", "microsoft.aad/domainservices", "microsoft.aadiam/tenants", "microsoft.agfoodplatform/farmbeats", "microsoft.analysisservices/servers", "microsoft.apimanagement/service", "microsoft.appconfiguration/configurationstores", "microsoft.appplatform/spring", "microsoft.attestation/attestationproviders", "microsoft.authorization/tenants", "microsoft.automation/automationaccounts", "microsoft.autonomousdevelopmentplatform/accounts", "microsoft.azurestackhci/virtualmachines", "microsoft.batch/batchaccounts", "microsoft.blockchain/blockchainmembers", "microsoft.botservice/botservices", "microsoft.cache/redis", "microsoft.cdn/profiles", "microsoft.cognitiveservices/accounts", "microsoft.communication/communicationservices", "microsoft.compute/virtualmachines", "microsoft.compute/virtualmachinescalesets", "microsoft.connectedcache/cachenodes", "microsoft.connectedvehicle/platformaccounts", "microsoft.conenctedvmwarevsphere/virtualmachines", "microsoft.containerregistry/registries", "microsoft.containerservice/managedclusters", "microsoft.d365customerinsights/instances", "microsoft.dashboard/grafana", "microsoft.databricks/workspaces", "microsoft.datacollaboration/workspaces", "microsoft.datafactory/factories", "microsoft.datalakeanalytics/accounts", "microsoft.datalakestore/accounts", "microsoft.datashare/accounts", "microsoft.dbformariadb/servers", "microsoft.dbformysql/servers", "microsoft.dbforpostgresql/flexibleservers", "microsoft.dbforpostgresql/servers", "microsoft.dbforpostgresql/serversv2", "microsoft.digitaltwins/digitaltwinsinstances", "microsoft.documentdb/cassandraclusters", "microsoft.documentdb/databaseaccounts", "microsoft.desktopvirtualization/applicationgroups", "microsoft.desktopvirtualization/hostpools", "microsoft.desktopvirtualization/workspaces", "microsoft.devices/iothubs", "microsoft.devices/provisioningservices", "microsoft.dynamics/fraudprotection/purchase", "microsoft.eventgrid/domains", "microsoft.eventgrid/topics", "microsoft.eventgrid/partnernamespaces", "microsoft.eventgrid/partnertopics", "microsoft.eventgrid/systemtopics", "microsoft.eventhub/namespaces", "microsoft.experimentation/experimentworkspaces", "microsoft.hdinsight/clusters", "microsoft.healthcareapis/services", "microsoft.informationprotection/datasecuritymanagement", "microsoft.intune/operations", "microsoft.insights/autoscalesettings", "microsoft.insights/components", "microsoft.insights/workloadmonitoring", "microsoft.keyvault/vaults", "microsoft.kubernetes/connectedclusters", "microsoft.kusto/clusters", "microsoft.loadtestservice/loadtests", "microsoft.logic/workflows", "microsoft.machinelearningservices/workspaces", "microsoft.media/mediaservices", "microsoft.netapp/netappaccounts/capacitypools", "microsoft.network/applicationgateways", "microsoft.network/azurefirewalls", "microsoft.network/bastionhosts", "microsoft.network/expressroutecircuits", "microsoft.network/frontdoors", "microsoft.network/loadbalancers", "microsoft.network/networkinterfaces", "microsoft.network/networksecuritygroups", "microsoft.network/networksecurityperimeters", "microsoft.network/networkwatchers/connectionmonitors", "microsoft.network/networkwatchers/trafficanalytics", "microsoft.network/publicipaddresses", "microsoft.network/trafficmanagerprofiles", "microsoft.network/virtualnetworks", "microsoft.network/virtualnetworkgateways", "microsoft.network/vpngateways", "microsoft.networkfunction/azuretrafficcollectors", "microsoft.openenergyplatform/energyservices", "microsoft.openlogisticsplatform/workspaces", "microsoft.operationalinsights/workspaces", "microsoft.powerbi/tenants", "microsoft.powerbi/tenants/workspaces", "microsoft.powerbidedicated/capacities", "microsoft.purview/accounts", "microsoft.recoveryservices/vaults", "microsoft.resources/azureactivity", "microsoft.scvmm/virtualmachines", "microsoft.search/searchservices", "microsoft.security/antimalwaresettings", "microsoft.securityinsights/amazon", "microsoft.securityinsights/anomalies", "microsoft.securityinsights/cef", "microsoft.securityinsights/datacollection", "microsoft.securityinsights/dnsnormalized", "microsoft.securityinsights/mda", "microsoft.securityinsights/mde", "microsoft.securityinsights/mdi", "microsoft.securityinsights/mdo", "microsoft.securityinsights/networksessionnormalized", "microsoft.securityinsights/office365", "microsoft.securityinsights/purview", "microsoft.securityinsights/securityinsights", "microsoft.securityinsights/securityinsights/mcas", "microsoft.securityinsights/tvm", "microsoft.securityinsights/watchlists", "microsoft.servicebus/namespaces", "microsoft.servicefabric/clusters", "microsoft.signalrservice/signalr", "microsoft.signalrservice/webpubsub", "microsoft.sql/managedinstances", "microsoft.sql/servers", "microsoft.sql/servers/databases", "microsoft.storage/storageaccounts", "microsoft.storagecache/caches", "microsoft.streamanalytics/streamingjobs", "microsoft.synapse/workspaces", "microsoft.timeseriesinsights/environments", "microsoft.videoindexer/accounts", "microsoft.web/sites", "microsoft.workloadmonitor/monitors", "resourcegroup", "subscription"], x)]))
      )
    ])
    error_message = "must be one of: \"default\", \"microsoft.aad/domainservices\", \"microsoft.aadiam/tenants\", \"microsoft.agfoodplatform/farmbeats\", \"microsoft.analysisservices/servers\", \"microsoft.apimanagement/service\", \"microsoft.appconfiguration/configurationstores\", \"microsoft.appplatform/spring\", \"microsoft.attestation/attestationproviders\", \"microsoft.authorization/tenants\", \"microsoft.automation/automationaccounts\", \"microsoft.autonomousdevelopmentplatform/accounts\", \"microsoft.azurestackhci/virtualmachines\", \"microsoft.batch/batchaccounts\", \"microsoft.blockchain/blockchainmembers\", \"microsoft.botservice/botservices\", \"microsoft.cache/redis\", \"microsoft.cdn/profiles\", \"microsoft.cognitiveservices/accounts\", \"microsoft.communication/communicationservices\", \"microsoft.compute/virtualmachines\", \"microsoft.compute/virtualmachinescalesets\", \"microsoft.connectedcache/cachenodes\", \"microsoft.connectedvehicle/platformaccounts\", \"microsoft.conenctedvmwarevsphere/virtualmachines\", \"microsoft.containerregistry/registries\", \"microsoft.containerservice/managedclusters\", \"microsoft.d365customerinsights/instances\", \"microsoft.dashboard/grafana\", \"microsoft.databricks/workspaces\", \"microsoft.datacollaboration/workspaces\", \"microsoft.datafactory/factories\", \"microsoft.datalakeanalytics/accounts\", \"microsoft.datalakestore/accounts\", \"microsoft.datashare/accounts\", \"microsoft.dbformariadb/servers\", \"microsoft.dbformysql/servers\", \"microsoft.dbforpostgresql/flexibleservers\", \"microsoft.dbforpostgresql/servers\", \"microsoft.dbforpostgresql/serversv2\", \"microsoft.digitaltwins/digitaltwinsinstances\", \"microsoft.documentdb/cassandraclusters\", \"microsoft.documentdb/databaseaccounts\", \"microsoft.desktopvirtualization/applicationgroups\", \"microsoft.desktopvirtualization/hostpools\", \"microsoft.desktopvirtualization/workspaces\", \"microsoft.devices/iothubs\", \"microsoft.devices/provisioningservices\", \"microsoft.dynamics/fraudprotection/purchase\", \"microsoft.eventgrid/domains\", \"microsoft.eventgrid/topics\", \"microsoft.eventgrid/partnernamespaces\", \"microsoft.eventgrid/partnertopics\", \"microsoft.eventgrid/systemtopics\", \"microsoft.eventhub/namespaces\", \"microsoft.experimentation/experimentworkspaces\", \"microsoft.hdinsight/clusters\", \"microsoft.healthcareapis/services\", \"microsoft.informationprotection/datasecuritymanagement\", \"microsoft.intune/operations\", \"microsoft.insights/autoscalesettings\", \"microsoft.insights/components\", \"microsoft.insights/workloadmonitoring\", \"microsoft.keyvault/vaults\", \"microsoft.kubernetes/connectedclusters\", \"microsoft.kusto/clusters\", \"microsoft.loadtestservice/loadtests\", \"microsoft.logic/workflows\", \"microsoft.machinelearningservices/workspaces\", \"microsoft.media/mediaservices\", \"microsoft.netapp/netappaccounts/capacitypools\", \"microsoft.network/applicationgateways\", \"microsoft.network/azurefirewalls\", \"microsoft.network/bastionhosts\", \"microsoft.network/expressroutecircuits\", \"microsoft.network/frontdoors\", \"microsoft.network/loadbalancers\", \"microsoft.network/networkinterfaces\", \"microsoft.network/networksecuritygroups\", \"microsoft.network/networksecurityperimeters\", \"microsoft.network/networkwatchers/connectionmonitors\", \"microsoft.network/networkwatchers/trafficanalytics\", \"microsoft.network/publicipaddresses\", \"microsoft.network/trafficmanagerprofiles\", \"microsoft.network/virtualnetworks\", \"microsoft.network/virtualnetworkgateways\", \"microsoft.network/vpngateways\", \"microsoft.networkfunction/azuretrafficcollectors\", \"microsoft.openenergyplatform/energyservices\", \"microsoft.openlogisticsplatform/workspaces\", \"microsoft.operationalinsights/workspaces\", \"microsoft.powerbi/tenants\", \"microsoft.powerbi/tenants/workspaces\", \"microsoft.powerbidedicated/capacities\", \"microsoft.purview/accounts\", \"microsoft.recoveryservices/vaults\", \"microsoft.resources/azureactivity\", \"microsoft.scvmm/virtualmachines\", \"microsoft.search/searchservices\", \"microsoft.security/antimalwaresettings\", \"microsoft.securityinsights/amazon\", \"microsoft.securityinsights/anomalies\", \"microsoft.securityinsights/cef\", \"microsoft.securityinsights/datacollection\", \"microsoft.securityinsights/dnsnormalized\", \"microsoft.securityinsights/mda\", \"microsoft.securityinsights/mde\", \"microsoft.securityinsights/mdi\", \"microsoft.securityinsights/mdo\", \"microsoft.securityinsights/networksessionnormalized\", \"microsoft.securityinsights/office365\", \"microsoft.securityinsights/purview\", \"microsoft.securityinsights/securityinsights\", \"microsoft.securityinsights/securityinsights/mcas\", \"microsoft.securityinsights/tvm\", \"microsoft.securityinsights/watchlists\", \"microsoft.servicebus/namespaces\", \"microsoft.servicefabric/clusters\", \"microsoft.signalrservice/signalr\", \"microsoft.signalrservice/webpubsub\", \"microsoft.sql/managedinstances\", \"microsoft.sql/servers\", \"microsoft.sql/servers/databases\", \"microsoft.storage/storageaccounts\", \"microsoft.storagecache/caches\", \"microsoft.streamanalytics/streamingjobs\", \"microsoft.synapse/workspaces\", \"microsoft.timeseriesinsights/environments\", \"microsoft.videoindexer/accounts\", \"microsoft.web/sites\", \"microsoft.workloadmonitor/monitors\", \"resourcegroup\", \"subscription\""
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.solutions == null || (alltrue([for x in v.solutions : contains([for v in ["AADDomainServices", "ADAssessment", "ADAssessmentPlus", "ADReplication", "ADSecurityAssessment", "AlertManagement", "AntiMalware", "ApplicationInsights", "AzureAssessment", "AzureSecurityOfThings", "AzureSentinelDSRE", "AzureSentinelPrivatePreview", "BehaviorAnalyticsInsights", "ChangeTracking", "CompatibilityAssessment", "ContainerInsights", "Containers", "CustomizedWindowsEventsFiltering", "DeviceHealthProd", "DnsAnalytics", "ExchangeAssessment", "ExchangeOnlineAssessment", "IISAssessmentPlus", "InfrastructureInsights", "InternalWindowsEvent", "LogManagement", "Microsoft365Analytics", "NetworkMonitoring", "SCCMAssessmentPlus", "SCOMAssessment", "SCOMAssessmentPlus", "Security", "SecurityCenter", "SecurityCenterFree", "SecurityInsights", "ServiceMap", "SfBAssessment", "SfBOnlineAssessment", "SharePointOnlineAssessment", "SPAssessment", "SQLAdvancedThreatProtection", "SQLAssessment", "SQLAssessmentPlus", "SQLDataClassification", "SQLThreatDetection", "SQLVulnerabilityAssessment", "SurfaceHub", "Updates", "VMInsights", "WEFInternalUat", "WEF_10x", "WEF_10xDSRE", "WaaSUpdateInsights", "WinLog", "WindowsClientAssessmentPlus", "WindowsEventForwarding", "WindowsFirewall", "WindowsServerAssessment", "WireData", "WireData2"] : lower(v)], lower(x))]))
      )
    ])
    error_message = "must be one of: \"AADDomainServices\", \"ADAssessment\", \"ADAssessmentPlus\", \"ADReplication\", \"ADSecurityAssessment\", \"AlertManagement\", \"AntiMalware\", \"ApplicationInsights\", \"AzureAssessment\", \"AzureSecurityOfThings\", \"AzureSentinelDSRE\", \"AzureSentinelPrivatePreview\", \"BehaviorAnalyticsInsights\", \"ChangeTracking\", \"CompatibilityAssessment\", \"ContainerInsights\", \"Containers\", \"CustomizedWindowsEventsFiltering\", \"DeviceHealthProd\", \"DnsAnalytics\", \"ExchangeAssessment\", \"ExchangeOnlineAssessment\", \"IISAssessmentPlus\", \"InfrastructureInsights\", \"InternalWindowsEvent\", \"LogManagement\", \"Microsoft365Analytics\", \"NetworkMonitoring\", \"SCCMAssessmentPlus\", \"SCOMAssessment\", \"SCOMAssessmentPlus\", \"Security\", \"SecurityCenter\", \"SecurityCenterFree\", \"SecurityInsights\", \"ServiceMap\", \"SfBAssessment\", \"SfBOnlineAssessment\", \"SharePointOnlineAssessment\", \"SPAssessment\", \"SQLAdvancedThreatProtection\", \"SQLAssessment\", \"SQLAssessmentPlus\", \"SQLDataClassification\", \"SQLThreatDetection\", \"SQLVulnerabilityAssessment\", \"SurfaceHub\", \"Updates\", \"VMInsights\", \"WEFInternalUat\", \"WEF_10x\", \"WEF_10xDSRE\", \"WaaSUpdateInsights\", \"WinLog\", \"WindowsClientAssessmentPlus\", \"WindowsEventForwarding\", \"WindowsFirewall\", \"WindowsServerAssessment\", \"WireData\", \"WireData2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_query_pack_queries : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


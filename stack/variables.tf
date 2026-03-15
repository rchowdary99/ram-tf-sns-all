
variable "region" {
    type = string
    description = "Taarget account for AWS resource"
  
}

variable "CommonTags" {
    type = string
    description = "Common tags for all environments and regions are applied to all resources created by the given provider"
  
}

variable "EnvCommonTags" {
    type = string
    description = "Common tags for all environments and regions are applied to all resources created by the given provider"
  
}

variable "snsTopic" {
    description = "Map of SNS Topic name with optional properties"
    type = map(object({
      display_name = string
      kms_master_key_id =   optional(string, null)
      create_topic_policy = optional(bool, false)
      create_default_topic_policy = optional(bool, false)
      subscriptions = map(object({
        protocol = string
        endpoint = string
        raw_message_delivery =  optional(bool, false)
        filter_policy   =   optional(string)
        delivery_policy =   optional(string)
        redrive_policy  =   optional(string)
        
      }))
    }))
  
}
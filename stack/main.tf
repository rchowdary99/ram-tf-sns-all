module "sns" {
    source      = "terraform-aws-modules/sns/aws"
    version     =   "~>5.0"
    for_each    = var.snsTopic  
    name        = each.key
    display_name  = each.value.display_name
    create_topic_policy =   each.value.create_topic_policy
    topic_policy    =   file("./resoucepolicies/${each.key}.json.tpl")
    subscriptions    =   each.value.subscriptions
    kms_master_key_id   =   each.value.kms_master_key_id
    
}
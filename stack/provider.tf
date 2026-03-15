

provider "aws" {
    profile = "target"

    default_tags {
      tags = merge(
        var.CommonTags,
        var.EnvCommonTags
              )
    }
  
}
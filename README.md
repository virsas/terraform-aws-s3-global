# Terraform AWS S3 Global Module

A Terraform module for managing the account level [Amazon S3 Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html) configuration. The settings apply to every bucket in the AWS account and region of the provider used, and they take precedence over any bucket level ACL or bucket policy that would otherwise grant public access.

## Features

- **Account Wide Public Access Block**: Manages the single S3 public access block configuration for the whole AWS account.
- **Public ACL Blocking**: Rejects `PUT Bucket ACL`, `PUT Object ACL` and `PUT Object` calls that would grant public access.
- **Public Policy Blocking**: Rejects bucket policies that would make a bucket or its objects publicly accessible.
- **Existing ACL Enforcement**: Ignores public ACLs that already exist on buckets and objects in the account.
- **Public Bucket Restriction**: Limits access to buckets with public policies to the bucket owner and AWS services.
- **Secure Defaults**: Every setting defaults to `true`, so applying the module with no inputs locks the account down.

---

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0, < 7.0 |

---

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0, < 7.0 |

---

## Usage Examples

### Basic Example

Block all public access in the account using the secure defaults:

```hcl
provider "aws" {
  region = "eu-west-1"
}

module "s3_global" {
  source = "git::https://github.com/virsas/terraform-aws-s3-global.git?ref=v3.0"
}
```

### Advanced Example

Keep public ACLs blocked but allow public bucket policies, for example in an account that serves a static website directly from S3:

```hcl
provider "aws" {
  region = "eu-west-1"
}

module "s3_global" {
  source = "git::https://github.com/virsas/terraform-aws-s3-global.git?ref=v3.0"

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = false
  restrict_public_buckets = false
}
```

> [!NOTE]
> The S3 public access block is a single account wide resource, so this module must be instantiated at most once per AWS account. Managing it from two states or two module calls makes the two configurations overwrite each other on every apply.

---

## Resources

| Name | Type |
|------|------|
| [aws_s3_account_public_access_block.vss](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_account_public_access_block) | resource |

---

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_block_public_acls"></a> [block\_public\_acls](#input\_block\_public\_acls) | Whether `PUT Bucket ACL`, `PUT Object ACL` and `PUT Object` calls fail if the specified ACL allows public access. | `bool` | `true` | no |
| <a name="input_block_public_policy"></a> [block\_public\_policy](#input\_block\_public\_policy) | Whether `PUT Bucket policy` calls are rejected if the specified bucket policy allows public access. | `bool` | `true` | no |
| <a name="input_ignore_public_acls"></a> [ignore\_public\_acls](#input\_ignore\_public\_acls) | Whether all public ACLs on buckets in this account and on the objects they contain are ignored. | `bool` | `true` | no |
| <a name="input_restrict_public_buckets"></a> [restrict\_public\_buckets](#input\_restrict\_public\_buckets) | Whether access to buckets with public policies is restricted to the bucket owner and AWS services. | `bool` | `true` | no |

---

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_id"></a> [id](#output\_id) | The AWS account ID that the public access block configuration applies to. |

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

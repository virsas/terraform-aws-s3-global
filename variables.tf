variable "block_public_acls" {
  description = "PUT Bucket ACL, PUT Object ACL and PUT Object if request includes a public ACL calls will fail if the specified ACL allows public access. Defaults to true"
  type        = bool
  default     = true
}
variable "block_public_policy" {
  description = "Reject calls to PUT Bucket policy if the specified bucket policy allows public access. Defaults to true"
  type        = bool
  default     = true
}
variable "ignore_public_acls" {
  description = "Ignore all public ACLs on buckets in this account and any objects that they contain. Defaults to true"
  type        = bool
  default     = true
}
variable "restrict_public_buckets" {
  description = "Only the bucket owner and AWS Services can access buckets with public policies. Defaults to true"
  type        = bool
  default     = true
}
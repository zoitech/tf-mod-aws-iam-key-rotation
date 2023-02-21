# tf-mod-aws-iam-key-rotation

## Description

This module will create an IAM policy with permissions to rotate keys for the user the policy is assigned to.

The users in an AWS account are data sourced via terraform.

The IAM user policy attachment resource loops through the iam users in the data source and attaches the iam key rotation policy.

### Additional Information

When new users are created in the AWS account, they will not automatically receive the IAM key rotation policy. The terraform pipeline when run afterwards, will pick up the newly added user(s), and attach the IAM key rotation policy for each new user.

### Bugs and Known Issues

n/a

## Authors

Graham Geary
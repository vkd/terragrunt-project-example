ACCOUNT_ID?=XXX
ROLE_NAME?=XXX

-include .env

# Configuring Terragrunt to assume an IAM role
# export TG_IAM_ASSUME_ROLE := "arn:aws:iam::${ACCOUNT_ID}:role/${ROLE_NAME}"

.PHONY: plan
plan:
	terragrunt run --all plan

.PHONY: apply
apply:
	terragrunt run --all --non-interactive apply

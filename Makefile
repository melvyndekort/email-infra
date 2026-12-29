.PHONY: init plan apply destroy fmt

init:
	cd terraform && terraform init

plan: init
	cd terraform && terraform plan

apply: init
	cd terraform && terraform apply

destroy: init
	cd terraform && terraform destroy

fmt:
	cd terraform && terraform fmt

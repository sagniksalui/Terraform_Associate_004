terraform init
terraform fmt -recursive
terraform validate
terraform plan -out infra.plan
terraform show infra.plan
terraform apply infra.plan
terraform apply -auto-approve
terraform destroy -auto-approve

terraform init -upgrade
terraform fmt -check
terraform plan -refresh-only
terraform apply -refresh-only
terraform apply -replace='aws_instance.amazon_linux_instance[0]'
terraform apply -target='aws_instance.amazon_linux_instance[1]'
terraform destroy -target="aws_instance.amazon_linux_instance"

export TF_LOG="ERROR" #TRACE, DEBUG, INFO, WARN, ERROR
export TF_LOG_PATH="./terraform.log"

git status
git add .
git commit -am "10: Tenth Commit"
git push
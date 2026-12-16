terraform init
terraform fmt -recursive
terraform validate
terraform plan -out infra.plan
terraform apply infra.plan
terraform destroy -auto-approve

terraform init -upgrade
terraform fmt -check
terraform plan -refresh=false
terraform plan -refresh-only
terraform show infra.plan
terraform apply -refresh-only
terraform apply -auto-approve
terraform apply -replace='aws_instance.amazon_linux_instance[0]'
terraform apply -target='aws_instance.amazon_linux_instance[1]'
terraform destroy -target="aws_instance.amazon_linux_instance"

export TF_LOG="ERROR" #TRACE, DEBUG, INFO, WARN, ERROR
export TF_LOG_PATH="./terraform.log"

git status
git add .
git commit -am "11: Eleventh Commit"
git push
Apply according to workspace

For Dev:

terraform workspace select dev
terraform apply -var-file="dev.tfvars"

For Stage:

terraform workspace select stage
terraform apply -var-file="stage.tfvars"

For Prod:

terraform workspace select prod
terraform apply -var-file="prod.tfvars"

So you'll get:

dev
 └── t2.micro
     Name = terraform-dev


stage
 └── t2.small
     Name = terraform-stage


prod
 └── t3.medium
     Name = terraform-prod







1. terraform workspace list
  * default


2. terraform workspace new dev
  dev

3. terraform workspace show
   dev

4. Plan DEV
Run:
terraform plan
You should see:
Plan: 1 to add, 0 to change, 0 to destroy

5. Apply DEV
terraform apply
After confirmation:
Apply complete!
Resources: 1 added

6. Switch to STAGE
Now:
terraform workspace new stage
Check:
terraform workspace show
Output:
stage
Now run:
terraform plan
What do you expect?
Plan: 1 to add

7. Create PROD
terraform workspace new prod
Then:
terraform plan
You'll again see:
Plan: 1 to add
terraform apply


AWS
│
├── terraform-dev
├── terraform-stage
└── terraform-prod


terraform-state-bucket/
│
└── workspace-demo/
    │
    ├── terraform.tfstate
    │
    └── env:/
        ├── dev/
        │   └── terraform.tfstate
        │
        ├── stage/
        │   └── terraform.tfstate
        │
        └── prod/
            └── terraform.tfstate



S3
 │
 ├── Dev State
 ├── Stage State
 └── Prod State            
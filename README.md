# infra-lab

Hands-on Linux, Docker and Kubernetes lab.

## aws-server: a web server on AWS, built with Terraform

`aws-server/` creates, from code:

- an Ubuntu 24.04 server on AWS (EC2, `t3.micro`, Singapore region)
- a firewall (security group): SSH from my own IP only, HTTP and HTTPS open
- Caddy installed at first boot, serving a test page
- safer server settings: encrypted disk, IMDSv2 required
- a monthly budget alarm that emails me if spending passes the limit

GitHub Actions (`.github/workflows/terraform.yml`) checks the code on every change:
formatting, `terraform validate`, and a syntax check of the startup script.
It never touches AWS, and no AWS keys are stored on GitHub.

### Run it

```bash
cd aws-server
cp terraform.tfvars.example terraform.tfvars   # then fill in your IP and email
terraform init
terraform plan
terraform apply
```

Open the `website` address it prints after 2–3 minutes.

### Remove everything

```bash
terraform destroy
```

Always run this when you finish, so the server does not keep costing money.

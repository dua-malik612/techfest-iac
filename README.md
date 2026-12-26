# Tech Fest Website Infrastructure

Terraform creates the AWS infrastructure and Ansible configures the website. Run from AWS CloudShell.

## Run
    source env.sh && bash setup.sh
    terraform -chdir=terraform apply
    bash inventory.sh
    cd ansible && ansible web -m ping && ansible-playbook playbook.yml && cd ..
    terraform -chdir=terraform output website_url

## Idempotency
    cd ansible && ansible-playbook playbook.yml && cd ..   # changed=0
    terraform -chdir=terraform plan                        # No changes

## Destroy
    terraform -chdir=terraform destroy

## Design decisions
- **Network:** VPC 10.0.0.0/16 with two public subnets (10.0.1.0/24, 10.0.2.0/24) in different availability zones. The load balancer needs two zones. No private subnet or NAT gateway, to keep cost low.
- **Web server:** Nginx on Ubuntu 22.04, because it is light and sufficient for a static site. The page is sent with the Ansible template module so each server shows its own hostname.
- **Load balancer:** AWS Application Load Balancer, which is managed and performs health checks.
- **Secrets:** The SSH key is generated in CloudShell and never committed. State is encrypted in a private S3 bucket with locking. No access keys are stored in the code.
- **SSH access:** Only the control machine that runs Ansible (CloudShell, /32) can use port 22.
- **Cost:** t3.micro instances, a Project tag on resources, and terraform destroy after use. The load balancer and public IPs are billed while running.
- **Extra feature:** A GitHub Actions workflow runs terraform validate on every push and pull request.

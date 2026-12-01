# Azure 3-Tier Architecture — Modular Terraform Lab

This learning project creates a small three-tier layout in a **new resource group**:

- **Web:** Ubuntu 22.04 + Nginx; the only VM with a public IP; inbound HTTP/80 and SSH/22 from your configured public IP.
- **Application:** Ubuntu 22.04 + Tomcat 9; no public IP; TCP/8080 and SSH/22 permitted only from the web VM's private IP.
- **Database:** Ubuntu 22.04 + MySQL Server; no public IP; TCP/3306 and SSH/22 permitted only from the application VM's private IP.
- Nginx routes `http://<web-public-ip>/app/` to Tomcat on the private network.
- NSGs are created in a separate security module and associated with the **subnets**.
- Static private addresses are calculated as the fourth usable address in each subnet: web `10.20.1.4`, app `10.20.2.4`, db `10.20.3.4` with the default CIDRs.

This is an educational VM-based setup, not a production reference architecture. It deliberately enables subnet default outbound access for package installation in the lab. Production environments should use an explicit outbound design (for example, NAT Gateway or Azure Firewall), harden SSH access, use private database credentials from a secret store, and avoid exposing management access to broad address ranges.

## Folder layout

```text
azure-3tier-terraform-modular/
├── versions.tf
├── provider.tf
├── main.tf                  # Resource group + module wiring
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example # Copy to terraform.tfvars and edit
└── modules/
    ├── network/
    │   ├── vnet.tf          # VNet and three subnets
    │   ├── variables.tf
    │   └── outputs.tf
    ├── security/
    │   ├── nsg.tf           # Web/app/db NSGs and rules
    │   ├── association.tf   # Attach NSGs at subnet level
    │   └── variables.tf
    └── compute/
        ├── network_interfaces.tf
        ├── vm.tf
        ├── variables.tf
        ├── outputs.tf
        └── cloud-init/
            ├── web.sh.tftpl # Nginx + reverse proxy to app tier
            ├── app.sh       # Java + Tomcat + netcat
            └── db.sh        # MySQL Server + private-network listener
```

Terraform treats all `.tf` files in a module folder as one configuration; multiple files are separated for readability. Child modules have their own variables and outputs.

## Before deployment

1. Install Terraform and Azure CLI on Windows, and use Git Bash or PowerShell.
2. Log in to the correct subscription:

   ```bash
   az login
   az account show --output table
   az account show --query id --output tsv
   ```

3. Create an SSH key if you do not already have one for this lab:

   ```bash
   ssh-keygen -t ed25519 -f ~/.ssh/azure_3tier_lab
   ```

   Keep the private key (`~/.ssh/azure_3tier_lab`) on your laptop; only the `.pub` public key is read by Terraform.

4. Copy `terraform.tfvars.example` to `terraform.tfvars`:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

5. Edit `terraform.tfvars`:
   - Set `subscription_id` to the ID returned by `az account show --query id --output tsv`.
   - Replace `admin_cidr` with your current public IPv4 address in `/32` format. In Git Bash, `curl -4 https://ifconfig.me` can show it; verify that output is the public IP you actually use to reach Azure. Example format only: `198.51.100.25/32`.
   - Check key paths and VM size. If `Standard_B1s` is unavailable or your subscription has no quota, choose a size available in your selected region.

Do not commit `terraform.tfvars`, state files, or your SSH private key to Git.

## Initialize, validate, plan, and apply

Run these commands from the project root:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Inspect the plan before applying and type `yes` only when you are satisfied with the resources and estimated costs. The code has been reviewed but not applied to your subscription; provider initialization and validation should be run in your own Terraform environment.

After creation:

```bash
terraform output
```

Open the `web_url` output in a browser. Wait for cloud-init package installation to finish; first boot can take several minutes. Then try `app_url_through_nginx`, which should return the Tomcat page via Nginx.

## Test the tiers

1. Laptop to web tier: use `web_ssh_command` or `ssh -i ~/.ssh/azure_3tier_lab azureadmin@<web-public-ip>`.
2. Web VM to app VM: from web01, test port 8080 with `nc -vz 10.20.2.4 8080` (use the `app_private_ip` output if you changed CIDRs). SSH is allowed only from web01's private IP by the app subnet NSG.
3. App VM to database: SSH from web01 to app01, then run `nc -vz 10.20.3.4 3306`. The DB NSG permits this port only from app01's private IP. An open TCP port confirms network reachability, not database authentication.
4. The database VM has no public IP and is not meant to be SSH-accessible directly from your laptop.

### SSH hop: laptop → web01 → app01 → db01

In Git Bash on your laptop, start an SSH agent and load the private key locally:

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/azure_3tier_lab
ssh -A azureadmin@<web-public-ip>
```

From `web01`, connect to the app VM:

```bash
ssh azureadmin@10.20.2.4
```

From `app01`, test the database port (or SSH to `db01`):

```bash
nc -vz 10.20.3.4 3306
ssh azureadmin@10.20.3.4
```

SSH agent forwarding lets the remote VM request signatures from your laptop's agent; use it only with hosts you trust. Do not copy your private key onto the web or app VM.

## Troubleshooting first boot

A browser may show Nginx while the `/app/` URL briefly returns `502 Bad Gateway` because Tomcat is still installing. Check on the relevant VM:

```bash
sudo cloud-init status --long
sudo tail -n 80 /var/log/cloud-init-output.log
sudo systemctl status nginx       # web VM
sudo systemctl status tomcat9     # app VM
sudo systemctl status mysql       # database VM
```

## Clean up to stop ongoing VM charges

From the same project directory, run:

```bash
terraform destroy
```

Inspect the destruction plan and type `yes` only if you want to remove all resources in this Terraform state. It deletes the dedicated resource group resources created by the project; do not manually change the backend or state folder while cleaning up.

## Notes

- This project installs Nginx, Tomcat 9, and MySQL Server; package installation requires outbound internet connectivity.
- MySQL is configured to listen on network interfaces, but no remote database user or password is created. Add a least-privilege application user and securely store the credential before making real DB queries.
- The lab currently allows outbound flows using Azure's subnet default outbound behavior to simplify bootstrap. For production, disable default outbound access and design explicit egress.
- Current provider constraints use AzureRM 5.x. See the official [AzureRM provider docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/index) for version-specific details.

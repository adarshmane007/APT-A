# One-Click Deployment: Private EC2 behind Load Balancer (Terraform)

This project demonstrates a one-click deployment of a simple REST API running on private EC2 instances in an Auto Scaling Group (ASG). The instances are fronted by a load balancer, with health checks configured at `/health`. All logs print to stdout. EC2s are deployed in private subnets with **no public IPs**, and egress traffic flows through a NAT Gateway.

---

## 📌 Objective
The original assignment required deployment behind an **Application Load Balancer (ALB)** with target groups.  
However, due to **AWS account restrictions**, ALB creation was not permitted.  
To overcome this, the architecture was adapted to use a **Classic Load Balancer (CLB)**, which directly registers EC2 instances without target groups.  

This adaptation still satisfies the assessment requirements:
- Private EC2s in ASG
- Health checks
- Secure networking
- One-click reproducibility via Terraform

---

## 🚀 Deploy (One-Click)
Run:
```bash
./scripts/deploy.sh
```

This executes `terraform apply -auto-approve` and provisions the entire stack.

---

## 🧪 Test
After deployment, copy the Load Balancer DNS name from Terraform outputs:

```bash
terraform output clb_dns_name
```

Open in browser or curl:
- `http://<LB_DNS>/` → returns `Hello from private EC2 behind CLB`
- `http://<LB_DNS>/health` → returns `ok`

---

## 🗑️ Teardown
To avoid AWS charges, destroy the stack with:
```bash
./scripts/destroy.sh
```

---

## 🖼️ Screenshots

Screenshots captured during deployment and testing are included in the `screenshots/` folder:

- **Private EC2 Instances**  
  ![Private Instances](screenshots/private-instances.png)  
  Shows EC2s in private subnets with no public IPs.

- **Terraform Execution**  
  ![Terraform Execution](screenshots/Terraform-Execution.png)  
  Demonstrates successful Terraform apply and ASG creation.

- **DNS Access**  
  ![DNS Access](screenshots/DNS-Access.png)  
  Browser test hitting the CLB DNS, returning the API response.

---

## 📝 Notes on Architecture Adaptation
- **Original Requirement**: ALB + Target Group + ASG  
- **Challenge**: AWS account restrictions prevented ALB creation.  
- **Solution**: Used Classic Load Balancer (CLB) instead.  
  - CLB attaches directly to EC2 instances in the ASG.  
  - Health checks configured at `/health`.  
  - Security groups ensure only CLB can reach EC2s.  
- **Outcome**: Fully functional deployment, validated via DNS access and health checks.

---

## ✅ Deliverables
- `terraform/` folder with IaC code
- `app/` folder with Node.js REST API
- `scripts/` folder with deploy/destroy scripts
- `screenshots/` folder with captured evidence
- `README.md` with deployment, testing, teardown, and adaptation notes

---

<<<<<<< HEAD
\# Terraform AWS VPC \& Nginx Web Server 🚀



This project demonstrates how to use \*\*Terraform\*\* to provision cloud infrastructure on \*\*AWS\*\* using \*\*Infrastructure as Code (IaC)\*\* principles.



The setup creates a complete networking environment and deploys a public-facing EC2 instance running \*\*Nginx\*\*, all without using the AWS Console.



---



\## 🏗️ Architecture Overview



The infrastructure includes:



\- Custom AWS VPC (`10.0.0.0/16`)

\- Public Subnet (`10.0.1.0/24`)

\- Internet Gateway

\- Route Table with internet access

\- Security Group (HTTP \& SSH)

\- EC2 Instance (Ubuntu 22.04)

\- Automated Nginx installation using User Data



Internet

|

Internet Gateway

|

Route Table

|

Public Subnet

|

Security Group

|

EC2 Instance (Nginx)



---



\## ⚙️ Technologies Used



\- Terraform

\- AWS (EC2, VPC, Security Groups)

\- Ubuntu 22.04 LTS

\- Nginx

\- Git \& GitHub



---



\## 📁 Project Structure



```bash

terraform-vpc-nginx/

├── main.tf        # Provider, Security Group, EC2 instance

├── vpc.tf         # VPC, Subnet, Internet Gateway, Route Table

├── .gitignore     # Ignore Terraform state and cache files

└── README.md


🚀 How to Run This Project

1️⃣ Prerequisites



AWS Account



AWS CLI configured (aws configure)



Terraform installed



IAM user with EC2 \& VPC permissions

2️⃣ Initialize Terraform

terraform init



3️⃣ Review the Execution Plan

terraform plan



4️⃣ Apply the Infrastructure

terraform apply





Type yes when prompted.



5️⃣ Access the Web Server



Go to AWS Console → EC2



Copy the Public IPv4 Address of the instance



Open it in a browser:



http://<PUBLIC-IP>





You should see:



Deployed via Terraform by Shivanand



🧹 Cleanup (Important)



To avoid AWS charges:



terraform destroy



🔐 Security Notes



SSH (port 22) is open for learning purposes.



For production use, restrict SSH access to specific IPs.



Terraform state files are excluded using .gitignore.



🧠 Key Learning Outcomes



Infrastructure as Code with Terraform



AWS networking fundamentals (VPC, Subnets, Routing)



EC2 provisioning and bootstrapping



Security Groups and firewall rules



Git version control for infrastructure



👨‍💻 Author



Shivanand Patil

DevOps / Cloud Engineer



GitHub: https://github.com/shivanand-B-Patil



LinkedIn: (Add your LinkedIn profile here)



⭐ Final Note



This project is built for learning, practice, and interview preparation and reflects real-world DevOps workflows.





---



\## ✅ After This



Run:

```bash

git add README.md

git commit -m "Add project README"

git push



🏆 This README Helps You Because



Recruiters actually read it



Shows you understand IaC concepts



Makes your GitHub profile professional



Easy to explain in interviews

=======
# terraform-vpc-nginx
Infrastructure as Code project using Terraform to provision an AWS VPC with a public subnet and deploy an EC2-based Nginx web server, fully automated and reproducible.
>>>>>>> 6c73e34b633a16fd01c352b3473e5c11b70e349b

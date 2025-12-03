# Packer Image Factory  
Multi-hypervisor golden image build pipeline for AWS, vSphere, and Proxmox.

---

## 🎯 Purpose
This repository standardizes:

- Ubuntu cloud images  
- K3s-ready images  
- Containerd/Docker bootstrap  
- CIS-hardening (optional)  
- VMware + Proxmox templates  
- Cloud-init injection

This forms the OS-level foundation for platform engineering.

---

## 🛠 Image Targets

### AWS AMIs
- EKS nodes  
- Bastion hosts  

### VMware Templates
- Ubuntu 20.04  
- Ubuntu 22.04  

### Proxmox Templates
- Ubuntu 20.04  
- Ubuntu 22.04  

---

## 🚀 Build Example

```bash
cd vmware/ubuntu22-04
packer init .
packer build ubuntu-22.04.pkr.hcl
```

---

🗂 Directory Structure

```shell
aws-ami/
vmware/
proxmox/
shared/
docs/
```

---

📘 Documentation
- `docs/image-strategy.md`
- `docs/hardening-notes.md`

---

🤝 Contributing

Each template must:
- use HCL2 syntax
- include cloud-init templates
- pass packer validate
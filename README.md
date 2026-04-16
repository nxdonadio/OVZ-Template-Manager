# OpenVZ Template & Distribution Suite (OVZ-TDS) 🚀

A specialized toolkit for web hosting providers and data centers using **OpenVZ 7**. This suite automates the creation of "Golden Images" (pre-configured templates) and ensures they are synchronized across a multi-node cluster.

## 🌟 Key Features
- **Automated Image Creation:** Package existing containers into compressed templates.
- **Cache Conversion:** Utilizes `ovz-template-converter` to prepare templates for deployment.
- **Cluster Synchronization:** Refactored loop-based distribution using `rsync` over custom SSH ports.
- **Error Handling:** Verifies container status and mount points before execution.

## 📂 Use Case: Web Hosting Templates
Designed to create optimized images for:
- **AlmaLinux 8/9** with **cPanel/WHM** (v110+)
- **Ubuntu/Debian** with **Plesk Obsidian**
- Clean OS Minimal installs for fast VPS provisioning.

## ⚙️ Usage
1. **Create Template:**
   `sudo ./bin/create_image.sh`
2. **Distribute to Cluster:**
   `sudo ./bin/sync_nodes.sh`

**Note:** Ensure SSH keys are exchanged with all nodes for passwordless `rsync` execution.

**Author:** Nexar Donadio — **CISSP** | Infrastructure Automation Specialist.

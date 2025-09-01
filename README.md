# Terraform Reusable PostgreSQL Module (AWS / GCP / VPS)

Module ini menyederhanakan provisioning PostgreSQL di tiga target:
1. **AWS RDS** (`platform = "aws"`)
2. **GCP Cloud SQL** (`platform = "gcp"`)
3. **VPS / Bare VM (Ubuntu)** (`platform = "vps"`)

> Catatan: Untuk *VPS*, modul menggunakan `null_resource` + `remote-exec` via SSH untuk instalasi PostgreSQL di host Ubuntu yang sudah tersedia. Untuk produksi, pertimbangkan Packer/Ansible atau image siap pakai + cloud-init.

## Struktur
- `modules/aws_rds`: RDS PostgreSQL
- `modules/gcp_cloudsql`: Cloud SQL for PostgreSQL
- `modules/vm_postgres`: Instalasi PostgreSQL pada VPS Ubuntu
- `examples/*`: Contoh pemakaian per platform

## Input Utama (root)
- `platform` : `"aws" | "gcp" | "vps"`
- Variabel lain diwariskan ke submodule terkait.

## Output Utama (root)
- `connection_info` : informasi koneksi (host, port, db, user)
- `instance_id` : id instance yang dibuat

## Cara Pakai Singkat
Lihat folder `examples/` untuk contoh. Jalankan:
```bash
terraform init
terraform apply -auto-approve
```

## ⚠️ Keamanan dan Best Practices

### Variable Sensitif
- **JANGAN** commit file `*.tfvars` ke git repository
- Gunakan `terraform.tfvars.example` sebagai template
- Copy ke `terraform.tfvars` dan isi dengan nilai aktual
- File `terraform.tfvars` sudah di-ignore oleh `.gitignore`

### Cara Setup Variable
1. Copy file example: `cp terraform.tfvars.example terraform.tfvars`
2. Edit `terraform.tfvars` dengan nilai aktual Anda
3. Jalankan Terraform: `terraform apply`

### Environment Variables (Alternatif)
Anda juga bisa menggunakan environment variables:
```bash
export TF_VAR_password="your_password"
export TF_VAR_aws_region="ap-southeast-1"
terraform apply
```

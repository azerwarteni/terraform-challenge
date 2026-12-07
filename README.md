# Challenge Terraform – Remote backend S3

Infrastructure AWS (VPC, subnet public, IGW, route table, Security Group, EC2 nginx)
découpée en modules, avec un état Terraform distant dans S3 (un fichier d'état par membre).

## Structure

```
modules/
  vpc/        VPC
  network/    subnet, internet gateway, route table
  security/   Security Group (SSH + HTTP)
  compute/    EC2 Amazon Linux 2023 + nginx
envs/
  membre1..4/ un déploiement par membre (backend.tf + main.tf)
scripts/
  setup-bucket.sh   crée le bucket S3 + met à jour backend.tf
  deploy-all.sh     apply/destroy des 4 envs
```

Chaque `envs/membreN` a sa propre `key` d'état : `challenge/membreN/terraform.tfstate`.

## Prérequis

- Terraform >= 1.10 (`use_lockfile` pour le verrouillage S3)
- AWS CLI
- Credentials AWS Academy dans `~/.aws/credentials` (à renouveler à chaque session du lab)

## Utilisation

```bash
./scripts/setup-bucket.sh tfstate-g1cimc-VOTRENOM-2026   # une seule fois
cd envs/membre1
terraform init      # "Successfully configured the backend s3"
terraform plan
terraform apply
aws s3 ls s3://tfstate-g1cimc-VOTRENOM-2026/challenge/membre1/
terraform destroy   # à la fin, pour économiser les crédits
```

## Rappels

- Ne jamais pousser `.tfstate`, `.terraform/` ni les credentials.
- Committer `.terraform.lock.hcl`.
- SSH ouvert à `0.0.0.0/0` : acceptable pour le TP, à restreindre en vrai projet.

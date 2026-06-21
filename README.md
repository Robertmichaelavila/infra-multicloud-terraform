# infra-multicloud-terraform

Resumo curto
- Repositório com configurações Terraform para ambientes GCP e AWS e módulos reutilizáveis.

O que subir
- Todos os arquivos `.tf` (raiz, `aws/`, `gcp/`, `modules/`).
- Diretório `modules/` completo.
- `providers.tf` e `outputs.tf`.
- `terraform.tfvars.example` (use um arquivo de exemplo, não valores reais).
- `README.md`, `LICENSE` e `.terraform.lock.hcl` (se presente).

O que NÃO subir
- Estado e backups: `*.tfstate`, `*.tfstate.backup`.
- Diretório `.terraform/` gerado localmente.
- Arquivos com credenciais ou chaves privadas (por ex. `*.pem`, `id_rsa`).
- Arquivos `*.tfvars` que contenham valores reais — mantenha apenas `terraform.tfvars.example`.

Boas práticas
- Use um backend remoto (S3/GCS + locking) para armazenar o estado e evitar commitar estados locais.
- Passe credenciais via variáveis de ambiente ou secret manager do seu CI/CD, não pelo repositório.
- Mantenha `terraform.tfvars.example` com placeholders e documente como preencher.
- Conserve `.terraform.lock.hcl` no repositório para garantir versões de provedores.

Exemplo de `terraform.tfvars.example`
```
gcp_project_id = "YOUR_GCP_PROJECT_ID"
gcp_region     = "us-central1"
gcp_zone       = "us-central1-a"

aws_region     = "us-east-2"
aws_key_name   = "YOUR_AWS_KEYPAIR_NAME"
```

Uso rápido
1. Inicializar providers:
```bash
terraform init
```
2. Validar / planejar:
```bash
terraform validate
terraform plan -var-file=environments/dev/terraform.tfvars
```
3. Aplicar (recomendado com backend remoto):
```bash
terraform apply -var-file=environments/dev/terraform.tfvars
```

Sugestão de nome para o repositório
- `infra-multicloud-terraform` (ou `terraform-multicloud`)

Notas finais
- Antes de commitar, verifique que não há `*.tfstate` locais nem diretórios `.terraform/` gerados.

- Foi adicionada uma amostra de variáveis para o ambiente `dev`: `environments/dev/terraform.tfvars.example`.
	- Como usar: copie e edite para criar o arquivo real (não commitável):

```bash
cp environments/dev/terraform.tfvars.example environments/dev/terraform.tfvars
# editar environments/dev/terraform.tfvars e preencher valores reais
```

	- Para executar com o arquivo local:

```bash
terraform init
terraform plan -var-file=environments/dev/terraform.tfvars
terraform apply -var-file=environments/dev/terraform.tfvars
```

	- Atenção: não commite `environments/dev/terraform.tfvars` (já listado em `.gitignore`).

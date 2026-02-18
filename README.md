# TP Cloud - Simulation Cloud avec Docker (Packer, Ansible, Terraform)

Bonjour, voici le rendu de mon TP pour le déploiement d'une stack LAMP.
**Version "Local Cloud"** : Utilisation de Docker pour simuler le Cloud Provider (solution validée pour éviter les frais AWS).

L'objectif est de prouver la maîtrise de la chaîne IaC (Infrastructure as Code) complète.

## Architecture

1. **Ansible** : Installe Apache, PHP, MariaDB et configure le site.
2. **Packer** : Construit une **Image Docker** (au lieu d'une AMI) contenant la config Ansible.
3. **Terraform** : Déploie un **Conteneur Docker** (au lieu d'une EC2) à partir de l'image Packer.

## Prérequis & Installation

Ce projet est conçu pour être **100% portable** (Windows, macOS, Linux) car tout tourne dans Docker.
Il suffit d'installer les outils de base.

### 1. Installer Docker

- **Windows/Mac** : Installez [Docker Desktop](https://www.docker.com/products/docker-desktop).
- **Linux** : `sudo apt install docker.io`

### 2. Installer Packer & Terraform

| Système | Commandes d'installation |
|---------|-------------------------|
| **macOS** (via Homebrew) | `brew tap hashicorp/tap && brew install hashicorp/tap/packer hashicorp/tap/terraform` |
| **Windows** (via Chocolatey) | `choco install packer terraform` |
| **Linux** (Ubuntu/Debian) | `sudo apt-get update && sudo apt-get install packer terraform` |

### Étape 1 : Construire l'image (Packer)

On se place dans le dossier `packer` et on lance le build.
Ça va créer une image Docker locale nommée `lamp-stack-image`.

```bash
cd packer
packer init .
packer build docker-ubuntu.pkr.hcl
```

### Étape 2 : Déployer l'infrastructure (Terraform)

On utilise le script `deploy.ps1` qui corrige automatiquement le bug de version d'API Docker.

```powershell
cd ../terraform
.\deploy.ps1
```

Valider avec `yes` quand demandé.

### Étape 3 : Vérifier

Ouvrir [http://localhost:8080](http://localhost:8080) dans le navigateur.
et voila le message apparait "Hello World...".

### Nettoyage

```bash
terraform destroy
```

## Intégration Continue (CI/CD)

Le workflow `.github/workflows/deploy.yml` lance `terraform validate` et `terraform plan` à chaque push pour vérifier que le code est propre.

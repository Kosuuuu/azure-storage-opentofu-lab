# Azure Blob Storage i OpenTofu

[![Walidacja OpenTofu](https://github.com/Kosuuuu/azure-storage-opentofu-lab/actions/workflows/tofu-validate.yml/badge.svg?branch=main&event=push)](https://github.com/Kosuuuu/azure-storage-opentofu-lab/actions/workflows/tofu-validate.yml)

Projekt uczelniany z kursu „Podstawy technologii chmurowych” na Politechnice
Krakowskiej (Lab 3). W OpenTofu skonfigurowałem konto Azure Storage, prywatny
kontener z plikami oraz dostęp przez SAS tylko do odczytu. Stan infrastruktury
przechowywałem w osobnym kontenerze Azure Blob Storage.

## Co definiuje konfiguracja

| Obszar | Szczegóły |
| --- | --- |
| Blob Storage | Storage Account typu StorageV2, prywatny kontener `shared-files` i trzy przykładowe pliki |
| Zdalny stan | Backend `azurerm`, istniejący kontener stanu i uwierzytelnianie przez Microsoft Entra ID |
| Dostęp | Role RBAC na koncie magazynu i odczyt obiektów przez HTTPS za pomocą Account SAS |
| Cykl życia | Przeniesienie do warstwy Cool po 7 dniach bez dostępu, do Cold po 14 dniach i usunięcie po 30 dniach od utworzenia |

W publicznej wersji nazwy zasobów podaje się w konfiguracji lokalnej, a pliki
testowe są w katalogu [`files/`](files/). Domyślna ważność SAS to jedna godzina.

## Weryfikacja z laboratorium

Sprawdziłem blokadę zdalnego stanu, pobieranie pliku z prywatnego kontenera
przez SAS i zgodność sum SHA-256 pobranego pliku z oryginałem.

## Walidacja lokalna

Wymagany jest OpenTofu 1.13. W katalogu repozytorium można sprawdzić konfigurację
bez logowania do Azure:

```bash
tofu fmt -check -recursive
tofu init -backend=false -input=false
tofu validate
```

## Plan we własnej subskrypcji

Przygotuj istniejącą grupę zasobów dla labu oraz konto Storage z kontenerem na
stan. Tożsamość z Azure CLI potrzebuje dostępu do danych kontenera stanu oraz
uprawnień do tworzenia zasobów i przypisywania ról w grupie labu.

W PowerShellu:

```powershell
az login
$env:ARM_SUBSCRIPTION_ID = (az account show --query id -o tsv)

Copy-Item backend.example.hcl backend.local.hcl
Copy-Item terraform.tfvars.example terraform.tfvars
```

W plikach lokalnych uzupełnij nazwy istniejącego backendu i grupy zasobów labu
oraz wybierz globalnie unikalną nazwę nowego konta Storage. Następnie:

```powershell
tofu init -reconfigure -backend-config=backend.local.hcl
tofu plan
```

Po wdrożeniu wartości wyjściowe z SAS służą do lokalnej weryfikacji pobrania.
Stan, zapisane plany i adresy SAS mogą zawierać dane dostępowe. Przechowuj je
poza publicznym repozytorium.

# Azure Blob Storage i OpenTofu

[![Walidacja OpenTofu](https://github.com/Kosuuuu/azure-storage-opentofu-lab/actions/workflows/tofu-validate.yml/badge.svg?branch=main&event=push)](https://github.com/Kosuuuu/azure-storage-opentofu-lab/actions/workflows/tofu-validate.yml)

Lab 3 z kursu „Podstawy technologii chmurowych” na Politechnice Krakowskiej.
W OpenTofu skonfigurowałem prywatny kontener z plikami i dostęp przez SAS tylko
do odczytu. Stan infrastruktury przechowywałem w osobnym kontenerze Azure
Blob Storage.

## Co definiuje konfiguracja

| Obszar | Szczegóły |
| --- | --- |
| Blob Storage | Storage Account typu StorageV2, prywatny kontener `shared-files` i trzy przykładowe pliki |
| Zdalny stan | Backend `azurerm`, istniejący kontener stanu i uwierzytelnianie przez Microsoft Entra ID |
| Dostęp | Role RBAC na koncie magazynu i odczyt obiektów przez HTTPS za pomocą Account SAS |
| Cykl życia | Przeniesienie do warstwy Cool po 7 dniach bez dostępu, do Cold po 14 dniach i usunięcie po 30 dniach od utworzenia |

Nazwy zasobów podajesz w konfiguracji lokalnej. Przykładowe dane są w katalogu
[`files/`](files/). Domyślnie SAS jest ważny przez godzinę.

## Weryfikacja z laboratorium

W labie sprawdziłem blokadę zdalnego stanu. Pobrałem plik z prywatnego kontenera
przez SAS i potwierdziłem, że jego suma SHA-256 zgadza się z sumą oryginału.

## Walidacja lokalna

GitHub Actions sprawdza formatowanie, pobiera providera AzureRM i uruchamia
`tofu validate`. Te same polecenia możesz wykonać lokalnie w OpenTofu 1.13,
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

Po wdrożeniu możesz użyć adresu wyjściowego z SAS do sprawdzenia pobrania pliku.
Stan, zapisane plany i adresy SAS mogą zawierać dane dostępowe. Przechowuj je
poza publicznym repozytorium.

# Azure Blob Storage i OpenTofu

Projekt uczelniany z Azure i Infrastructure as Code. W OpenTofu
skonfigurowałem konto Storage Account, prywatny kontener Blob Storage oraz
dostęp do wybranych plików przez SAS z uprawnieniami tylko do odczytu.

## Zakres

| Obszar | Co zrobiłem |
| --- | --- |
| Zasoby Azure | Utworzyłem prywatny kontener i umieściłem w nim trzy przykładowe pliki |
| Stan infrastruktury | Skorzystałem ze zdalnego backendu OpenTofu w Azure Blob Storage i sprawdziłem blokadę stanu |
| Dostęp | Skonfigurowałem przypisania ról RBAC i zweryfikowałem pobranie pliku przez SAS tylko do odczytu |
| Utrzymanie danych | Skonfigurowałem politykę cyklu życia blobów i sprawdziłem operacje na wersjach zdalnego stanu |

Zdalny backend przechowuje stan OpenTofu. Oddzielny kontener przechowuje pliki
udostępniane w ćwiczeniu. SAS określa zakres i czas dostępu do danych.

## Jak sprawdziłem wynik

- `tofu plan` pozwolił sprawdzić plan zmian.
- Polecenia Azure CLI potwierdziły dostęp do zasobów Storage.
- Porównałem sumę SHA-256 pobranego pliku z sumą oryginału.
- Po zakończeniu ćwiczenia wysłałem repozytorium na zdalną gałąź `main`.

## Pliki konfiguracji

W źródłowym labie konfiguracja została podzielona na backend, konto Storage,
bloby, uprawnienia RBAC i wartości wyjściowe. To repozytorium zawiera opis wykonania ćwiczenia i jego weryfikacji.

# Document Inbox & Folder Hygiene (macOS)

Aplikacja macOS (SwiftUI) do **szybkiego ogarniania dokumentów**:
- **Inbox** – workflow decyzyjny (zostaw / przenieś / usuń / pomiń)
- **Folder Hygiene** – analiza bałaganu + bezpieczne sugestie

Produkt celuje w codzienne użycie, prostotę i bezpieczeństwo (preview + undo).

---

## MVP – Backlog z dokładnymi wskazówkami

### Etap 0 — Fundamenty

#### 0.1 Utworzenie projektu
- Xcode → New Project → **macOS App**
- UI: SwiftUI
- Włącz Git

**Definition of Done**
- App uruchamia się i renderuje pusty widok

#### 0.2 Struktura projektu
App/
UI/
Inbox/
Hygiene/
Services/
FileSystem/
Analysis/
Models/
Persistence/
Utils/

**DoD**
- Projekt się kompiluje
- Struktura katalogów gotowa

---

## Etap 1 — Dostęp do folderu

### 1.1 Wybór folderu (Inbox)
**Cel:** user wybiera folder (np. Downloads)

**Kroki**
- `NSOpenPanel` → tylko foldery
- Zapis **security-scoped bookmark** do `Application Support`
- Przy starcie aplikacji: odczyt bookmarka

**Wskazówki**
- Nie zapisuj samej ścieżki (sandbox)
- Zawsze `startAccessingSecurityScopedResource()` + `defer stop`

**DoD**
- Folder działa po restarcie aplikacji

### 1.2 Onboarding
- Komunikaty:
  - „Nie usuwamy plików bez zgody”
  - „Możesz cofnąć operacje”
- Przycisk „Choose folder”

**DoD**
- Jasne info o bezpieczeństwie

---

## Etap 2 — Listowanie plików

### 2.1 FileService
**Cel:** lista dokumentów

**Model**
```swift
FileItem {
  id
  url
  name
  ext
  sizeBytes
  createdAt
  modifiedAt
  lastOpenedAt?
}
```
**Kroki**
FileManager.contentsOfDirectory
Resource values (.fileSizeKey, .contentModificationDateKey)
Filtrowanie: PDF / JPG / PNG / DOCX
**DoD**
Lista plików dostępna w ViewModelu
## 2.2 Inbox List UI
List
Kolumny: nazwa, rozmiar, data
Obsługa selection
**DoD**
Wybór pliku aktualizuje selectedFile
Etap 3 — Podgląd dokumentów
## 3.1 Preview
Layout: NavigationSplitView lub HStack
PDF → PDFKit (PDFView)
Obraz → NSImage
Wskazówki
Lazy load preview
Fallback UI dla błędów
DoD
Kliknięcie pliku pokazuje podgląd
Etap 4 — Inbox Workflow
## 4.1 Akcje
Keep / Move
Delete → FileManager.trashItem
Skip
Zachowanie
Po akcji: następny plik
Lista się aktualizuje
**DoD**
Wszystkie akcje działają na realnych plikach
## 4.2 Skróty klawiszowe
Keep → Enter
Delete → ⌫
Skip → →
Move → M
**DoD**
Da się obsłużyć Inbox bez myszy
Etap 5 — Historia i Undo
## 5.1 Operation Log
```swift
FileOperation {
  type: move | trash
  fromURL
  toURL?
  timestamp
}
```
**Kroki**
Stack ostatnich 50 operacji
Zapis do JSON
Undo
Move: pełne undo
Trash: best-effort (jeśli system zwróci URL)
**DoD**
„Undo last action” działa
Etap 6 — Folder Hygiene (Analiza)
## 6.1 AnalysisService
```swift
HygieneReport {
  totalCount
  totalSize
  oldFiles
  largeFiles
  badNames
}
```
**Heurystyki**
stare pliki (np. >90 dni)
duże pliki (np. >200MB)
złe nazwy (scan_001.pdf, IMG_1234.jpg)
**DoD**
Raport generuje sensowne wyniki
6.2 UI Raportu
**Overview**
Sekcje z listami
Sortowanie + zaznaczanie
**DoD**
Czytelny raport dla usera
# Etap 7 — Hygiene Actions
## 7.1 Sugestie
Old files → Move to Archive
Bad names → Rename
Large files → Move / Open
Zasady
Brak automatu
Preview + potwierdzenie
**DoD**
Batch actions działają
# Etap 8 — Jakość produktu
## 8.1 Settings
Extensions
Progi dni / rozmiaru
Preset „Downloads”
## 8.2 Performance
Operacje plikowe w background (Task)
UI tylko na MainActor
## 8.3 App Store readiness
Sandbox OK
Brak auto-usuwania
Jasny onboarding
**DoD**
Build przechodzi TestFlight
# Etap 9 — Opcjonalny wyróżnik
## 9.1 Triage Mode
Fullscreen
Duże przyciski
Licznik „Inbox Zero”
Definicja wersji
v1.0
Inbox workflow
Preview
Skróty klawiszowe
Undo
Hygiene report + batch actions
v1.1
Watch folder
Harmonogram
Duplikaty (hash)
Presety rename
Tech Stack
Swift 5+
SwiftUI
PDFKit
App Sandbox
JSON persistence (v1)
Cel produktu
Bezpieczne, szybkie porządkowanie dokumentów na macOS.
Nie DMS. Nie AI. Konkretny workflow.

Jeśli chcesz, mogę:
- rozbić to na **GitHub Issues** (1 issue = 1 task),
- albo dodać sekcję **Architecture Decision Records (ADR)** pod przyszłe wersje.

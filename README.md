# Kontrola nawyków

Prosta aplikacja (jeden plik `index.html`) z danymi w Supabase, bez logowania.

## 1. Supabase
1. Utwórz projekt na supabase.com.
2. **SQL Editor** → wklej zawartość `schema.sql` → **Run**.
3. **Project Settings → API** → skopiuj **Project URL** i klucz **anon public**.

## 2. Konfiguracja
W `index.html`, na samej górze skryptu, podmień:

```js
var SB_URL="PASTE_SUPABASE_URL",SB_KEY="PASTE_SUPABASE_ANON_KEY";
```

Nigdy nie wklejaj klucza `service_role`.

## 3. GitHub i Vercel
1. Utwórz repozytorium na GitHubie i wgraj `index.html`, `schema.sql`, `README.md`.
2. Na vercel.com: **Add New → Project** → wybierz repozytorium → Framework: **Other** → **Deploy**.
3. Otwórz adres na telefonie i dodaj stronę do ekranu głównego.

Bez uzupełnionej konfiguracji aplikacja działa w trybie lokalnym (dane tylko w przeglądarce).

## Uwaga
Tabele są otwarte dla każdego, kto zna adres i klucz (są widoczne w kodzie strony). Jeśli kiedyś dojdą wrażliwe dane, dodaj logowanie Supabase Auth i zmień polityki RLS na `user_id = auth.uid()`.

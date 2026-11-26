# GameZone – Základy SQL

Moje první SQL portfolio zaměřené na základy databází, filtrování a řazení dat a řešení praktických úkolů pomocí SQLite.

![SQL](https://img.shields.io/badge/SQL-z%C3%A1klady-2563eb)
![SQLite](https://img.shields.io/badge/SQLite-3.46.1-0f766e)
![Stav](https://img.shields.io/badge/stav-studijn%C3%AD%20projekt-64748b)

## O projektu

Na fiktivních datech herního obchodu GameZone se učím převádět běžné požadavky zákazníků, skladu a marketingu do SQL dotazů. Cílem je porozumět základům, umět číst výsledky a postupně řešit úkoly samostatně.

**Úroveň: začátečník.** Projekt průběžně rozšiřuji podle toho, jak zvládám jednotlivé znalosti.

## Co procvičuji

- Relační databáze, tabulky, řádky a sloupce.
- Výběr dat pomocí `SELECT` a `FROM`.
- Filtrování pomocí `WHERE` a porovnávacích operátorů.
- Textové hodnoty a jednoduché uvozovky.
- Kombinování podmínek pomocí `AND` a `OR`.
- Řazení pomocí `ORDER BY`, `ASC` a `DESC`.
- Hledání chyb, kontrolu zadání a ověřování výsledků.

## Datový model

Tabulka `games` obsahuje sedm fiktivních her. Ceny jsou v Kč, skladové zásoby v kusech.

| Sloupec | Typ | Význam |
| --- | --- | --- |
| id | INTEGER | Jedinečný identifikátor hry |
| title | TEXT | Název hry |
| genre | TEXT | Žánr |
| price | INTEGER | Cena v Kč |
| stock | INTEGER | Počet kusů na skladě |

## Praktická cvičení

| Úloha | Použité znalosti | Počet výsledků |
| --- | --- | ---: |
| Kompletní katalog | SELECT, FROM | 7 |
| Ceník her | Výběr sloupců | 7 |
| Vyprodané hry | WHERE, = | 3 |
| Nabídka do 399 Kč | WHERE, <= | 5 |
| Závodní turnaj | Textová podmínka | 3 |
| Opětovné objednání drahých her | AND, >, = | 2 |
| Marketingová kampaň | OR, < | 5 |
| Dostupné hry od nejlevnější | ORDER BY, ASC | 4 |
| Inventura skladu | ORDER BY, DESC | 4 |

Všech devět dotazů v této verzi bylo ověřeno v SQLite 3.46.1 nad uvedenými daty.

## Ukázka řešení: inventura skladu

**Zadání:** Zobrazit názvy dostupných her a počet kusů na skladě. Seřadit od největších zásob po nejmenší.

```sql
SELECT title, stock
FROM games
WHERE stock > 0
ORDER BY stock DESC;
```

**Výsledek:**

| title | stock |
| --- | ---: |
| Moon Bakery | 15 |
| Pixel Quest | 12 |
| Dungeon Dice | 7 |
| Cosmic Kart | 4 |

Podmínka `stock > 0` vyřadí vyprodané hry. Řazení `ORDER BY stock DESC` zobrazí největší zásoby jako první.

## Jak projekt vyzkoušet v DB Browser for SQLite

### Nejjednodušší postup: hotová databáze

1. Stáhněte a nainstalujte bezplatný [DB Browser for SQLite](https://sqlitebrowser.org/dl/).
2. [Stáhněte hotovou databázi GameZone.db](https://raw.githubusercontent.com/Nema4/gamezone-zaklady-sql/main/GameZone.db).
3. V programu klikněte na **Open Database** (Otevřít databázi) a vyberte stažený soubor `GameZone.db`.
4. Na záložce **Browse Data** (Procházet data) vyberte tabulku `games`. Zobrazí se všech sedm her.
5. Na záložce **Execute SQL** (Spustit SQL) napište následující příkaz a klikněte na tlačítko ▶:

```sql
SELECT * FROM games;
```

Následně můžete spouštět a upravovat jednotlivé dotazy ze souboru [sql-dotazy.sql](sql-dotazy.sql). Hotová databáze již obsahuje tabulku i všechna data; není potřeba znovu spouštět `databaze.sql`.

### Soubory v projektu

| Soubor | Účel |
| --- | --- |
| [GameZone.db](GameZone.db) | Hotová SQLite databáze se sedmi hrami |
| [databaze.sql](databaze.sql) | Textový skript pro vytvoření tabulky a vložení dat |
| [sql-dotazy.sql](sql-dotazy.sql) | Textový soubor s devíti procvičenými dotazy |
| [README.md](README.md) | Česká dokumentace a návod |

### Alternativa: vytvoření databáze od začátku

V DB Browser for SQLite klikněte na **New Database**, vytvořte novou prázdnou databázi, přejděte na **Execute SQL** a načtěte a spusťte celý soubor [databaze.sql](databaze.sql). Uložte změny pomocí **Write Changes**. Poté můžete spouštět dotazy ze souboru [sql-dotazy.sql](sql-dotazy.sql).

Kontrola hotové databáze v SQLite 3.46.1: integrita v pořádku, sedm her a všech devět dotazů vrací očekávaný počet řádků.

U dotazů bez řazení a u shodných hodnot v řadicím sloupci není konkrétní pořadí výsledků zaručeno.

## Jak se učím

Projekt vzniká při interaktivní výuce s podporou ChatGPT. SQL řešení vycházejí z mých úspěšně dokončených cvičení, včetně oprav po zpětné vazbě. ChatGPT pomohl s přípravou fiktivní databáze, sjednocením formátování, dokumentací a ověřením dotazů. Projekt není komerční zakázkou ani dokladem o absolvování certifikovaného kurzu.

## Další kroky

- [x] Výběr a filtrování dat
- [x] První dotazy s AND, OR a řazením
- [ ] Upevnit všechny základy bez nápovědy
- [ ] Samostatně vyřešit souvislou případovou studii

Mým cílem je postupně rozvíjet praktické znalosti SQL a datové analytiky.

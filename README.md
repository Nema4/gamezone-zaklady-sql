# GameZone – Základy SQL v praxi

Moje první SQL portfolio a průběžný záznam toho, jak se učím pracovat s daty. Na fiktivním herním obchodě GameZone si zkouším řešit jednoduché požadavky zákazníků, skladu a marketingu.

Začínám od základů. Mým cílem není jen zapamatovat si příkazy, ale pochopit, proč se používají, a postupně umět napsat vlastní dotaz bez nápovědy.

**Úroveň:** začátečník · **Databáze:** SQLite · **Pracovní prostředí:** DB Browser for SQLite · **Stav:** průběžný studijní projekt

[Stáhnout hotovou databázi GameZone.db](https://raw.githubusercontent.com/Nema4/gamezone-zaklady-sql/main/GameZone.db) | [Prohlédnout SQL cvičení](sql-dotazy.sql)

## Co jsem se naučil a procvičil

| Znalost | Jak ji používám |
| --- | --- |
| Tabulka, řádek, sloupec | Orientuji se v katalogu her; jeden řádek představuje jednu hru a sloupce její vlastnosti. |
| `SELECT *` | Zobrazím všechny sloupce tabulky. |
| `SELECT title, price` | Vyberu jen údaje, které potřebuji, například název a cenu. |
| `FROM` | Určím, ze které tabulky vybírám data. |
| `WHERE` | Omezím výsledek na hry splňující zadanou podmínku. |
| `=`, `>`, `<`, `<=` | Porovnávám ceny, dostupnost a další hodnoty. |
| Textové hodnoty | Filtruji podle žánru, například `genre = 'Racing'`. |
| `AND` | Kombinuji podmínky, které musí platit současně. |
| `OR` | Vyberu záznamy, u kterých platí alespoň jedna z podmínek. |
| `ORDER BY`, `ASC`, `DESC` | Řadím výsledky podle ceny nebo počtu kusů na skladě. |

Tyto znalosti jsem už použil v dokončených cvičeních. Některá jsem vyřešil samostatně, u jiných jsem upravil řešení po zpětné vazbě. Zatím je stále upevňuji.

## Databáze GameZone

Tabulka `games` obsahuje 7 fiktivních her. Ceny jsou v Kč a skladové zásoby v kusech.

| Sloupec | Datový typ | Význam |
| --- | --- | --- |
| id | INTEGER, PRIMARY KEY | Jedinečný identifikátor hry |
| title | TEXT | Název hry |
| genre | TEXT | Žánr |
| price | INTEGER | Cena v Kč |
| stock | INTEGER | Počet kusů na skladě; 0 znamená vyprodáno |

Ukázka zdrojových dat:

| id | title | genre | price | stock |
| ---: | --- | --- | ---: | ---: |
| 1 | Pixel Quest | Adventure | 399 | 12 |
| 2 | Neon Drift | Racing | 599 | 0 |
| 3 | Dungeon Dice | Adventure | 299 | 7 |
| 4 | Cosmic Kart | Racing | 399 | 4 |
| 5 | Shadow Vault | Adventure | 599 | 0 |
| 6 | Moon Bakery | Simulation | 199 | 15 |
| 7 | Turbo Cat | Racing | 249 | 0 |

Jde o malou cvičnou databázi s jednou tabulkou, nikoliv skutečný obchodní systém.

## Praktické úkoly

V souboru [sql-dotazy.sql](sql-dotazy.sql) je devět úloh, které vycházejí z dosavadní výuky. Každý dotaz lze spustit samostatně.

| Č. | Zadání | Použité znalosti | Výsledků |
| ---: | --- | --- | ---: |
| 01 | Zobrazit kompletní katalog | SELECT *, FROM | 7 |
| 02 | Připravit ceník her | Výběr sloupců | 7 |
| 03 | Najít vyprodané hry | WHERE, = | 3 |
| 04 | Nabídnout hry do 399 Kč včetně | WHERE, <= | 5 |
| 05 | Najít závodní hry | Textová podmínka | 3 |
| 06 | Najít vyprodané hry dražší než 400 Kč | AND, >, = | 2 |
| 07 | Vybrat dobrodružné nebo levné hry pro kampaň | OR, < | 5 |
| 08 | Seřadit dostupné hry od nejlevnější | ORDER BY, ASC | 4 |
| 09 | Seřadit dostupné hry podle zásob od nejvyšších | ORDER BY, DESC | 4 |

### Ukázka 1 – nabídka pro zákazníka

**Zadání:** Zobrazit název a cenu her, které stojí nejvýše 399 Kč.

```sql
SELECT title, price
FROM games
WHERE price <= 399;
```

**Co je důležité:** Operátor `<=` zahrnuje i hry za přesně 399 Kč. Dotaz vrátí pět her. Neřeší skladovou dostupnost, protože ji zadání nepožaduje.

### Ukázka 2 – doplnění zásob

**Zadání:** Najít vyprodané hry dražší než 400 Kč.

```sql
SELECT title, price
FROM games
WHERE price > 400
AND stock = 0;
```

| title | price |
| --- | ---: |
| Neon Drift | 599 |
| Shadow Vault | 599 |

**Co je důležité:** Samotná vyšší cena nestačí. Díky `AND` musí hra splnit cenovou podmínku a zároveň být vyprodaná. Výsledek může sloužit jako podklad pro rozhodování o doplnění zásob.

### Ukázka 3 – inventura skladu

**Zadání:** Zobrazit názvy dostupných her a počet kusů na skladě, od největších zásob po nejmenší.

```sql
SELECT title, stock
FROM games
WHERE stock > 0
ORDER BY stock DESC;
```

| title | stock |
| --- | ---: |
| Moon Bakery | 15 |
| Pixel Quest | 12 |
| Dungeon Dice | 7 |
| Cosmic Kart | 4 |

**Co je důležité:** Nejprve omezím výsledek na hry skladem. Pomocí `ORDER BY stock DESC` pak seřadím jejich zásoby sestupně. Výsledek ukazuje, které hry mají největší počet kusů.

U dotazů bez `ORDER BY` není pořadí výsledků zaručeno. Ani shodné hodnoty v řadicím sloupci nemají zaručené vzájemné pořadí.

## Co mi při učení pomáhá

Při cvičeních se učím rozlišovat nejen správný zápis, ale i správný význam dotazu. Z dosavadních chyb si odnáším hlavně tyto zásady:

- Pozorně čtu, zda zadání říká více, méně nebo nejvýše. Podle toho volím porovnávací operátor.
- Rozlišuji situace, kdy musí platit obě podmínky (`AND`), a kdy stačí alespoň jedna (`OR`).
- Při řazení uvádím konkrétní sloupec a kontroluji zápis `ASC` (vzestupně) nebo `DESC` (sestupně).
- Textové hodnoty zapisuji do jednoduchých uvozovek.
- Nestačí, že dotaz proběhne bez chyby. Kontroluji také, jestli výsledek odpovídá zadání.

## Práce v reálném databázovém programu

Kromě interaktivních cvičení jsem si nainstaloval DB Browser for SQLite na vlastní počítač, otevřel připravenou databázi a v záložce Execute SQL úspěšně spustil:

```sql
SELECT * FROM games;
```

Program zobrazil všech sedm her a oznámil dokončení bez chyb. Je to můj první ověřený krok od procvičování v chatu k práci ve skutečném databázovém programu.

## Jak si projekt vyzkoušet

1. Nainstalujte bezplatný [DB Browser for SQLite](https://sqlitebrowser.org/dl/).
2. [Stáhněte soubor GameZone.db](https://raw.githubusercontent.com/Nema4/gamezone-zaklady-sql/main/GameZone.db).
3. V programu klikněte na **Open Database** a otevřete stažený soubor.
4. V záložce **Browse Data** vyberte tabulku `games`.
5. V záložce **Execute SQL** vložte jeden dotaz ze souboru [sql-dotazy.sql](sql-dotazy.sql) a spusťte jej tlačítkem ▶.

Hotová databáze již obsahuje všechna data. Pokud chcete databázi vytvořit od začátku, založte novou prázdnou databázi, v Execute SQL spusťte celý soubor [databaze.sql](databaze.sql) a potvrďte **Write Changes**. Tento skript nespouštějte znovu v hotové databázi.

## Soubory v repozitáři

| Soubor | Obsah |
| --- | --- |
| [README.md](README.md) | Popis projektu, znalosti, příklady a návod |
| [GameZone.db](GameZone.db) | Hotová SQLite databáze |
| [databaze.sql](databaze.sql) | Zdrojový skript pro vytvoření a naplnění tabulky |
| [sql-dotazy.sql](sql-dotazy.sql) | Devět procvičených dotazů s českými komentáři |

### Technické ověření

Při kontrole 26. 11. 2026 bylo v SQLite 3.46.1 ověřeno:

- Integrita souboru GameZone.db: v pořádku.
- Shoda struktury a dat hotové databáze s databází nově vytvořenou ze skriptu.
- Všech devět dotazů úspěšně spuštěno v obou databázích, s očekávanými výsledky.

Tato technická kontrola ověřuje funkčnost projektu, nikoli samostatné zvládnutí všech znalostí.

## Jak se vzdělávám a co bude následovat

Učím se prakticky, postupně a s opakováním. ChatGPT využívám jako interaktivního lektora: zadává mi úlohy, pomáhá mi pochopit chyby a ověřuje výsledky. SQL dotazy vycházejí z mých dokončených cvičení, včetně řešení opravených po zpětné vazbě. Databáze, dokumentace a technické ověření byly připraveny s pomocí AI.

- [x] Procvičit výběr, filtrování a řazení dat.
- [x] Vyzkoušet kombinaci podmínek AND a OR.
- [x] Otevřít databázi a spustit první dotaz na vlastním počítači.
- [ ] Upevnit současné znalosti bez nápovědy.
- [ ] Samostatně vyřešit více navazujících požadavků v jedné případové studii.

Projekt průběžně doplňuji podle skutečného pokroku. Jde o studijní portfolio, nikoli komerční zakázku nebo certifikaci.

Mým cílem je získávat praktické zkušenosti s IT a datovou analytikou, kterým opravdu rozumím.

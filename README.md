# Försäljningsanalys av AdventureWorks2025

I [min notebook](notebooks/forsaljningsanalys.ipynb) undersöker jag tre frågor.

- Vilka produktkategorier har högst och lägst försäljning?
- Hur förändras försäljningen från månad till månad?
- Har regionen med högst försäljning också flest unika kunder?

SQL kopplar ihop tabellerna och summerar beloppen från orderraderna. Jag använder Python för att visa resultatet i tabeller och diagram. Till sist jämför jag alla tre totalsummor med summan av `LineTotal` i `Sales.SalesOrderDetail` och kontrollerar kundantalet i Southwest.

## Förberedelser

Jag använder Python 3.13, SQL Server 2025 i Docker och Microsoft ODBC Driver 18 for SQL Server. Databasen `AdventureWorks2025` behöver vara återställd och tillgänglig på servern. Drivrutinen installeras separat från Python-paketen.

## Kör analysen i VS Code

1. Öppna projektmappen i VS Code med tilläggen Python och Jupyter.
2. Öppna Git Bash i projektmappen. Kör följande kommandon i Windows. Om du redan har en virtuell miljö kan du hoppa över första raden.

   ```bash
   python -m venv .venv
   source .venv/Scripts/activate
   python -m pip install -r requirements.txt
   ```

3. Starta SQL Server. Öppna `notebooks/forsaljningsanalys.ipynb` och välj projektets `.venv` under **Select Kernel**.
4. Kontrollera server, port, inloggningssätt och användarnamn i första kodcellen. Min lokala server använder `localhost` och port `1433`. Använd bara `trust_local_certificate = True` för en egen lokal testserver med självsignerat certifikat.
5. Välj **Restart Kernel** och sedan **Run All**. Vid SQL-inloggning anger du lösenordet i den dolda inmatningsrutan. Spara aldrig lösenordet i koden.

Du kan även köra `python -m notebook` i den aktiverade miljön och öppna samma fil i webbläsaren.

## Kontrollera resultatet

Kontrollera att alla tre diagram visas, att de fyra totalsummorna stämmer överens och att antalet unika kunder i Southwest är samma som i regionanalysen.

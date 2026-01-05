/* RECAP ESERCITAZIONE: QUERY AVANZATE E JOIN MULTIPLE
   Studente: [Di Padova Leonardo]
   Dataset: AdventureWorks (ADW)
   
   DESCRIZIONE DEI 9 PUNTI SVOLTI:
   
   1.  [JOIN Semplice]: Collegamento DimProduct e DimProductSubcategory per visualizzare 
       il nome del prodotto e la sua sottocategoria.
   2.  [JOIN a Cascata]: Estensione della query precedente includendo DimProductCategory 
       per avere la gerarchia completa (Prodotto -> Sottocategoria -> Categoria).
   3.  [Verifica Vendite]: Elenco dei soli prodotti effettivamente venduti, 
       svolto con doppia metodologia: INNER JOIN e SUBQUERY (WHERE IN).
   4.  [Analisi Mancanze]: Identificazione dei prodotti finiti (FinishedGoodsFlag=1) 
       MAI venduti, utilizzando LEFT JOIN con filtro IS NULL e NOT IN.
   5.  [Arricchimento Transazioni]: Analisi della tabella FactResellerSales con 
       recupero del nome prodotto da DimProduct tramite INNER JOIN.
   6.  [Report Cross-Dimensionale]: Collegamento delle vendite alla categoria prodotto 
       attraverso la catena di relazioni tra tabelle dimensionali.
   7.  [Anagrafica Business]: Esplorazione della tabella DimReseller per isolare 
       i dati dei rivenditori.
   8.  [Geolocalizzazione]: Unione tra DimReseller e DimGeography per identificare 
       la posizione geografica (Città/Paese) di ogni partner commerciale.
   9.  [Grande Report Finale]: Query complessa con JOIN multiple (6 tabelle) che unisce 
       dati di vendita, dettagli prodotto, categorie, nomi dei reseller e aree geografiche.
*/

-- Da qui in poi seguono le query relative ai punti sopra elencati













select
p.EnglishProductName as prodotto
,s.EnglishProductsubcategoryName as sottocategoria
from dimproduct as p
left join dimproductsubcategory as s
on p.ProductSubcategoryKey = 
s.ProductSubcategoryKey;


select
p.EnglishProductName as prodotto
,s.EnglishProductsubcategoryName as sottocategoria
,c.EnglishProductCategoryName as categoria
from dimproduct as p
left join dimproductsubcategory as s 
on p.ProductSubcategoryKey = s.ProductSubcategoryKey
left join dimproductcategory as c on 
s.ProductCategoryKey = c.ProductCategoryKey;


select distinct
p.EnglishProductName
from dimproduct as p
inner join 
factresellersales as f
on 
p.ProductKey = f.ProductKey;


select
EnglishProductName
from dimproduct
where
ProductKey in (select distinct 
ProductKey from factresellersales);


select
p.ProductKey
,p.EnglishProductName
from dimproduct as p
left join factresellersales as f
on p.ProductKey = f.ProductKey
where p.FinishedGoodsFlag =1
and f.ProductKey is null;


select
f.SalesOrderNumber
,f.SalesOrderLineNumber
,f.OrderDate
,p.EnglishProductName as nome_prodotto
,f.orderquantity
,f.SalesAmount
from factresellersales as f
inner join dimproduct as p 
on f.ProductKey = p.ProductKey;


select
f.SalesOrderNumber
,p.EnglishProductName as prodotto
,c.EnglishProductCategoryName as categoria
from factinternetsales as f
inner join dimproduct as p 
on f.ProductKey = p.ProductKey
inner join dimproductsubcategory as s
on p.ProductSubcategoryKey =
s.ProductSubcategoryKey
inner join dimproductcategory as c
on s.ProductCategoryKey = 
c.ProductCategoryKey;


select
r.ResellerName
,g.city as citta
,EnglishCountryRegionName AS Paese
from dimreseller as r
LEFT JOIN dimgeography AS g 
ON r.GeographyKey = g.GeographyKey;



SELECT 
f.SalesOrderNumber
,f.SalesOrderLineNumber
,f.OrderDate
,f.UnitPrice
,f.OrderQuantity
,f.TotalProductCost
,p.EnglishProductName AS NomeProdotto
,c.EnglishProductCategoryName AS CategoriaProdotto
,r.ResellerName AS NomeReseller
,g.EnglishCountryRegionName AS AreaGeografica
FROM factresellersales AS f
INNER JOIN dimproduct AS p ON f.ProductKey = p.ProductKey
INNER JOIN dimproductsubcategory AS s ON p.ProductSubcategoryKey = s.ProductSubcategoryKey
INNER JOIN dimproductcategory AS c ON s.ProductCategoryKey = c.ProductCategoryKey
INNER JOIN dimreseller AS r ON f.ResellerKey = r.ResellerKey
INNER JOIN dimgeography AS g ON r.GeographyKey = g.GeographyKey;


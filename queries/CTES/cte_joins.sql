WITH aggFunc AS (
    SELECT categoryid,
        MAX(Price) as maxP,
        AVG(Price) as avgP,
        MIN(Price) as minP,
        SUM(Price) as sumP
    FROM products
    GROUP BY categoryid
),
catnames AS (
    SELECT categoryid,
        categoryname,
        description
    FROM categories
) -- JOIN the two CTE's 
SELECT c.categoryid,
    c.categoryname,
    c.description,
    a.maxP,
    a.avgP,
    a.minP
FROM aggFunc AS a
    INNER JOIN catnames AS c ON a.categoryid = c.categoryid;
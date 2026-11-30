WITH aggFunc AS (
SELECT categoryid,
MAX(price) AS maxP,
AVG(price) AS avgP
    FROM products
    GROUP BY categoryid
),
catnames AS (
SELECT categoryid,
    categoryname,
    description
    FROM categories
)
SELECT
    c.categoryname,
    c.description,
a.*
FROM aggFunc AS a
INNER JOIN catnames AS c ON a.categoryid = c.categoryid;
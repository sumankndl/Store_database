-- The ten questions from Quires.docx. Load Store.sql first.
-- "Changed" marks a query that differs from the one in the document.

USE store_database;

-- 1. All vendors sorted by vendor name.
SELECT *
FROM VENDOR
ORDER BY VEND_NAME;

-- 2. Products with a water base and a sealer category.
SELECT PRODUCT_ID, PRODUCT_DESCRIPTION, PROD_TYPE, PROD_BASE, PROD_CATEGORY, PROD_PRICE
FROM PRODUCT
WHERE PROD_BASE = 'water' AND PROD_CATEGORY = 'sealer';

-- 3. Employees not hired from January 1, 2015 to December 31, 2019.
-- Changed: no subquery needed.
SELECT EMP_FNAME, EMP_LNAME, EMP_EMAIL
FROM EMPLOYEE
WHERE EMP_HIREDATE NOT BETWEEN '2015-01-01' AND '2019-12-31'
ORDER BY EMP_LNAME, EMP_FNAME;

-- 4. Employees in department 123 with the title Assistant.
SELECT EMP_FNAME, EMP_LNAME, EMP_PHONE, EMP_TITLE, DEPT_NUM
FROM EMPLOYEE
WHERE DEPT_NUM = 123 AND EMP_TITLE = 'Assistant';

-- 5. Salary details for 99675, 53845 and 44035.
-- The question calls these employees, but in this data they are salary amounts.
SELECT EMP_NUM, EMP_LNAME, EMP_FNAME, EMP_SAL_FROM, EMP_SAL_END, EMP_SAL_AMOUNT
FROM EMPLOYEE
WHERE EMP_SAL_AMOUNT IN (99675, 53845, 44035)
ORDER BY EMP_NUM, EMP_SAL_FROM;

-- 6. Customers who bought a Forest brand from July 15 to July 20, 2015, each shown once.
-- Changed: EXISTS keeps a customer to one row however many such products they bought.
SELECT CUS_FNAME, CUS_LNAME, CUS_STREET_NO, CUS_STREET_NAME, CUS_CITY, CUS_STATE, CUS_ZIP
FROM CUSTOMER
WHERE EXISTS (
    SELECT 1
    FROM INVOICE
    JOIN INV_PRODUCT ON INV_PRODUCT.INV_NUM = INVOICE.INV_NUM
    JOIN PRODUCT ON PRODUCT.PRODUCT_ID = INV_PRODUCT.PRODUCT_ID
    JOIN BRAND ON BRAND.BRAND_ID = PRODUCT.BRAND_ID
    WHERE INVOICE.CUS_CODE = CUSTOMER.CUS_CODE
      AND BRAND_NAME = 'forest'
      AND INV_DATE BETWEEN '2015-07-15' AND '2015-07-20'
);

-- 7. Employees whose title does not end in "Assistant".
-- Changed: capital A, so it also works where comparisons are case-sensitive.
SELECT EMP_NUM, EMP_LNAME, EMP_EMAIL, EMP_TITLE, DEPT_NAME
FROM EMPLOYEE
JOIN DEPARTMENT ON DEPARTMENT.DEPT_NUM = EMPLOYEE.DEPT_NUM
WHERE EMP_TITLE NOT LIKE '%Assistant';

-- 8. Number of products for each brand name.
-- Changed: grouping by BRAND_TYPE as well split "forest" into five rows of 1.
SELECT BRAND_NAME, COUNT(PRODUCT_ID) AS NUMPRODUCTS
FROM BRAND
LEFT JOIN PRODUCT ON PRODUCT.BRAND_ID = BRAND.BRAND_ID
GROUP BY BRAND_NAME
ORDER BY BRAND_NAME;

-- 9. Number of water-base products in each category.
-- Changed: 'water' in lower case, as stored.
SELECT PROD_CATEGORY, COUNT(*) AS NUMPRODUCTS
FROM PRODUCT
WHERE PROD_BASE = 'water'
GROUP BY PROD_CATEGORY
ORDER BY PROD_CATEGORY;

-- 10. Total stock on hand for each brand id.
SELECT BRAND_ID, SUM(PROD_QTY_ONHAND) AS TOTAL_ON_HAND
FROM PRODUCT
GROUP BY BRAND_ID
ORDER BY BRAND_ID;

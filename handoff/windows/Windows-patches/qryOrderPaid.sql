SELECT inv.OrderID, Round(Sum(pay.Amount), 2) AS PaidSettled
FROM Invoice AS inv INNER JOIN Payment AS pay
    ON inv.InvoiceID = pay.InvoiceID
WHERE pay.SettledAt Is Not Null AND pay.PaymentStatus = 'Settled'
GROUP BY inv.OrderID;

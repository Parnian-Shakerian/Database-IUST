SELECT `ename`, `age`
  FROM `Emp` AS e INNER JOIN `Works` AS w ON e.eid = w.eid INNER JOIN `Dept` AS d ON w.did = d.did
    WHERE `ename` `age` IN 
        (
        SELECT
            `ename`, `age`
          FROM e INNER JOIN w ON e.id = w.eid INNER JOIN d ON w.did = d.did
          WHERE ( `DNAME` = 'Hardware' ) 
        )
        
        AND 
        (
        SELECT
            `ename`, `age`
          FROM e INNER JOIN w ON e.id = w.eid INNER JOIN d ON w.did = d.did
          WHERE ( `DNAME` = 'Software' )
        ) 


SELECT
    `Emp`.`ename`, `Dept`.`did`
  FROM `Emp` AS e INNER JOIN `Works` AS w ON e.eid = w.eid
  GROUP BY d.did
  HAVING SUM(w.`pct_time`)>=2000


SELECT
    `Emp`.`ename`
  FROM `Emp` AS e INNER JOIN `Works` AS w ON e.eid = w.eid INNER JOIN `Dept` AS d ON w.did = d.did
  GROUP BY e.ename
  HAVING SUM(d.budget) > e.salary


SELECT
    `Emp`.`ename`
  FROM `Emp` AS e INNER JOIN `Dept` AS d ON e.eid = d.managerid
  GROUP BY eid
  HAVING MIN(budget) > 1000000 AND EXISTS(budget < 5000000)


  

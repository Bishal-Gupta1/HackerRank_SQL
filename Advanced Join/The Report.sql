-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 307
-- Score: 1.0

SELECT  case when grades.grade < 8 THEN NULL
             ELSE students.name
          END ,
          grades.GRADE, students.MARKS FROM STUDENTS JOIN GRADES
on students.MARKS BETWEEN grades.MIN_MARK AND grades.MAX_MARK
ORDER BY grades.GRADE DESC, students.NAME, students.MARKS;

-- HackerRank accepted submission
-- Dialect: Oracle
-- Selected from export entry order: 308
-- Score: 1.0

set serveroutput on
BEGIN
FOR i IN REVERSE 1..20 LOOP
  FOR j IN 1..i LOOP
    DBMS_OUTPUT.PUT('* ');
  END LOOP;
  DBMS_OUTPUT.PUT_LINE(''); --DBMS_OUTPUT.NEW_LINE; 
END Loop;    
END;
/

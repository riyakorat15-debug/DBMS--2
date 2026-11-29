
CREATE OR REPLACE TRIGGER STAFF_UPDATE_TRIGGER
AFTER UPDATE ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF
    VALUES (
        :OLD.SID,
        :OLD.Sname,
        :OLD.Dno,
        :OLD.Dname,
        :OLD.Gender,
        :OLD.Age,
        :OLD.Basicpay
    );
END;
/

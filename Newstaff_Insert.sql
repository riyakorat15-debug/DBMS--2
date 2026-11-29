
CREATE OR REPLACE TRIGGER STAFF_INSERT_TRIGGER
AFTER INSERT ON STAFF
FOR EACH ROW
BEGIN
    INSERT INTO NEWSTAFF
    VALUES (
        :NEW.SID,
        :NEW.Sname,
        :NEW.Dno,
        :NEW.Dname,
        :NEW.Gender,
        :NEW.Age,
        :NEW.Basicpay
    );
END;
/


SET SERVEROUTPUT ON;

DECLARE
    V_DNO NUMBER := &DNO;

    CURSOR C_STAFF IS
        SELECT *
        FROM STAFF
        WHERE DNO = V_DNO;

    DEPT_NOT_AVAILABLE EXCEPTION;
    V_COUNT NUMBER := 0;

BEGIN
    FOR REC IN C_STAFF LOOP

        INSERT INTO STAFF_BACKUP
        VALUES REC;

        V_COUNT := V_COUNT + 1;

    END LOOP;

    IF V_COUNT = 0 THEN
        RAISE DEPT_NOT_AVAILABLE;
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            V_COUNT || ' Staff Records Inserted Successfully.'
        );
    END IF;

    COMMIT;

EXCEPTION
    WHEN DEPT_NOT_AVAILABLE THEN
        DBMS_OUTPUT.PUT_LINE(
            'Error: Department Number Not Available.'
        );
        ROLLBACK;
END;
/

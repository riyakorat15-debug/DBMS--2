
SET SERVEROUTPUT ON;

CREATE TABLE STUDENT_MARKS (
    Stud_ID NUMBER PRIMARY KEY,
    Stud_Name VARCHAR2(50),
    M1 NUMBER,
    M2 NUMBER,
    M3 NUMBER,
    M4 NUMBER,
    M5 NUMBER,
    Total NUMBER,
    Percentage NUMBER(5,2),
    Grade VARCHAR2(10)
);

INSERT INTO STUDENT_MARKS
VALUES (101, 'Riya', 80, 75, 85, 90, 70, NULL, NULL, NULL);

DECLARE
    v_id NUMBER := 101;
    v_total NUMBER;
    v_percentage NUMBER;
    v_grade VARCHAR2(10);
BEGIN
    SELECT (M1 + M2 + M3 + M4 + M5),
           (M1 + M2 + M3 + M4 + M5) / 5
    INTO v_total, v_percentage
    FROM STUDENT_MARKS
    WHERE Stud_ID = v_id;

    IF v_percentage >= 90 THEN
        v_grade := 'A+';
    ELSIF v_percentage >= 80 THEN
        v_grade := 'A';
    ELSIF v_percentage >= 70 THEN
        v_grade := 'B';
    ELSIF v_percentage >= 60 THEN
        v_grade := 'C';
    ELSE
        v_grade := 'D';
    END IF;

    UPDATE STUDENT_MARKS
    SET Total = v_total,
        Percentage = v_percentage,
        Grade = v_grade
    WHERE Stud_ID = v_id;

    DBMS_OUTPUT.PUT_LINE('Student ID: ' || v_id);
    DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_percentage);
    DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
END;
/

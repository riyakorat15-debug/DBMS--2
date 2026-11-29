
SET SERVEROUTPUT ON;

DECLARE
    v_sid STAFF.SID%TYPE := &SID;
    v_basic STAFF.Basicpay%TYPE;
    v_hra NUMBER;
    v_da NUMBER;
    v_medical NUMBER := 500;
    v_pf NUMBER;
    v_gross_pay NUMBER;
BEGIN
    SELECT Basicpay
    INTO v_basic
    FROM STAFF
    WHERE SID = v_sid;

    v_hra := v_basic * 15 / 100;
    v_da := v_basic * 50 / 100;
    v_pf := v_basic * 10 / 100;

    v_gross_pay := v_basic + v_da + v_hra
                   + v_medical - v_pf;

    DBMS_OUTPUT.PUT_LINE('Staff ID: ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || v_basic);
    DBMS_OUTPUT.PUT_LINE('HRA: ' || v_hra);
    DBMS_OUTPUT.PUT_LINE('DA: ' || v_da);
    DBMS_OUTPUT.PUT_LINE('Medical: ' || v_medical);
    DBMS_OUTPUT.PUT_LINE('PF: ' || v_pf);
    DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || v_gross_pay);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Staff ID Not Found');
END;
/

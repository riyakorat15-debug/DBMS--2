
SET SERVEROUTPUT ON;

DECLARE
    loan_amount NUMBER := &loan_amount;
    annual_rate NUMBER := &annual_rate;
    years NUMBER := &years;
    simple_interest NUMBER;
BEGIN
    simple_interest := (loan_amount * annual_rate * years) / 100;

    DBMS_OUTPUT.PUT_LINE('Loan Amount: ' || loan_amount);
    DBMS_OUTPUT.PUT_LINE('Annual Rate: ' || annual_rate);
    DBMS_OUTPUT.PUT_LINE('Number of Years: ' || years);
    DBMS_OUTPUT.PUT_LINE('Simple Interest: ' || simple_interest);
END;
/

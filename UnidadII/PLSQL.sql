-- SQL => Structured Query Language

-- Oracle PL/SQL => Procedural Language/Structured Query Language
-- Postgres PL/pgSQL => Procedural Language/PostgreSQL Structured Query Language
-- MySQL => My Structured Query Language
-- SQL Server T-SQL => Transact-SQL


-- Oracle procedimientos almacenados se crean utilizando PL/SQL, 
-- que es un lenguaje de programación procedural específico de Oracle. 
-- Un procedimiento almacenado es un bloque de código que se almacena en la
--  base de datos y se puede ejecutar para realizar una tarea específica.
 
--  Oracle permite crear procedimientos de los siguientes tipos:
--     Bloques anonimos: Son bloques de código que se ejecutan en el momento y no se almacenan en la base de datos.

        SET SERVEROUTPUT ON; --EJECUTAR ESTA LINEA PARA VER EL RESULTADO EN PANTALLA (SQLDEVELOPER)

        BEGIN
            DBMS_OUTPUT.PUT_LINE('Hola mundo');
        END;


        DECLARE
            v_nombre VARCHAR2(50) := 'Juan';
            v_apellido VARCHAR2(50);
        BEGIN
            v_apellido := 'Perez';
            DBMS_OUTPUT.PUT_LINE('Hola ' || v_nombre || ' ' || v_apellido);
        END;

        DECLARE 
            v_num1 NUMBER := 10;
            v_num2 NUMBER := 20;
            v_resultado NUMBER;
            V_PAIS VARCHAR2(2) := 'HN';
    
        BEGIN
            v_resultado := v_num1 + v_num2;
            DBMS_OUTPUT.PUT_LINE('El resultado de la suma es: ' || v_resultado);

            IF v_resultado > 25 THEN
                DBMS_OUTPUT.PUT_LINE('El resultado es mayor que 25');
            ELSIF v_resultado = 25 THEN
                DBMS_OUTPUT.PUT_LINE('El resultado es igual a 25');
            ELSE
                DBMS_OUTPUT.PUT_LINE('El resultado es menor que 25');
            END IF;

            DBMS_OUTPUT.PUT_LINE('------CICLO FOR:');
            FOR i IN 1..5 LOOP
                DBMS_OUTPUT.PUT_LINE('Iteración: ' || i);
            END LOOP;

            DBMS_OUTPUT.PUT_LINE('------CICLO WHILE:');
            WHILE v_num1 < 15 LOOP
                DBMS_OUTPUT.PUT_LINE('Valor de v_num1: ' || v_num1);
                v_num1 := v_num1 + 1;
            END LOOP;

            DBMS_OUTPUT.PUT_LINE('------CICLO DO WHILE:');
            LOOP
                DBMS_OUTPUT.PUT_LINE('Valor de v_num2: ' || v_num2);
                v_num2 := v_num2 - 1;
                EXIT WHEN v_num2 <= 15;
            END LOOP;

            --EJEMPLO CASE, HN HONDURAS, CR COSTA RICA, GT GUATEMALA, NI NICARAGUA, SV EL SALVADOR
            CASE V_PAIS
                WHEN 'HN' THEN
                    DBMS_OUTPUT.PUT_LINE('Honduras');
                WHEN 'CR' THEN
                    DBMS_OUTPUT.PUT_LINE('Costa Rica');
                WHEN 'GT' THEN
                    DBMS_OUTPUT.PUT_LINE('Guatemala');
                WHEN 'NI' THEN
                    DBMS_OUTPUT.PUT_LINE('Nicaragua');
                WHEN 'SV' THEN
                    DBMS_OUTPUT.PUT_LINE('El Salvador');
                ELSE
                    DBMS_OUTPUT.PUT_LINE('País desconocido');
            END CASE;

            CASE 
                WHEN v_resultado > 25 THEN
                    DBMS_OUTPUT.PUT_LINE('El resultado es mayor que 25');
                WHEN v_resultado = 25 THEN
                    DBMS_OUTPUT.PUT_LINE('El resultado es igual a 25');
                ELSE
                    DBMS_OUTPUT.PUT_LINE('El resultado es menor que 25');
            END CASE;
            
        END;

        
        SELECT FIRST_NAME, LAST_NAME, SALARY, 
                CASE WHEN SALARY > 5000 THEN 'Alto :)'
                     WHEN SALARY BETWEEN 3000 AND 5000 THEN 'Medio :|'
                     ELSE 'Bajo :('
                END AS NIVEL_SALARIAL            
        FROM EMPLOYEES;


        --EJEMPLO DE GOTO, NO RECOMENDADO SU USO PORQUE PUEDE GENERAR CODIGO INMANTENIBLE
        DECLARE
            v_contador NUMBER := 0;
        BEGIN
            <<INICIO>>
            
            v_contador := v_contador + 1;
            DBMS_OUTPUT.PUT_LINE('Contador: ' || v_contador);   
            IF v_contador < 5 THEN
                GOTO INICIO;
            END IF;
        END;



    DECLARE 
        V_NOMBRE EMPLOYEES.FIRST_NAME%TYPE;
        V_APELLIDO EMPLOYEES.LAST_NAME%TYPE;
        V_SALARY EMPLOYEES.SALARY%TYPE;
    BEGIN
        SELECT FIRST_NAME, LAST_NAME, SALARY
        INTO V_NOMBRE, V_APELLIDO, V_SALARY
        FROM EMPLOYEES 
        WHERE EMPLOYEE_ID = 100;

        DBMS_OUTPUT.PUT_LINE('Nombre: ' || V_NOMBRE || ' ' || V_APELLIDO || ' - Salario: ' || V_SALARY);
    END;


    DECLARE 
        TYPE T_EMPLOYEE IS RECORD ( --T_EMPLOYEE ES SIMILAR A UNA CLASE EN OTROS LENGUAJES DE PROGRAMACION ORIENTADA A OBJETOS  
            NOMBRE EMPLOYEES.FIRST_NAME%TYPE,
            APELLIDO EMPLOYEES.LAST_NAME%TYPE,
            SALARY EMPLOYEES.SALARY%TYPE
        );

        V_EMPLEADO T_EMPLOYEE;
    BEGIN
        SELECT FIRST_NAME, LAST_NAME, SALARY
        INTO V_EMPLEADO
        FROM EMPLOYEES 
        WHERE EMPLOYEE_ID = 100;

        V_EMPLEADO.NOMBRE := 'Juan';

        DBMS_OUTPUT.PUT_LINE('Nombre: ' || V_EMPLEADO.NOMBRE || ' ' || V_EMPLEADO.APELLIDO || ' - Salario: ' || V_EMPLEADO.SALARY);
    END;

    DECLARE 
        V_EMPLEADO EMPLOYEES%ROWTYPE; --V_EMPLEADO ES UNA VARIABLE DE TIPO REGISTRO QUE CONTIENE TODOS LOS CAMPOS DE LA TABLA EMPLOYEES
    BEGIN
        SELECT *
        INTO V_EMPLEADO
        FROM EMPLOYEES 
        WHERE EMPLOYEE_ID = 100;

        DBMS_OUTPUT.PUT_LINE('Nombre: ' || V_EMPLEADO.FIRST_NAME || ' ' || V_EMPLEADO.LAST_NAME || ' - Salario: ' || V_EMPLEADO.SALARY || ' - Departamento ID: ' || V_EMPLEADO.DEPARTMENT_ID);
    END;



Clase ==> Tipo de dato 

class Alumno {
    private String nombre;
    private String apellido;
    private int edad;
} 

Alumno alumno1 = new Alumno();
String nombre = "Juan";


        
-- Procedimientos almacenados

CREATE OR REPLACE PROCEDURE SP_MOSTRAR_EMPLEADO (P_EMPLOYEE_ID NUMBER) AS
    V_EMPLEADO EMPLOYEES%ROWTYPE; --V_EMPLEADO ES UNA VARIABLE DE TIPO REGISTRO QUE CONTIENE TODOS LOS CAMPOS DE LA TABLA EMPLOYEES
BEGIN
    SELECT *
    INTO V_EMPLEADO
    FROM EMPLOYEES 
    WHERE EMPLOYEE_ID = P_EMPLOYEE_ID;
    ---HOLA
    DBMS_OUTPUT.PUT_LINE('Nombre: ' || V_EMPLEADO.FIRST_NAME || ' ' || V_EMPLEADO.LAST_NAME || ' - Salario: ' || V_EMPLEADO.SALARY || ' - Departamento ID: ' || V_EMPLEADO.DEPARTMENT_ID);
END;


BEGIN
    SP_MOSTRAR_EMPLEADO(100);
END;


CREATE OR REPLACE PROCEDURE SP_ASIGNAR_JEFE (P_EMPLOYEE_ID NUMBER, P_MANAGER_ID NUMBER) AS
    V_CANTIDAD_EMPLEADOS NUMBER;
BEGIN
    SELECT COUNT(*) 
    INTO V_CANTIDAD_EMPLEADOS
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = P_MANAGER_ID;

    IF V_CANTIDAD_EMPLEADOS > 0 THEN
        UPDATE EMPLOYEES 
        SET MANAGER_ID = P_MANAGER_ID
        WHERE EMPLOYEE_ID = P_EMPLOYEE_ID;
    ELSE 
        DBMS_OUTPUT.PUT_LINE('El código del jefe no existe. No se pudo asignar el jefe al empleado.');
    END IF;

END;


CREATE OR REPLACE PROCEDURE SP_ASIGNAR_JEFE (P_EMPLOYEE_ID NUMBER, P_MANAGER_ID NUMBER) AS
    V_CODIGO_JEFE EMPLOYEES.EMPLOYEE_ID%TYPE;
BEGIN
    SELECT EMPLOYEE_ID 
    INTO V_CODIGO_JEFE 
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = P_MANAGER_ID;

    UPDATE EMPLOYEES 
    SET MANAGER_ID = P_MANAGER_ID
    WHERE EMPLOYEE_ID = P_EMPLOYEE_ID;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Exception: El código del jefe no existe. No se pudo asignar el jefe al empleado.');
END;

BEGIN
    SP_ASIGNAR_JEFE(101, 1000);
END;


SELECT *
FROM EMPLOYEES
WHERE EMPLOYEE_ID = 1000;

CREATE OR REPLACE PROCEDURE SP_GUARDAR_EMPLEADO (
    P_EMPLOYEE_ID OUT EMPLOYEES.EMPLOYEE_ID%TYPE,
    P_FIRST_NAME IN EMPLOYEES.FIRST_NAME%TYPE,
    P_LAST_NAME IN EMPLOYEES.LAST_NAME%TYPE,
    P_EMAIL IN EMPLOYEES.EMAIL%TYPE,
    P_PHONE_NUMBER IN EMPLOYEES.PHONE_NUMBER%TYPE,
    P_HIRE_DATE IN EMPLOYEES.HIRE_DATE%TYPE,
    P_JOB_ID IN EMPLOYEES.JOB_ID%TYPE,
    P_SALARY IN EMPLOYEES.SALARY%TYPE,
    P_COMMISSION_PCT IN EMPLOYEES.COMMISSION_PCT%TYPE,
    P_MANAGER_ID IN EMPLOYEES.MANAGER_ID%TYPE,
    P_DEPARTMENT_ID IN EMPLOYEES.DEPARTMENT_ID%TYPE,
    P_CODIGO_RESULTADO OUT NUMBER,
    P_MENSAJE_RESULTADO OUT VARCHAR2
)
AS 
    V_MIN_SALARY JOBS.MIN_SALARY%TYPE;
    V_MAX_SALARY JOBS.MAX_SALARY%TYPE;
    V_CANTIDAD_DEPARTAMENTOS NUMBER;
    V_CANTIDAD_JOBS NUMBER;
    V_CANTIDAD_EMPLEADOS NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_CANTIDAD_DEPARTAMENTOS
    FROM DEPARTMENTS 
    WHERE DEPARTMENT_ID = P_DEPARTMENT_ID;

    IF (V_CANTIDAD_DEPARTAMENTOS <=0) THEN
        P_CODIGO_RESULTADO := 1; --1 ES ERROR
        P_MENSAJE_RESULTADO := 'El departamento no existe. No se pudo guardar el empleado.';
        RETURN;
    END IF;

    SELECT COUNT(*)
    INTO V_CANTIDAD_JOBS
    FROM JOBS 
    WHERE JOB_ID = P_JOB_ID;

    IF (V_CANTIDAD_JOBS <=0) THEN
        P_CODIGO_RESULTADO := 2;
        P_MENSAJE_RESULTADO := 'El puesto no existe. No se pudo guardar el empleado.';
        RETURN;
    END IF;

    SELECT COUNT(*)
    INTO V_CANTIDAD_EMPLEADOS
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = P_MANAGER_ID;

    IF (V_CANTIDAD_EMPLEADOS <= 0) THEN
        P_CODIGO_RESULTADO := 3;
        P_MENSAJE_RESULTADO := 'El jefe no existe. No se pudo guardar el empleado.';
        RETURN;
    END IF;

    SELECT MIN_SALARY, MAX_SALARY
    INTO V_MIN_SALARY, V_MAX_SALARY
    FROM JOBS
    WHERE JOB_ID = P_JOB_ID;

    IF P_SALARY < V_MIN_SALARY OR P_SALARY > V_MAX_SALARY THEN
        P_CODIGO_RESULTADO := 1; --1 ES ERROR
        P_MENSAJE_RESULTADO := 'El salario debe estar entre ' || V_MIN_SALARY || ' y ' || V_MAX_SALARY || '.';
        RETURN;
    END IF;

    P_EMPLOYEE_ID := EMPLOYEES_SEQ.NEXTVAL;
    INSERT INTO EMPLOYEES
    (
        EMPLOYEE_ID,
        FIRST_NAME, 
        LAST_NAME,
        EMAIL,
        PHONE_NUMBER,
        HIRE_DATE,
        JOB_ID,
        SALARY,
        COMMISSION_PCT,
        MANAGER_ID,
        DEPARTMENT_ID
    )
    VALUES
    (
        P_EMPLOYEE_ID, --GENERAMOS EL ID DEL EMPLEADO DE FORMA AUTOMATICA UTILIZANDO UNA SECUENCIA
        P_FIRST_NAME,
        P_LAST_NAME,
        P_EMAIL,
        P_PHONE_NUMBER,
        P_HIRE_DATE,
        P_JOB_ID,
        P_SALARY,
        P_COMMISSION_PCT,
        P_MANAGER_ID,
        P_DEPARTMENT_ID
    );  
    P_CODIGO_RESULTADO := 0; --0 ES EXITOSO
    P_MENSAJE_RESULTADO := 'Empleado guardado exitosamente.';

    COMMIT;
EXCEPTION 
    WHEN OTHERS THEN 
        ROLLBACK;
        P_CODIGO_RESULTADO := 1;
        P_MENSAJE_RESULTADO := 'Error al guardar el empleado: ' || SQLERRM;
END;


DECLARE 
    V_EMPLOYEE_ID EMPLOYEES.EMPLOYEE_ID%TYPE;
    V_CODIGO_RESULTADO NUMBER;
    V_MENSAJE_RESULTADO VARCHAR2(200);
BEGIN
    SP_GUARDAR_EMPLEADO(
        P_EMPLOYEE_ID => 6,
        P_FIRST_NAME => 'RAUL',
        P_LAST_NAME => 'Gonzalez',
        P_EMAIL => 'RGONZALEZ',
        P_PHONE_NUMBER => '555-1234',
        P_HIRE_DATE => SYSDATE,
        P_JOB_ID => 'FI_MGR',
        P_SALARY => 9000,
        P_COMMISSION_PCT => NULL,
        P_MANAGER_ID => 100,
        P_DEPARTMENT_ID => 60,
        P_CODIGO_RESULTADO => V_CODIGO_RESULTADO,
        P_MENSAJE_RESULTADO => V_MENSAJE_RESULTADO
    );

    DBMS_OUTPUT.PUT_LINE('Código de resultado: ' || V_CODIGO_RESULTADO);
    DBMS_OUTPUT.PUT_LINE('Mensaje de resultado: ' || V_MENSAJE_RESULTADO);
    DBMS_OUTPUT.PUT_LINE('ID del nuevo empleado: ' || V_EMPLOYEE_ID);

END;

CREATE OR REPLACE PROCEDURE SP_CLONAR_EMPLEADO (
    P_EMPLOYEE_ID IN NUMBER
)
AS
    V_NUEVO_EMPLOYEE_ID EMPLOYEES.EMPLOYEE_ID%TYPE;
    V_EMPLEADO_NUEVO EMPLOYEES%ROWTYPE;
BEGIN
    SELECT * 
    INTO V_EMPLEADO_NUEVO
    FROM EMPLOYEES
    WHERE EMPLOYEE_ID = P_EMPLOYEE_ID;

    INSERT INTO EMPLOYEES
    (
        EMPLOYEE_ID,
        FIRST_NAME, 
        LAST_NAME,
        EMAIL,
        PHONE_NUMBER,
        HIRE_DATE,
        JOB_ID,
        SALARY,
        COMMISSION_PCT,
        MANAGER_ID,
        DEPARTMENT_ID
    ) VALUES (
        EMPLOYEES_SEQ.NEXTVAL,
        V_EMPLEADO_NUEVO.FIRST_NAME || '_CLON',
        V_EMPLEADO_NUEVO.LAST_NAME,
        V_EMPLEADO_NUEVO.EMAIL || '_CLON',
        V_EMPLEADO_NUEVO.PHONE_NUMBER,
        SYSDATE,
        V_EMPLEADO_NUEVO.JOB_ID,
        V_EMPLEADO_NUEVO.SALARY,
        V_EMPLEADO_NUEVO.COMMISSION_PCT,
        V_EMPLEADO_NUEVO.MANAGER_ID,
        V_EMPLEADO_NUEVO.DEPARTMENT_ID
    );


SELECT *
FROM JOBS;

SELECT *
FROM EMPLOYEES
WHERE EMPLOYEE_ID = 208;

-- Funciones Almacenadas
-- Paquetes
-- Triggers (Disparadores)


SELECT EMPLOYEES_SEQ
FROM DUAL;
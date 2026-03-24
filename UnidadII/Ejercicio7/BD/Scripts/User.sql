--Crear nuevo usuario(esquema) con el password "PASSWORD" 
CREATE USER C##FACEBOOK
  IDENTIFIED BY "oracle"
  DEFAULT TABLESPACE USERS
  TEMPORARY TABLESPACE TEMP;
--asignar cuota ilimitada al tablespace por defecto  
ALTER USER C##FACEBOOK QUOTA UNLIMITED ON USERS;

--Asignar privilegios basicos
GRANT create session TO C##FACEBOOK;
GRANT create table TO C##FACEBOOK;
GRANT create view TO C##FACEBOOK;
GRANT create any trigger TO C##FACEBOOK;
GRANT create any procedure TO C##FACEBOOK;
GRANT create sequence TO C##FACEBOOK;
GRANT create synonym TO C##FACEBOOK;
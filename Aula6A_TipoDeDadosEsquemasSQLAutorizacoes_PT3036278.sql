-- Aluno: Diego Francischette Blanco - PT3036278
-- Questão 01 - Criar as contas de usuário

CREATE USER User_A WITH PASSWORD = 'SenhaUsuario_A_123';
CREATE USER User_B WITH PASSWORD = 'SenhaUsuario_B_123';
CREATE USER User_C WITH PASSWORD = 'SenhaUsuario_C_123';
CREATE USER User_D WITH PASSWORD = 'SenhaUsuario_D_123';
CREATE USER User_E WITH PASSWORD = 'SenhaUsuario_E_123';


-- Questão 02 - Permissões do User_A no esquema University (dbo)

GRANT SELECT, INSERT, UPDATE, DELETE ON SCHEMA :: dbo TO User_A WITH GRANT OPTION;

DENY SELECT, INSERT, UPDATE, DELETE ON dbo.classroom TO User_A;


-- Questão 03 - Listar as permissões do User_A

SELECT 
    princ.name,
    princ.type_desc,
    perm.permission_name,
    perm.state_desc,
    perm.class_desc,
    OBJECT_NAME(perm.major_id) AS Nome_Objeto
FROM sys.database_principals princ
LEFT JOIN sys.database_permissions perm 
    ON perm.grantee_principal_id = princ.principal_id
WHERE princ.name = 'User_A'
ORDER BY princ.name;

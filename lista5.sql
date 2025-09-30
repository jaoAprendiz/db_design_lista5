-- CRIAÇÃO DAS TABELAS
DROP TABLE Dept cascade constraint;

DROP TABLE Emp cascade constraint;

CREATE TABLE Dept 
(DEPTNO number(2) CONSTRAINT Dept_DeptNo_PK Primary Key, 
DNAME varchar2(14),LOC varchar2(13));

CREATE TABLE Emp
(empno number(4) constraint Emp_empno_pk primary key,
ename varchar2(10),job varchar2(9), mgr number(4),
hiredate date, sal number(7,2), comm number(7,2),
deptno number(2) CONSTRAINT Emp_Dept_DeptNo_FK References Dept); 

insert into dept values(         10 , 'ACCOUNTING'     , 'NEW YORK'      );

insert into dept values(         20 , 'RESEARCH'       , 'DALLAS'        );

insert into dept values(         30 , 'SALES'          , 'CHICAGO'       );

insert into dept values(         40 , 'OPERATIONS'     , 'BOSTON'        );

insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7369,'SMITH','CLERK',7902,to_date('17/02/1980','dd/mm/yyyy'),800,NULL,20);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7499,'ALLEN','SALESMAN',7698,to_date('20/02/1981','dd/mm/yyyy'),1600,300,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7521,'WARD','SALESMAN',7698,to_date('22/02/1981','dd/mm/yyyy'),1250,500,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7566,'JONES','MANAGER',7839,to_date('02/04/1981','dd/mm/yyyy'),2975,NULL,20);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7654,'MARTIN','SALESMAN',7698,to_date('28/09/1981','dd/mm/yyyy'),1250,1400,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7698,'BLAKE','MANAGER',7839,to_date('01/05/1981','dd/mm/yyyy'),2850,NULL,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7782,'CLARK','MANAGER',7839,to_date('09/06/1981','dd/mm/yyyy'),2450,NULL,10);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7788,'SCOTT','ANALYST',7566,to_date('19/04/1987','dd/mm/yyyy'),3000,NULL,20);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7839,'KING','PRESIDENT','',to_date('17/11/1981','dd/mm/yyyy'),5000,NULL,10);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7844,'TURNER','SALESMAN',7698,to_date('08/09/1981','dd/mm/yyyy'),1500,0,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7876,'ADAMS','CLERK',7788,to_date('23/05/1987','dd/mm/yyyy'),1100,NULL,20);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7900,'JAMES','CLERK',7698,to_date('03/12/1981','dd/mm/yyyy'),950,NULL,30);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7902,'FORD','ANALYST',7566,to_date('03/12/1981','dd/mm/yyyy'),3000,NULL,20);

Insert into emp(EMPNO,ENAME,JOB,MGR,HIREDATE,SAL,COMM,DEPTNO)
Values(7934,'MILLER','CLERK',7782,to_date('23/01/1982','dd/mm/yyyy'),1300,NULL,10);

Commit;


-- EXERCÍCIOS

/* 1) Mostre todos os empregados que trabalham no departamento de Vendas e ganham abaixo de
R$ 1.600,00. Apresente apenas seu código, nome, cargo e salário, classificados por salário, do
maior para o menor. */
SELECT DISTINCT DNAME FROM DEPT;

SELECT EMPNO, ENAME, JOB, SAL
FROM EMP
WHERE DEPTNO = (SELECT DEPTNO FROM DEPT WHERE DNAME = 'SALES') AND SAL < 1600
ORDER BY SAL DESC;

-- 2. Altere o nome do campo LOC da tabela DEPT para LOCALIZACAO.
ALTER TABLE DEPT RENAME COLUMN LOC TO LOCALIZACAO;

/* 3. Consulte os cargos dos empregados apresentando a soma dos salários gastos por cargo. Altere
os cabeçalhos para “Cargos” e “Total de Salário” e classifique o resultado por cargo. */
SELECT JOB AS "CARGOS", SUM(SAL) AS "Total de Salário"
FROM EMP
GROUP BY JOB
ORDER BY JOB;

/* 4. Insira um novo empregado na tabela EMP dando valores a todos os campos. Para a coluna
referente ao código do departamento coloque o valor 15. Ocorreu algum erro? Explique. */
INSERT INTO EMP (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO)
VALUES (9001, 'SILVA', 'TRAINEE', 7782, DATE '2025-09-29', 1500, NULL, 15);

/* R: Porque uma Chave Estrangeira garante a integridade referencial, o que significa que qualquer valor inserido em EMP.DEPTNO deve existir como um valor de Chave Primária (DEPTNO) na tabela DEPT */

/* 5. Consulte todos os empregados da tabela EMP que não possuem valores para o campo que
representa a comissão. Traga apenas seu nome, nº do empregado e salário, classificados em
ordem decrescente de Nome. */
SELECT ENAME, EMPNO, SAL
FROM EMP
WHERE COMM IS NULL
ORDER BY ENAME DESC;

/* 6. Selecione o menor salário, o maior salário e a soma dos salários pagos por cargo dentro de cada
departamento. Classifique o resultado por departamento. */
SELECT DEPTNO, JOB, MIN(SAL) AS "MENOR SALÁRIO", MAX(SAL) AS "MAIOR SALÁRIO", SUM(SAL) AS "SOMA SALÁRIOS"
FROM EMP
GROUP BY DEPTNO, JOB
ORDER BY DEPTNO, JOB;

/* 7. Qual é o comando para se apagar uma constraint de uma tabela? Dê um exemplo, sem executar
o comando. */
ALTER TABLE EMP
DROP CONSTRAINT Emp_Dept_DeptNo_FK;

/* 8. Consulte todos os empregados contratados no ano de 87, mostrando seu nome, salário e
número do departamento, classificados pelo nome do empregado. Utilize 3 formas diferentes de
fazer a busca dos dados. */
-- Modo 1 - Utilizando a função TO_CHAR
SELECT ENAME, SAL, DEPTNO
FROM EMP
WHERE TO_CHAR(HIREDATE, 'YYYY') = '1987'
ORDER BY ENAME;
-- Modo 2 - Utilizando a função EXTRACT
SELECT ENAME, SAL, DEPTNO
FROM EMP
WHERE EXTRACT(YEAR FROM HIREDATE) = 1987
ORDER BY ENAME;
-- Modo 3 - Utilizando o operador BETWEEN
SELECT ENAME, SAL, DEPTNO
FROM EMP
WHERE HIREDATE BETWEEN TO_DATE('01/01/1987', 'DD/MM/YYYY')
                   AND TO_DATE('31/12/1987', 'DD/MM/YYYY')
ORDER BY ENAME;


/* 9. Consulte o nome dos empregados, seu cargo e salário, classificados em ordem decrescente por
cargo e nome do empregado, nesta ordem. */
SELECT ENAME, JOB, SAL
FROM EMP
ORDER BY JOB DESC, ENAME DESC;

/* 10. Faça uma consulta que mostre quantos funcionários existem alocados por departamento e a
média de salários gastos por departamento. */
SELECT
    DEPTNO AS "Departamento",
    COUNT(EMPNO) AS "Total de Funcionários",
    ROUND(AVG(SAL), 2) AS "Média Salarial"
FROM EMP
GROUP BY DEPTNO
ORDER BY DEPTNO;


-- simulando tabela com dados pessoais
create table a(
    id number(2),
    nome varchar(100),
    rg varchar(20));

insert into a values(1, 'José da Silva', '123456');
insert into a values(2, 'Maria da Silva', '789123456');

commit;
----------------------------------

-- tabela de controle (pra que a procedure n tenha q acessar a tabela A)
create table controle(
    tabela_nome varchar(30),
    campo_nome varchar(30),
    dado_tipo varchar(30));
    
insert into controle values ('A', 'nome', 'string');
insert into controle values ('A', 'rg', 'string');
insert into controle values ('Saldo_bancario', 'cliente_nome', 'string');

commit;

----------------------------------


--SPEC 
create or replace package p_anonimiza_dados is
    -- interfaces que o usuario pode acessar (variavel, procedure ou function. Trigger 
    -- está assosciada a tabela)
    procedure anonimiza(p_tabela_controle varchar, p_tabela_nome varchar, p_campo_nome varchar);
end p_anonimiza_dados;



create or replace package body p_anonimiza_dados is
    
    function f_anonimacao(p_tabela varchar, 
                 p_campo varchar) return number;
    
    
    procedure anonimiza(p_tabela_controle varchar, p_tabela_nome varchar, p_campo_nome varchar) 
    is
        v_comando_sql varchar(4000);
        v_resultado number(1);
        
    begin
        -- obtem o argumento do usuario pra montar a query
        --v_comando_sql := 'SELECT ' || p_tabela_nome || ',' || p_campo_nome || 'FROM ' || p_tabela_controle;
        
        
        -- e executa a query pra obter os nomes das tabelas e campos a serem anormalizados
        
        
        dbms_output.put_line(v_comando_sql);
        
        for registro in (select tabela_nome, campo_nome from controle) loop
        
            -- para cada par tabela-campo, chama uma funcao de anonização
            v_resultado := f_anonimacao(registro.tabela_nome, registro.campo_nome);
        end loop;
        
        commit;
        
    end;
    
    
    
    function f_anonimacao(p_tabela varchar, p_campo varchar) 
    return number
    is
        v_sql varchar(200);
    begin
        v_sql := 'update' ||p_tabela|| ' set '||p_campo|| ' = ' || dbms_random.string('X',20);
        return 1;
    end;
    
end p_anonimiza_dados;
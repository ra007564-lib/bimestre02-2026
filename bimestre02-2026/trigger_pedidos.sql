-- trigger de log da tabela pedidos
-- Willian de Freitas

drop trigger if exists tri_log_pedidos on pedidos;
drop trigger if exists trg_log_pedidos on pedidos;
drop function if exists gera_log_pedidos();
drop table if exists logs_pedidos;

-- tabela de log
create table logs_pedidos (
    id serial primary key,
    data_alteracao timestamp default now(),
    alteracao varchar(10),
    id_pedido int,
    cliente_old int,
    cliente_new int,
    data_pedido_old date,
    data_pedido_new date,
    entrega_old date,
    entrega_new date,
    status_old varchar(20),
    status_new varchar(20)
);

create or replace function gera_log_pedidos()
returns trigger as
$$
begin
    if TG_OP = 'INSERT' then
        insert into logs_pedidos (alteracao, id_pedido, cliente_new, data_pedido_new, entrega_new, status_new)
        values (TG_OP, new.id_pedido, new.id_cliente, new.data_pedido, new.data_entrega, new.status);
        raise notice 'pedido % inserido', new.id_pedido;
        return new;

    elsif TG_OP = 'UPDATE' then
        insert into logs_pedidos (alteracao, id_pedido, cliente_old, cliente_new, data_pedido_old, data_pedido_new,
                                  entrega_old, entrega_new, status_old, status_new)
        values (TG_OP, new.id_pedido, old.id_cliente, new.id_cliente, old.data_pedido, new.data_pedido,
                old.data_entrega, new.data_entrega, old.status, new.status);
        raise notice 'pedido % alterado', new.id_pedido;
        return new;

    else
        insert into logs_pedidos (alteracao, id_pedido, cliente_old, data_pedido_old, entrega_old, status_old)
        values (TG_OP, old.id_pedido, old.id_cliente, old.data_pedido, old.data_entrega, old.status);
        raise notice 'pedido % excluido', old.id_pedido;
        return old;
    end if;
end;
$$ language plpgsql;

create trigger tri_log_pedidos
after insert or update or delete on pedidos
for each row
execute function gera_log_pedidos();


-- testando
insert into pedidos (id_cliente) values (4);
select * from logs_pedidos;

-- pega o ultimo pedido criado
update pedidos set status = 'em producao'
where id_pedido = currval('pedidos_id_pedido_seq');
select * from logs_pedidos;

delete from pedidos where id_pedido = currval('pedidos_id_pedido_seq');
select * from logs_pedidos;

-- desativar a trigger
alter table pedidos disable trigger tri_log_pedidos;

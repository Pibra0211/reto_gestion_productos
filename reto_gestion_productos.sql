create database if not exists tienda;
use tienda;

create table productos(
id int auto_increment primary key,
nombre varchar(50),
precio decimal(12,2),
stock int
);


-- este procedimiento es para insertar un nuevo producto a la tabla productos con datos
-- de entrada como nombre, precio y stock.
delimiter $$
create procedure insert_productos (nombre_p varchar(50), precio_p decimal(12,2),
 in stock_p int)
 begin
 insert into productos (nombre, precio, stock)
 values (nombre_p, precio_p, stock_p);
 end $$
 delimiter ;
 call insert_productos("zapatos", 200000,4)
 call insert_productos("camisas", 150000,6)
 call insert_productos("pantalones", 70000,2)


-- este procedimeinto es para actualizar el precio de un producto,
-- se manejan 2 datos de entrada el id para identificar el producto a actualizar y el nuevo precio 
 delimiter $$
 create procedure actualizar_precio(in id_p int, in nuevo_precio decimal(12, 2))
 begin
update productos
 set precio = nuevo_precio
 where id = id_p;
 end $$
 delimiter ;
 call actualizar_precio (1,10000)
 
 
 -- este procedimiento muestra los procutos segun la cantidad de estock,
 -- es decir mostrara los productos menores al numero de stock ingresado
 delimiter $$
 create procedure mostrar_stock(in stock_p int)
 begin
 select *
from productos
 where stock < stock_p;
 end $$
 delimiter ;
 
 call mostrar_stock (6)
 
 
 
 
 
 
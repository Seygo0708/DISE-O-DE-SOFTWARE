/*==============================================================*/
/* DBMS name:      MySQL 5.0                                    */
/* Created on:     5/12/2025 02:54:05                           */
/*==============================================================*/


drop table if exists CATEGORIA;

drop table if exists CLIENTE;

drop table if exists DETALLE_VENTA;

drop table if exists INVENTARIO;

drop table if exists PRODUCTO;

drop table if exists USUARIO;

drop table if exists VENTA;

/*==============================================================*/
/* Table: CATEGORIA                                             */
/*==============================================================*/
create table CATEGORIA
(
   ID_CATEGORIA         int not null,
   ID_PRODUCTO          int not null,
   NOMBRE               char(100) not null,
   DESCRIPCION          char(255) not null,
   primary key (ID_CATEGORIA)
);

/*==============================================================*/
/* Table: CLIENTE                                               */
/*==============================================================*/
create table CLIENTE
(
   _ID_CLIENTE          int not null,
   ID_VENTA             int not null,
   _DNI__               char(8) not null,
   NOMBRES              char(100) not null,
   APELLIDOS            char(100) not null,
   TELEFONO             char(9) not null,
   EMAIL                char(100) not null,
   FECHAREGISTRO        date not null,
   primary key (_ID_CLIENTE)
);

/*==============================================================*/
/* Table: DETALLE_VENTA                                         */
/*==============================================================*/
create table DETALLE_VENTA
(
   ID_DETALLE           int not null,
   CANTIDAD             int not null,
   PRECIOUNITARIO       decimal(10) not null,
   SUBTOTAL             decimal(10) not null,
   primary key (ID_DETALLE)
);

/*==============================================================*/
/* Table: INVENTARIO                                            */
/*==============================================================*/
create table INVENTARIO
(
   ID_INVENTARIO        int not null,
   TIPO                 char(10) not null,
   CANTIDAD             int not null,
   FECHA_MOVIMIENTO     datetime not null,
   MOTIVO               char(100) not null,
   primary key (ID_INVENTARIO)
);

/*==============================================================*/
/* Table: PRODUCTO                                              */
/*==============================================================*/
create table PRODUCTO
(
   ID_PRODUCTO          int not null,
   ID_DETALLE           int not null,
   ID_INVENTARIO        int not null,
   CODIGO               char(10) not null,
   NOMBRE               char(100) not null,
   DESCRIPCION          char(255) not null,
   PRECIO               decimal(10) not null,
   STOCK                int not null,
   STOCKMINMI           int not null,
   ESTADO               char(1) not null,
   primary key (ID_PRODUCTO)
);

/*==============================================================*/
/* Table: USUARIO                                               */
/*==============================================================*/
create table USUARIO
(
   ID_USUARIO           int not null,
   ID_VENTA             int not null,
   ID_INVENTARIO        int not null,
   USARNAME             char(50) not null,
   PASSWORD             char(255) not null,
   NOMBRES              char(100) not null,
   APELLIDOS            char(100) not null,
   ROL                  char(10) not null,
   ESTADO               char(1) not null,
   FECHA_REGISTRO       datetime not null,
   primary key (ID_USUARIO)
);

/*==============================================================*/
/* Table: VENTA                                                 */
/*==============================================================*/
create table VENTA
(
   ID_VENTA             int not null,
   ID_DETALLE           int not null,
   NUMERO_COMPROBANTE   char(20) not null,
   FECHA_VENTA          datetime not null,
   SUBTOTAL             decimal(10) not null,
   IGV                  decimal(10) not null,
   TOTAL                decimal(10) not null,
   ESTADO               char(1) not null,
   METODO_PAGO          char(10) not null,
   primary key (ID_VENTA)
);

alter table CATEGORIA add constraint FK_CATEGORIA___PRODUCTO foreign key (ID_PRODUCTO)
      references PRODUCTO (ID_PRODUCTO) on delete restrict on update restrict;

alter table CLIENTE add constraint FK_CLIENTE___VENTA foreign key (ID_VENTA)
      references VENTA (ID_VENTA) on delete restrict on update restrict;

alter table PRODUCTO add constraint FK_PRODUCTO_INVENTARIO foreign key (ID_INVENTARIO)
      references INVENTARIO (ID_INVENTARIO) on delete restrict on update restrict;

alter table PRODUCTO add constraint FK_PRODUCTO___DETALLEVENTA foreign key (ID_DETALLE)
      references DETALLE_VENTA (ID_DETALLE) on delete restrict on update restrict;

alter table USUARIO add constraint FK_USUARIO___INVENTARIO foreign key (ID_INVENTARIO)
      references INVENTARIO (ID_INVENTARIO) on delete restrict on update restrict;

alter table USUARIO add constraint FK_USUARIO___VENTA foreign key (ID_VENTA)
      references VENTA (ID_VENTA) on delete restrict on update restrict;

alter table VENTA add constraint FK_VENTA_DETALLEVENTA foreign key (ID_DETALLE)
      references DETALLE_VENTA (ID_DETALLE) on delete restrict on update restrict;


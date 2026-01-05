/*==============================================================*/
/* DBMS name:      Microsoft SQL Server 2016                    */
/* Created on:     07/12/2025 6:24:48 CH                        */
/*==============================================================*/
Create database DoAnCSN
go
Use DoAnCSN

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('CO') and o.name = 'FK_CO_CO_PHONGBAN')
alter table CO
   drop constraint FK_CO_CO_PHONGBAN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('CO') and o.name = 'FK_CO_CO2_NHANVIEN')
alter table CO
   drop constraint FK_CO_CO2_NHANVIEN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DUOCDANHGIA') and o.name = 'FK_DUOCDANH_DUOCDANHG_NHANVIEN')
alter table DUOCDANHGIA
   drop constraint FK_DUOCDANH_DUOCDANHG_NHANVIEN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DUOCDANHGIA') and o.name = 'FK_DUOCDANH_DUOCDANHG_DOTDANHG')
alter table DUOCDANHGIA
   drop constraint FK_DUOCDANH_DUOCDANHG_DOTDANHG
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DUOCDANHGIA') and o.name = 'FK_DUOCDANH_DUOCDANHG_XEPHANG_')
alter table DUOCDANHGIA
   drop constraint FK_DUOCDANH_DUOCDANHG_XEPHANG_
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('DUOCDANHGIA') and o.name = 'FK_DUOCDANH_DUOCDANHG_TIEUCHID')
alter table DUOCDANHGIA
   drop constraint FK_DUOCDANH_DUOCDANHG_TIEUCHID
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('GIU') and o.name = 'FK_GIU_GIU_NHANVIEN')
alter table GIU
   drop constraint FK_GIU_GIU_NHANVIEN
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('GIU') and o.name = 'FK_GIU_GIU2_CHUCVU')
alter table GIU
   drop constraint FK_GIU_GIU2_CHUCVU
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('THUOCNHOMDANHGIA') and o.name = 'FK_THUOCNHO_THUOCNHOM_CHUCVU')
alter table THUOCNHOMDANHGIA
   drop constraint FK_THUOCNHO_THUOCNHOM_CHUCVU
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('THUOCNHOMDANHGIA') and o.name = 'FK_THUOCNHO_THUOCNHOM_TIEUCHID')
alter table THUOCNHOMDANHGIA
   drop constraint FK_THUOCNHO_THUOCNHOM_TIEUCHID
go

if exists (select 1
   from sys.sysreferences r join sys.sysobjects o on (o.id = r.constid and o.type = 'F')
   where r.fkeyid = object_id('TIEUCHIDANHGIA') and o.name = 'FK_TIEUCHID_THUOC_NHOMTIEU')
alter table TIEUCHIDANHGIA
   drop constraint FK_TIEUCHID_THUOC_NHOMTIEU
go

if exists (select 1
            from  sysobjects
           where  id = object_id('CHUCVU')
            and   type = 'U')
   drop table CHUCVU
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('CO')
            and   name  = 'CO2_FK'
            and   indid > 0
            and   indid < 255)
   drop index CO.CO2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('CO')
            and   name  = 'CO_FK'
            and   indid > 0
            and   indid < 255)
   drop index CO.CO_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('CO')
            and   type = 'U')
   drop table CO
go

if exists (select 1
            from  sysobjects
           where  id = object_id('DOTDANHGIA')
            and   type = 'U')
   drop table DOTDANHGIA
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DUOCDANHGIA')
            and   name  = 'DUOCDANHGIA4_FK'
            and   indid > 0
            and   indid < 255)
   drop index DUOCDANHGIA.DUOCDANHGIA4_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DUOCDANHGIA')
            and   name  = 'DUOCDANHGIA3_FK'
            and   indid > 0
            and   indid < 255)
   drop index DUOCDANHGIA.DUOCDANHGIA3_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DUOCDANHGIA')
            and   name  = 'DUOCDANHGIA2_FK'
            and   indid > 0
            and   indid < 255)
   drop index DUOCDANHGIA.DUOCDANHGIA2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('DUOCDANHGIA')
            and   name  = 'DUOCDANHGIA_FK'
            and   indid > 0
            and   indid < 255)
   drop index DUOCDANHGIA.DUOCDANHGIA_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('DUOCDANHGIA')
            and   type = 'U')
   drop table DUOCDANHGIA
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('GIU')
            and   name  = 'GIU2_FK'
            and   indid > 0
            and   indid < 255)
   drop index GIU.GIU2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('GIU')
            and   name  = 'GIU_FK'
            and   indid > 0
            and   indid < 255)
   drop index GIU.GIU_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('GIU')
            and   type = 'U')
   drop table GIU
go

if exists (select 1
            from  sysobjects
           where  id = object_id('NHANVIEN')
            and   type = 'U')
   drop table NHANVIEN
go

if exists (select 1
            from  sysobjects
           where  id = object_id('NHOMTIEUCHI')
            and   type = 'U')
   drop table NHOMTIEUCHI
go

if exists (select 1
            from  sysobjects
           where  id = object_id('PHONGBAN')
            and   type = 'U')
   drop table PHONGBAN
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('THUOCNHOMDANHGIA')
            and   name  = 'THUOCNHOMDANHGIA2_FK'
            and   indid > 0
            and   indid < 255)
   drop index THUOCNHOMDANHGIA.THUOCNHOMDANHGIA2_FK
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('THUOCNHOMDANHGIA')
            and   name  = 'THUOCNHOMDANHGIA_FK'
            and   indid > 0
            and   indid < 255)
   drop index THUOCNHOMDANHGIA.THUOCNHOMDANHGIA_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('THUOCNHOMDANHGIA')
            and   type = 'U')
   drop table THUOCNHOMDANHGIA
go

if exists (select 1
            from  sysindexes
           where  id    = object_id('TIEUCHIDANHGIA')
            and   name  = 'THUOC_FK'
            and   indid > 0
            and   indid < 255)
   drop index TIEUCHIDANHGIA.THUOC_FK
go

if exists (select 1
            from  sysobjects
           where  id = object_id('TIEUCHIDANHGIA')
            and   type = 'U')
   drop table TIEUCHIDANHGIA
go

if exists (select 1
            from  sysobjects
           where  id = object_id('XEPHANG_DANHGIA')
            and   type = 'U')
   drop table XEPHANG_DANHGIA
go

/*==============================================================*/
/* Table: CHUCVU                                                */
/*==============================================================*/
create table CHUCVU (
   MACV                 varchar(5)           not null,
   TENCV                Nvarchar(40)          null,
   constraint PK_CHUCVU primary key (MACV)
)
go

/*==============================================================*/
/* Table: CO                                                    */
/*==============================================================*/
create table CO (
   MAPB                 varchar(5)           not null,
   MANV                 Nvarchar(10)          not null,
   THOIGIANBATDAU       datetime             null,
   THOIGIANKETTHUC      datetime             null,
   constraint PK_CO primary key (MAPB, MANV)
)
go

/*==============================================================*/
/* Index: CO_FK                                                 */
/*==============================================================*/




create nonclustered index CO_FK on CO (MAPB ASC)
go

/*==============================================================*/
/* Index: CO2_FK                                                */
/*==============================================================*/




create nonclustered index CO2_FK on CO (MANV ASC)
go

/*==============================================================*/
/* Table: DOTDANHGIA                                            */
/*==============================================================*/
create table DOTDANHGIA (
   MADOT                varchar(5)           not null,
   TENDOT               Nvarchar(50)          null,
   constraint PK_DOTDANHGIA primary key (MADOT)
)
go

/*==============================================================*/
/* Table: DUOCDANHGIA                                           */
/*==============================================================*/
create table DUOCDANHGIA (
   MANV                 varchar(10)          not null,
   MADOT                varchar(5)           not null,
   MAXH                 varchar(5)           not null,
   MATC                 varchar(5)           not null,
   NHANXET              Nvarchar(100)         null,
   DIEMDUOCDG           int                  null,
   constraint PK_DUOCDANHGIA primary key (MANV, MADOT, MAXH, MATC)
)
go

/*==============================================================*/
/* Index: DUOCDANHGIA_FK                                        */
/*==============================================================*/




create nonclustered index DUOCDANHGIA_FK on DUOCDANHGIA (MANV ASC)
go

/*==============================================================*/
/* Index: DUOCDANHGIA2_FK                                       */
/*==============================================================*/




create nonclustered index DUOCDANHGIA2_FK on DUOCDANHGIA (MADOT ASC)
go

/*==============================================================*/
/* Index: DUOCDANHGIA3_FK                                       */
/*==============================================================*/




create nonclustered index DUOCDANHGIA3_FK on DUOCDANHGIA (MAXH ASC)
go

/*==============================================================*/
/* Index: DUOCDANHGIA4_FK                                       */
/*==============================================================*/




create nonclustered index DUOCDANHGIA4_FK on DUOCDANHGIA (MATC ASC)
go

/*==============================================================*/
/* Table: GIU                                                   */
/*==============================================================*/
create table GIU (
   MANV                 varchar(10)          not null,
   MACV                 varchar(5)           not null,
   THOIGIANBATDAU       datetime             null,
   THOIGIANKETTHUC      datetime             null,
   constraint PK_GIU primary key (MANV, MACV)
)
go

/*==============================================================*/
/* Index: GIU_FK                                                */
/*==============================================================*/




create nonclustered index GIU_FK on GIU (MANV ASC)
go

/*==============================================================*/
/* Index: GIU2_FK                                               */
/*==============================================================*/




create nonclustered index GIU2_FK on GIU (MACV ASC)
go

/*==============================================================*/
/* Table: NHANVIEN                                              */
/*==============================================================*/
create table NHANVIEN (
   MANV                 varchar(10)          not null,
   HOTEN                Nvarchar(55)          null,
   NGAYSINH             datetime             null,
   GIOITINH             Nvarchar(5)           null,
   SDT                  varchar(10)          null,
   EMAIL                varchar(50)          null,
   DIACHI               Nvarchar(75)          null,
   constraint PK_NHANVIEN primary key (MANV)
)
go

/*==============================================================*/
/* Table: NHOMTIEUCHI                                           */
/*==============================================================*/
create table NHOMTIEUCHI (
   MANHOM               varchar(5)           not null,
   TENNHOM              Nvarchar(50)          null,                      
   constraint PK_NHOMTIEUCHI primary key (MANHOM)
)
go

/*==============================================================*/
/* Table: PHONGBAN                                              */
/*==============================================================*/
create table PHONGBAN (
   MAPB                 varchar(5)           not null,
   TENPB                Nvarchar(30)          null,
   constraint PK_PHONGBAN primary key (MAPB)
)
go

/*==============================================================*/
/* Table: THUOCNHOMDANHGIA                                      */
/*==============================================================*/
create table THUOCNHOMDANHGIA (
   MACV                 varchar(5)           not null,
   MATC                 varchar(5)           not null,
   constraint PK_THUOCNHOMDANHGIA primary key (MACV, MATC)
)
go

/*==============================================================*/
/* Index: THUOCNHOMDANHGIA_FK                                   */
/*==============================================================*/




create nonclustered index THUOCNHOMDANHGIA_FK on THUOCNHOMDANHGIA (MACV ASC)
go

/*==============================================================*/
/* Index: THUOCNHOMDANHGIA2_FK                                  */
/*==============================================================*/




create nonclustered index THUOCNHOMDANHGIA2_FK on THUOCNHOMDANHGIA (MATC ASC)
go

/*==============================================================*/
/* Table: TIEUCHIDANHGIA                                        */
/*==============================================================*/
create table TIEUCHIDANHGIA (
   MATC                 varchar(5)           not null,
   MANHOM               varchar(5)           not null,
   TENTC                Nvarchar(50)          null,
   DIEMDANHGIA          int                  null,
   constraint PK_TIEUCHIDANHGIA primary key (MATC)
)
go

/*==============================================================*/
/* Index: THUOC_FK                                              */
/*==============================================================*/




create nonclustered index THUOC_FK on TIEUCHIDANHGIA (MANHOM ASC)
go

/*==============================================================*/
/* Table: XEPHANG_DANHGIA                                       */
/*==============================================================*/
create table XEPHANG_DANHGIA (
   MAXH                 varchar(5)           not null,
   TENXH                Nvarchar(30)          null,
   constraint PK_XEPHANG_DANHGIA primary key (MAXH)
)
go

alter table CO
   add constraint FK_CO_CO_PHONGBAN foreign key (MAPB)
      references PHONGBAN (MAPB)
go

alter table CO
   add constraint FK_CO_CO2_NHANVIEN foreign key (MANV)
      references NHANVIEN (MANV)
go

alter table DUOCDANHGIA
   add constraint FK_DUOCDANH_DUOCDANHG_NHANVIEN foreign key (MANV)
      references NHANVIEN (MANV)
go

alter table DUOCDANHGIA
   add constraint FK_DUOCDANH_DUOCDANHG_DOTDANHG foreign key (MADOT)
      references DOTDANHGIA (MADOT)
go

alter table DUOCDANHGIA
   add constraint FK_DUOCDANH_DUOCDANHG_XEPHANG_ foreign key (MAXH)
      references XEPHANG_DANHGIA (MAXH)
go

alter table DUOCDANHGIA
   add constraint FK_DUOCDANH_DUOCDANHG_TIEUCHID foreign key (MATC)
      references TIEUCHIDANHGIA (MATC)
go

alter table GIU
   add constraint FK_GIU_GIU_NHANVIEN foreign key (MANV)
      references NHANVIEN (MANV)
go

alter table GIU
   add constraint FK_GIU_GIU2_CHUCVU foreign key (MACV)
      references CHUCVU (MACV)
go

alter table THUOCNHOMDANHGIA
   add constraint FK_THUOCNHO_THUOCNHOM_CHUCVU foreign key (MACV)
      references CHUCVU (MACV)
go

alter table THUOCNHOMDANHGIA
   add constraint FK_THUOCNHO_THUOCNHOM_TIEUCHID foreign key (MATC)
      references TIEUCHIDANHGIA (MATC)
go

alter table TIEUCHIDANHGIA
   add constraint FK_TIEUCHID_THUOC_NHOMTIEU foreign key (MANHOM)
      references NHOMTIEUCHI (MANHOM)
go


--Nhân viên thuộc phòng ban nào
SELECT NV.MANV, NV.HOTEN, PB.TENPB
FROM NHANVIEN NV
JOIN CO C ON NV.MANV = C.MANV
JOIN PHONGBAN PB ON PB.MAPB = C.MAPB;

--Nhân viên được đánh giá theo từng đợt – liệt kê rõ từng tiêu chí
SELECT 
    NV.MANV,
    NV.HOTEN,
    DG.MADOT,
    TC.MATC,
    TC.TENTC,
    DG.DIEMDUOCDG,
    DG.NHANXET,
    SUM(DG.DIEMDUOCDG) OVER (PARTITION BY NV.MANV, DG.MADOT) AS TONGDIEM
FROM DUOCDANHGIA DG
JOIN NHANVIEN NV ON NV.MANV = DG.MANV
JOIN TIEUCHIDANHGIA TC ON TC.MATC = DG.MATC
WHERE NV.MANV = 'NV002' 
ORDER BY NV.MANV, DG.MADOT, TC.MATC;


--Nhân viên thuộc phòng ban và được đánh giá theo tiêu chí nào – tổng điểm, 
SELECT 
    NV.HOTEN,
    PB.TENPB,
    DG.MADOT,
    TC.TENTC,
    TC.DIEMDANHGIA,
    DG.DIEMDUOCDG,
    DG.NHANXET
 --   SUM(DG.DIEMDUOCDG) OVER (PARTITION BY NV.MANV, DG.MADOT) AS TONGDIEM
FROM DUOCDANHGIA DG
JOIN NHANVIEN NV ON NV.MANV = DG.MANV
JOIN CO C ON C.MANV = NV.MANV
JOIN PHONGBAN PB ON PB.MAPB = C.MAPB
JOIN TIEUCHIDANHGIA TC ON TC.MATC = DG.MATC
WHERE NV.MANV = 'NV006';

--Nhân viên thuộc phòng ban và có tổng điểm, 
SELECT DISTINCT
    NV.HOTEN,
    PB.TENPB,
 SUM(DG.DIEMDUOCDG) OVER (PARTITION BY NV.MANV, DG.MADOT) AS TONGDIEM
FROM DUOCDANHGIA DG
JOIN NHANVIEN NV ON NV.MANV = DG.MANV
JOIN CO C ON C.MANV = NV.MANV
JOIN PHONGBAN PB ON PB.MAPB = C.MAPB
JOIN TIEUCHIDANHGIA TC ON TC.MATC = DG.MATC
WHERE NV.MANV = 'NV006';


--Nhân viên có tổng điểm cao nhất mỗi đợt
SELECT *
FROM (
    SELECT 
        NV.MANV,
        NV.HOTEN,
        DG.MADOT,
        SUM(DG.DIEMDUOCDG) AS TONGDIEM,
        RANK() OVER (PARTITION BY DG.MADOT ORDER BY SUM(DG.DIEMDUOCDG) DESC) AS RK
    FROM DUOCDANHGIA DG
    JOIN NHANVIEN NV ON NV.MANV = DG.MANV
    GROUP BY NV.MANV, NV.HOTEN, DG.MADOT
) T
WHERE RK = 1;

 


ALTER TABLE NHOMTIEUCHI
ALTER COLUMN TENNHOM NVARCHAR(50);
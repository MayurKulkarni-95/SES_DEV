create or replace PACKAGE "KMPAMSFGENERICPRX" as
-- =========================================================================================================
-- PACKAGE:     AMSGENERICAS
-- Author: Zigor
-- Creation date: 05/09/2024  
-- DESCRIPTION: Generic Procedures and Functions generates by AMS.
-- =========================================================================================================
 function elemquinvalue (p_me_id varchar2,
                         p_characteristicname varchar2) return number; 

-- =========================================================================

function cod_defecto (p_me_id varchar2,
                      p_defect_number number) return varchar2;

-- =========================================================================

function cod_mod_defecto (p_me_id varchar2,
                          p_defect_number number) return varchar2;

-- =========================================================================    

function revisado_departamento (p_me_id varchar2,
                                p_characteristicname varchar2,
                                p_value varchar2) return varchar2;

-- =========================================================================   

function turno_desde (p_fecha_lamincacion date) return varchar2;

-- ========================================================================= 

function turno_hasta (p_fecha_lamincacion date) return varchar2;

-- ========================================================================= 

function ensayo_programado (p_me_id varchar2) return varchar2;


-- =========================================================================

END KMPAMSFGENERICPRX;
--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : io.ads
-- Descrição   : Declara as operações de leitura de sensores, atuação e
--               exibição de temperatura e pressão no painel.
--------------------------------------------------------------------------------

with DataTypes; use DataTypes;

package IO is
   procedure Read_Temp (TV : out TemperatureValue);
   procedure Read_Pressure (PV : out PressureValue);
   procedure Set_Heating (HP : in HeatingPosition);
   procedure Set_Valve (VP : in ValvePosition);
   procedure Show_Temp (TV : in TemperatureValue);
   procedure Show_Pressure (PV : in PressureValue);
end IO;
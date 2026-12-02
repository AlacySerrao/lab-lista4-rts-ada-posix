--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : controlalgorithms.adb
-- Descrição   : Calcula a potência de aquecimento e a abertura da válvula com
--               base nos valores medidos de temperatura e pressão.
--------------------------------------------------------------------------------

package body ControlAlgorithms is
   Target_Temp     : constant TemperatureValue := 150;
   Target_Pressure : constant PressureValue    := 250;

   procedure Calculate_Heating_Setpoint (TV : in TemperatureValue; HP : out HeatingPosition) is
   begin
      if TV < Target_Temp then
         HP := 80;
      elsif TV = Target_Temp then
         HP := 40;
      else
         HP := 10;
      end if;
   end Calculate_Heating_Setpoint;

   procedure Calculate_Valve_Setpoint (PV : in PressureValue; VP : out ValvePosition) is
   begin
      if PV > Target_Pressure then
         VP := 75;
      elsif PV = Target_Pressure then
         VP := 35;
      else
         VP := 15;
      end if;
   end Calculate_Valve_Setpoint;
end ControlAlgorithms;
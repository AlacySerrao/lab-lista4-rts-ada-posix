--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : io.adb
-- Descrição   : Implementa leituras simuladas de temperatura e pressão,
--               comandos de atuadores e impressão formatada no terminal.
--------------------------------------------------------------------------------

with Ada.Text_IO;

package body IO is
   Sim_T : TemperatureValue := 90;
   Sim_P : PressureValue    := 150;

   procedure Read_Temp (TV : out TemperatureValue) is
   begin
      if Sim_T < 220 then
         Sim_T := Sim_T + 15;
      else
         Sim_T := 85;
      end if;
      TV := Sim_T;
   end Read_Temp;

   procedure Read_Pressure (PV : out PressureValue) is
   begin
      if Sim_P < 380 then
         Sim_P := Sim_P + 25;
      else
         Sim_P := 120;
      end if;
      PV := Sim_P;
   end Read_Pressure;

   procedure Set_Heating (HP : in HeatingPosition) is
   begin
      Ada.Text_IO.Put_Line ("[Atuador Aquecimento] Potencia:" & HeatingPosition'Image (HP) & "%");
   end Set_Heating;

   procedure Set_Valve (VP : in ValvePosition) is
   begin
      Ada.Text_IO.Put_Line ("[Atuador Valvula]     Abertura:" & ValvePosition'Image (VP) & "%");
   end Set_Valve;

   procedure Show_Temp (TV : in TemperatureValue) is
   begin
      Ada.Text_IO.Put_Line ("[Display] Temperatura:" & TemperatureValue'Image (TV) & " C");
   end Show_Temp;

   procedure Show_Pressure (PV : in PressureValue) is
   begin
      Ada.Text_IO.Put_Line ("[Display] Pressao:    " & PressureValue'Image (PV) & " kPa");
   end Show_Pressure;
end IO;
--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : estilo_1_sequencial.adb
-- Descrição   : Executa temperatura (T), pressão (P) e atualização de display (S)
--               em sequência dentro de um laço único de controle.
--------------------------------------------------------------------------------

with Ada.Text_IO;
with DataTypes;         use DataTypes;
with IO;                use IO;
with ControlAlgorithms; use ControlAlgorithms;

procedure Estilo_1_Sequencial is
   TV : TemperatureValue;
   PV : PressureValue;
   HP : HeatingPosition;
   VP : ValvePosition;
begin
   Ada.Text_IO.Put_Line ("=== Estilo 1: Controle Sequencial (T -> P -> S) ===");
   for Ciclo in 1 .. 5 loop
      Ada.Text_IO.Put_Line ("--- Ciclo" & Integer'Image (Ciclo) & " ---");

      -- 1. Processo de Temperatura (T)
      Read_Temp (TV);
      Calculate_Heating_Setpoint (TV, HP);
      Set_Heating (HP);

      -- 2. Processo de Pressao (P)
      Read_Pressure (PV);
      Calculate_Valve_Setpoint (PV, VP);
      Set_Valve (VP);

      -- 3. Atualizacao do Display (S)
      Show_Temp (TV);
      Show_Pressure (PV);

      delay 0.5;
   end loop;
end Estilo_1_Sequencial;
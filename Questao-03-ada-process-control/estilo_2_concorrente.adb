--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : estilo_2_concorrente.adb
-- Descrição   : Executa controle de temperatura, controle de pressão e display
--               em tarefas concorrentes sincronizadas por objeto protegido.
--------------------------------------------------------------------------------

with Ada.Text_IO;
with DataTypes;         use DataTypes;
with IO;                use IO;
with ControlAlgorithms; use ControlAlgorithms;

procedure Estilo_2_Concorrente is
   protected Process_Data is
      procedure Set_Temp (T : in TemperatureValue);
      procedure Set_Pressure (P : in PressureValue);
      procedure Get_Readings (T : out TemperatureValue; P : out PressureValue);
   private
      Current_T : TemperatureValue := 90;
      Current_P : PressureValue    := 150;
   end Process_Data;

   protected body Process_Data is
      procedure Set_Temp (T : in TemperatureValue) is
      begin
         Current_T := T;
      end Set_Temp;

      procedure Set_Pressure (P : in PressureValue) is
      begin
         Current_P := P;
      end Set_Pressure;

      procedure Get_Readings (T : out TemperatureValue; P : out PressureValue) is
      begin
         T := Current_T;
         P := Current_P;
      end Get_Readings;
   end Process_Data;

   task Temp_Task;
   task Pressure_Task;
   task Display_Task;

   task body Temp_Task is
      TV : TemperatureValue;
      HP : HeatingPosition;
   begin
      for I in 1 .. 5 loop
         Read_Temp (TV);
         Process_Data.Set_Temp (TV);
         Calculate_Heating_Setpoint (TV, HP);
         Set_Heating (HP);
         delay 0.4;
      end loop;
   end Temp_Task;

   task body Pressure_Task is
      PV : PressureValue;
      VP : ValvePosition;
   begin
      for I in 1 .. 5 loop
         Read_Pressure (PV);
         Process_Data.Set_Pressure (PV);
         Calculate_Valve_Setpoint (PV, VP);
         Set_Valve (VP);
         delay 0.5;
      end loop;
   end Pressure_Task;

   task body Display_Task is
      TV : TemperatureValue;
      PV : PressureValue;
   begin
      for I in 1 .. 5 loop
         Process_Data.Get_Readings (T => TV, P => PV);
         Show_Temp (TV);
         Show_Pressure (PV);
         delay 0.6;
      end loop;
   end Display_Task;
begin
   Ada.Text_IO.Put_Line ("=== Estilo 2: Controle Concorrente com Protected Type ===");
end Estilo_2_Concorrente;
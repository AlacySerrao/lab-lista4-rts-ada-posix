--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : controlalgorithms.ads
-- Descrição   : Especifica os algoritmos de cálculo de setpoint para o
--               aquecimento e para a válvula de controle de pressão.
--------------------------------------------------------------------------------

with DataTypes; use DataTypes;

package ControlAlgorithms is
   procedure Calculate_Heating_Setpoint (TV : in TemperatureValue; HP : out HeatingPosition);
   procedure Calculate_Valve_Setpoint (PV : in PressureValue; VP : out ValvePosition);
end ControlAlgorithms;
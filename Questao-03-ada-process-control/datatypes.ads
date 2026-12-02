--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 06/11/2026
-- Arquivo     : datatypes.ads
-- Descrição   : Define os tipos de domínio para temperatura, pressão,
--               posição de aquecimento e abertura de válvula.
--------------------------------------------------------------------------------

package DataTypes is
   type TemperatureValue is range 0 .. 300;
   type PressureValue    is range 0 .. 500;
   type HeatingPosition  is range 0 .. 100;
   type ValvePosition    is range 0 .. 100;
end DataTypes;
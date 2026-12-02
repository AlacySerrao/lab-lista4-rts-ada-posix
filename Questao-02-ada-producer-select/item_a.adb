--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 03/11/2026
-- Arquivo     : item_a.adb
-- Descrição   : Define a especificação do tipo de tarefa Producer com as
--               entradas Order (com valores padrão) e Control.
--------------------------------------------------------------------------------

procedure Item_A is
   task type Producer is
      entry Order (Ch         : in Character;
                   Amount     : in Natural  := 10;
                   Delay_Time : in Duration := 0.0);
      entry Control (Stop : in Boolean);
   end Producer;

   task body Producer is
   begin
      null; -- Vamos substituir pelo loop + select no item (b)
   end Producer;
begin
   null;
end Item_A;
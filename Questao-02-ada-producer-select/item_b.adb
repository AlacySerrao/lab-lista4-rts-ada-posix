--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 03/11/2026
-- Arquivo     : item_b.adb
-- Descrição   : Implementa o corpo de Producer com accept Order, impressão
--               parametrizada com delay e seletor Control / terminate.
--------------------------------------------------------------------------------
with Ada.Text_IO;

procedure Item_B is

   task type Producer is
      entry Order (Ch         : in Character;
                   Amount     : in Natural  := 10;
                   Delay_Time : in Duration := 0.0);
      entry Control (Stop : in Boolean);
   end Producer;

   task body Producer is
      Char_To_Print : Character;
      Num_Repeats   : Natural;
      Step_Delay    : Duration;
      Done          : Boolean := False;
   begin
      loop
         accept Order (Ch         : in Character;
                       Amount     : in Natural  := 10;
                       Delay_Time : in Duration := 0.0) do
            Char_To_Print := Ch;
            Num_Repeats   := Amount;
            Step_Delay    := Delay_Time;
         end Order;

         for I in 1 .. Num_Repeats loop
            Ada.Text_IO.Put (Char_To_Print);
            if Step_Delay > 0.0 then
               delay Step_Delay;
            end if;
         end loop;
         Ada.Text_IO.New_Line;

         select
            accept Control (Stop : in Boolean) do
               Done := Stop;
            end Control;
         or
            terminate;
         end select;

         exit when Done;
      end loop;
   end Producer;

begin
   null;
end Item_B;
--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : item_c.adb
-- Descrição   : Implementa Process_Frame para despachar ordens (Order) e
--               sinais de controle (Control) a uma instância de Producer.
--------------------------------------------------------------------------------

with Ada.Text_IO;

procedure Item_C is
   task type Producer is
      entry Order (Ch         : in Character;
                   Amount     : in Natural  := 10;
                   Delay_Time : in Duration := 0.0);
      entry Control (Stop : in Boolean);
   end Producer;

   task body Producer is
      Local_Ch     : Character;
      Local_Amount : Natural;
      Local_Delay  : Duration;
      Should_Stop  : Boolean := False;
   begin
      loop
         accept Order (Ch         : in Character;
                       Amount     : in Natural  := 10;
                       Delay_Time : in Duration := 0.0) do
            Local_Ch     := Ch;
            Local_Amount := Amount;
            Local_Delay  := Delay_Time;
         end Order;

         for I in 1 .. Local_Amount loop
            Ada.Text_IO.Put (Local_Ch);
            if Local_Delay > 0.0 then
               delay Local_Delay;
            end if;
         end loop;
         Ada.Text_IO.New_Line;

         select
            accept Control (Stop : in Boolean) do
               Should_Stop := Stop;
            end Control;
            exit when Should_Stop;
         or
            terminate;
         end select;
      end loop;
   end Producer;

   procedure Process_Frame is
      P : Producer;
   begin
      P.Order (Ch => 'A', Amount => 6, Delay_Time => 0.1);
      P.Control (Stop => False);

      P.Order (Ch => 'B');
      P.Control (Stop => True);
   end Process_Frame;

begin
   Process_Frame;
end Item_C;
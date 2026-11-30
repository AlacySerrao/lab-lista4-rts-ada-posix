--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : item_c.adb
-- Descrição   : Adiciona ponto de sincronização via entry/accept start para
--               controlar o início da execução de Task_A e Task_B.
--------------------------------------------------------------------------------
with Ada.Text_IO;

procedure One_Task is

   task type Hello_Task (mensagem : Character; Amount : Natural) is
      entry start;
   end Hello_Task;

   task body Hello_Task is
   begin
      accept start;

      for I in 1 .. Amount loop
         Ada.Text_IO.Put ("Hello, I am Task ");
         Ada.Text_IO.Put (mensagem);
         Ada.Text_IO.New_Line;
         delay 0.2;
      end loop;
   end Hello_Task;

   Task_A : Hello_Task (mensagem => 'A', Amount => 5);
   Task_B : Hello_Task (mensagem => 'B', Amount => 7);

begin
   Task_A.start;
   Task_B.start;
end One_Task;
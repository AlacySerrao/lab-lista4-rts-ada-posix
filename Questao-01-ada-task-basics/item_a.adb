--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão
-- Data        : 01/11/2026
-- Arquivo     : item_a.adb
-- Descrição   : Define o tipo de tarefa Hello_Task com parametros
--               (mensagem e Amount) e instancia duas tarefas concorrentes.
--------------------------------------------------------------------------------
with Ada.Text_IO;

procedure One_Task is

   task type Hello_Task (mensagem : Character; Amount : Natural);

   task body Hello_Task is
   begin
      for I in 1 .. Amount loop
         Ada.Text_IO.Put ("Hello, I am Task ");
         Ada.Text_IO.Put (mensagem);
         Ada.Text_IO.New_Line;
      end loop;
   end Hello_Task;

   Task_A : Hello_Task (mensagem => 'A', Amount => 5);
   Task_B : Hello_Task (mensagem => 'B', Amount => 7);

begin
   null;
end One_Task;
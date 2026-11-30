--------------------------------------------------------------------------------
-- Instituição : PPGEE / UFAM
-- Disciplina  : Sistemas de Tempo Real
-- Autor       : Alacy Serrão (Alunos Especial - Doutorado)
-- Data        : 24/11/2026
-- Arquivo     : one_task.adb
-- Descrição   : Define o tipo de tarefa Hello_Task com discriminante Character
--               e instancia Task_A para imprimir uma mensagem na saída padrão.
--------------------------------------------------------------------------------

with Ada.Text_IO;

procedure One_Task is

   task type Hello_Task (mensagem : Character);

   task body Hello_Task is
   begin
      Ada.Text_IO.Put ("Hello, I am Task ");
      Ada.Text_IO.Put (mensagem);
      Ada.Text_IO.New_Line;
   end Hello_Task;

   Task_A : Hello_Task (mensagem => 'A');

begin
   null;
end One_Task;
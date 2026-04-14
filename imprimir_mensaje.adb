with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar; use Ada.Calendar;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ada.Strings.Unbounded; use Ada.Strings.Unbounded;

procedure Imprimir_Mensaje is
   -- Función para generar un nombre de archivo aleatorio basado en el tiempo
   function Generar_Nombre_Aleatorio return String is
      Ahora : Time := Clock;
      Anio  : Year_Number;
      Mes   : Month_Number;
      Dia   : Day_Number;
      Seg   : Second_Number;
      Milis : Integer;
      Nombre : String (1..20);
   begin
      Split (Ahora, Anio, Mes, Dia, Seg);
      Milis := Integer (Seg * 1000) mod 10000;
      
      -- Construir nombre: msg_YYYYMMDD_HHMMSS_mmmm.txt
      Nombre := "msg_" & 
                Integer'Image (Anio)(2..5) &
                (if Mes < 10 then "0" else "") & Integer'Image (Mes)(1..2) &
                (if Dia < 10 then "0" else "") & Integer'Image (Dia)(1..2) &
                "_" &
                (if Seg mod 60 < 10 then "0" else "") & Integer'Image (Seg mod 60)(1..2) &
                Integer'Image (Milis)(2..5) &
                ".txt";
      
      return Nombre;
   end Generar_Nombre_Aleatorio;

   Nombre_Archivo : String := Generar_Nombre_Aleatorio;
   Archivo : File_Type;
   Mensaje : constant String := "¡Hola! Este es un mensaje desde Ada.";
   
begin
   -- Imprimir mensaje en consola
   Put_Line (Mensaje);
   Put_Line ("Guardando en archivo: " & Nombre_Archivo);
   
   -- Crear y escribir en el archivo
   Create (Archivo, Out_File, Nombre_Archivo);
   Put_Line (Archivo, Mensaje);
   Put_Line (Archivo, "Fecha: " & Time'Image (Clock));
   Close (Archivo);
   
   Put_Line ("Archivo guardado exitosamente.");
end Imprimir_Mensaje;

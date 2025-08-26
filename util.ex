defmodule Util do
  def mostrar_mensaje(mensaje) do
    mensaje |> IO.puts()
  end

  def ingresar(mensaje, :texto) do
    mensaje
    |> IO.gets()
    |> String.trim()
  end

  def ingresar(mensaje, :real) do
    try do
      mensaje
      |> ingresar(:texto)
      |> String.to_float()
    rescue
      ArgumentError ->
        "Error, se espera un numero real\n"
        |> mostrar_error()

        mensaje
        |> ingresar(:real)
    end
  end

  def ingresarJOption(mensaje, :texto) do
    # Llama al programa Java para ingresar texto y capturar la entrada
    case System.cmd("java", ["-cp", ".", "Mensaje", "input", mensaje]) do
      {output, 0} ->
        IO.puts("Texto ingresado correctamente.")
        IO.puts("Entrada: #{output}")
        # Retorna la entrada sin espacios extra
        String.trim(output)

      {error, code} ->
        IO.puts("Error al ingresar el texto. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end

  # //llama al programa Java para ingresar texto y capturar la entrada
  x

  def ingresarJOptionContarLetras(mensaje, :texto) do
    case System.cmd("java", ["-cp", ".", "MensajeContarLetras", "input", mensaje]) do
      {output, 0} ->
        IO.puts("Texto ingresado correctamente.")
        IO.puts("Entrada: #{output}")
        # Retorna la entrada sin espacios extra
        String.trim(output)

      {error, code} ->
        IO.puts("Error al ingresar el texto. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end
end

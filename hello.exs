defmodule hello_employee do
  def main do
    "bienvenido a la empresa Once LTDA"
    |> mostrar_mensaje()
  end

  @spec mensaje :: String
  defp mostrar_mensaje(mensaje) do
    mensaje |> IO.puts()
  end
end

hello_employee.main()

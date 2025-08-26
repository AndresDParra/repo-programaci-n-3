defmodule EntradaDatos do
  alias ElixirLS.LanguageServer.Plugins.Util

  def main do
    "ingrese el nombre del empleado: "
    |> ingresar_texto()
    |> generar_Mensaje()
    |> util.mostrar_mensaje()
  end

  @spec mensaje :: String
  def ingresar_texto(mensaje) do
    mensaje
    |> IO.gets()
    |> String.trim()
  end

  @spec nombre :: String
  def generar_Mensaje(nombre) do
    "Bienvenido #{nombre} a la empresa Once Ltda"
  end
end

EntradaDatos.main()

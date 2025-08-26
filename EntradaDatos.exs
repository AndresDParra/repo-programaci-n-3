defmodule EntradaDatos do
  def main do
    "ingrese el nombre del empleado: "
    |> ingresar_texto()
    |> generar_Mensaje()
    |> Util.mostrar_mensaje()
  end

  def ingresar_texto(mensaje) do
    mensaje
    |> IO.gets()
    |> String.trim()
  end

  def generar_Mensaje(nombre) do
    "Bienvenido #{nombre} a la empresa Once Ltda"
  end
end

EntradaDatos.main()

defmodule EntradaDatos3 do
  def main do
    "ingrese el nombre del empleado: "
    |> Util.ingresarJOption(:texto)
    |> generar_Mensaje()
    |> Util.mostrar_mensaje()
  end

  def generar_Mensaje(nombre) do
    "Bienvenido #{nombre} a la empresa Once Ltda"
  end
end

EntradaDatos3.main()

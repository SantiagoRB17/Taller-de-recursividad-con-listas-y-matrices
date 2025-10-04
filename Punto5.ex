defmodule ResolverSumaObjetivoCombinaciones do
  def main do
    lista = [3, 4, 5, 3, 5, 8, 5, 9]
    objetivo = 7

    combinaciones(lista, objetivo)
    |> IO.inspect()
  end

  def combinaciones([], 0), do: [[]]
  def combinaciones([], _), do: []
  def combinaciones(_, objetivo) when objetivo < 0, do: []

  def combinaciones([h | t], objetivo) do
    incluidas =
      combinaciones(t, objetivo - h)
      |> Enum.map(fn comb -> [h | comb] end)

    excluidas = combinaciones(t, objetivo)

    incluidas ++ excluidas
  end
end

ResolverSumaObjetivoCombinaciones.main()

defmodule TransposicionMatriz do
  def main do
    matriz = [
      [1,2,3],
      [4,5,6],
      [7,8,9]
    ]
    IO.inspect(transporteElementosDeUnaMatriz(matriz),pretty: true, width: 30)

  end

  def transporteElementosDeUnaMatriz([]), do: []
  def transporteElementosDeUnaMatriz([[] | _]), do: []
  def transporteElementosDeUnaMatriz(matriz) do
    primera_columna = Enum.map(matriz, fn [h | _] -> h end)
    resto_columnas  = Enum.map(matriz, fn [_ | t] -> t end)

    [primera_columna | transporteElementosDeUnaMatriz(resto_columnas)]
  end
end
TransposicionMatriz.main()

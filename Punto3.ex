defmodule SumarElementosMatriz do
  def main do
    matriz = [
      [1,2,3],
      [4,5,6],
      [7,8,9]
    ]

    IO.puts(sumarTodosLosElementosDeUnaMatriz(matriz))
  end
  defp sumarTodosLosElementosDeUnaMatriz([]), do: 0
  defp sumarTodosLosElementosDeUnaMatriz([fila | resto_filas]) do
    sumarFila(fila) + sumarTodosLosElementosDeUnaMatriz(resto_filas)
  end

  defp sumarFila(filas) do
    Enum.reduce(filas, 0, fn(x,acc) -> x + acc end)
  end

end

SumarElementosMatriz.main()

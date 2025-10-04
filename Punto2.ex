defmodule InvertirLista do
  def main do
    lista=[1,2,3,4,5,6,7,8,9,0]
    invertirLista(lista)
    |>IO.inspect()
  end

  def invertirLista([]), do: []
  def invertirLista([head | tail]) do

    invertirLista(tail) ++ [head]

  end

end
InvertirLista.main()

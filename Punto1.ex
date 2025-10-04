defmodule ContarElementosPares do
  def main do
    lista=[1,4,6,7,3,9,8,0]
    contarElementosPares(lista,0)
    |>IO.puts()


  end

  def contarElementosPares([],contador), do: contador
  def contarElementosPares([head | tail],contador) do
    cond do
      rem(head,2) == 0 -> contarElementosPares(tail,contador+1)
      true -> contarElementosPares(tail,contador)
    end

  end


end
ContarElementosPares.main()

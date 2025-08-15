data Jogada = Pedra | Papel | Tesoura 
  deriving (Show, Eq)
data Resultado = VitoriaJogador1 | VitoriaJogador2 | Empate 
  deriving (Show) 
vencedor :: Jogada -> Jogada -> Resultado 
vencedor Pedra Tesoura = VitoriaJogador1 
vencedor Tesoura Papel = VitoriaJogador1 
vencedor Papel Pedra = VitoriaJogador1 
vencedor j1 j2 | j1 == j2 = Empate | otherwise = VitoriaJogador2
main :: IO () 
main = do
  print (vencedor Pedra Tesoura)
  print (vencedor Papel Pedra) 
  print (vencedor Tesoura Tesoura)
  print (vencedor Pedra Papel)
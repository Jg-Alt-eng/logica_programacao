programa {

    real total = 0

    funcao real calcularSubtotal(real preco,inteiro quantidade){ 
      retorne preco* quantidade
    }
    
  funcao inicio(){
    inteiro opcao = 0, quantidade 
    cadeia nomeProduto
    real precoUnitario

    faca {
      escreva("/compras/\n")
      escreva("1 = Fazer pedido\n")
      escreva("2 = Calcular total\n")
      escreva("3 = Sair\n\n")  
      escreva("Escolha uma opcão:")
      leia(opcao)

      se (opcao < 1 ou opcao> 3) {
        escreva("opcão inválida!\n")
      } senao se (opcao != 3){

        se(opcao == 1){
          escreva("nome do produto:")
          leia(nomeProduto)

          escreva("preco unitário:")
          leia(precoUnitario)

          escreva("quantidade:")
          leia(quantidade)

          total = total + calcularSubtotal(precoUnitario,quantidade)
          //total+= calcularSubtotal(precoUnitário,quantidade)

        } senao se (opcao ==2){
          se(total == 0){
            escreva("nenhum pedido realizado\n")
          }senao{
            escreva("total:")
           //
            inteiro reais = total
            real centavos = total- reais

            escreva("R$",reais,",",centavos,"\n")
          }
        }
      }
    }enquanto(opcao!=3)
  }
}

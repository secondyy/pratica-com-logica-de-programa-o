programa {
  funcao inicio() {
    // === Declaração de Variáveis ===
    cadeia nome[100]
    inteiro idade[100]
    real notas[100]
    inteiro qtd, opcao, contador
    logico aprovado, destaque, alerta

    qtd <- 0

    // === Início do Programa ===
    repita
      escreval("==============")
      escreval("SISTEMA DE ALUNOS - MENU")
      escreval("==============")
      escreval("1 - Cadastrar Aluno")
      escreval("2 - Listar alunos com status de aprovação")
      escreval("3 - Mostrar Alunos Em Destaque (idade >= 18 e Nota >= 8)")
      escreval("4 - Exibir Alertas (idade < 18 ou nota < 6)")
      escreval("5 - Mostrar Alunos Não Aprovados")
      escreval("0 - Sair")
      escreva("Opção Desejada: ")
      leia(opcao)

      escolha (opcao)
         // ===== Caso 1 - Cadastro =====
         caso 1:
            qtd <- qtd + 1
            escreva("Nome do aluno: ")
            leia(nome[qtd])
            escreva("Idade: ")
            leia(idade[qtd])
            escreva("Nota: ")
            leia(notas[qtd])
            escreval("Aluno cadastrado com sucesso!")
         pare

         // ===== Caso 2 - Aprovados =====
         caso 2:
            escreval("=== Alunos Aprovados ===")
            se (qtd > 0) entao
               para contador de 1 ate qtd faca
                  se (notas[contador] >= 6) entao
                     escreval(nome[contador], " - Nota: ", notas[contador], " - Aprovado")
                  fimse
               fimpara
            senao
               escreval("Nenhum aluno cadastrado ainda.")
            fimse
         pare

         // ===== Caso 3 - Alunos em Destaque =====
         caso 3:
            escreval("=== Alunos em Destaque (idade >= 18 e nota >= 8) ===")
            se (qtd > 0) entao
               para contador de 1 ate qtd faca
                  se (idade[contador] >= 18) e (notas[contador] >= 8) entao
                     escreval(nome[contador], " - Idade: ", idade[contador], " - Nota: ", notas[contador])
         
  }
}

struct Livro {
  var nome: String
  var autor: String
  var anopublicacao: Int
  var disponibilidade: Bool
}

var listaLivros: [Livro] = []

func adicionarLivro(nome: String, autor: String, anopublicacao: Int, disponibilidade: Bool){
  let newLivro = Livro(nome: nome, autor: autor, anopublicacao: anopublicacao, disponibilidade: disponibilidade)
  listaLivros.append(newLivro)
}


func listrarLivros(){
  for livro in listaLivros{
    print("Nome: \(livro.nome), Autor: \(livro.autor), Ano de Publicação: \(livro.anopublicacao), Disponibilidade: \(livro.disponibilidade)")
  }
}


func alterarDisponibilidade(){
  print("Digite o nome do livro para consulta:", terminator: " ")

  //readLine é para pegar o input do usuário
  let livroMudar = readLine() ?? ""

  for (i, livro) in listaLivros.enumerated() {
    if livro.nome == livroMudar{

      // toggle inverte booleanos
      listaLivros[i].disponibilidade.toggle()

      switch listaLivros[i].disponibilidade{
        case true:
          print("O livro \(livroMudar) está disponível")
        case false:
          print("O livro \(livroMudar) não está disponível")
      }
      return
    }
  }
  print("Livro não encontrado")
}


func buscarLivro(){
  print("Digite o nome do livro para consulta:", terminator: " ")

  let titulo = readLine() ?? ""
  let livroEncontrado = listaLivros.first(where: { $0.nome == titulo})
  if let livro = livroEncontrado{
    print("livro encontrado: \(livro.nome)")
  }

  else{
    print("livro não encontrado :(")
  }

  }

func menu(){
  while true{
    print("\nMENU")
    print("1 - Adicionar livro")
    print("2 - Listar livros")
    print("3 - Buscar livro")
    print("4 - Alterar disponibilidade")
    print("5 - Sair")
    print("Escolha uma opção:", terminator: " ")


    let opcao = readLine() ?? ""

    switch opcao{
      case "1":
        print("Nome do livro:", terminator: " ")
        let nome = readLine() ?? ""

        print("Autor:", terminator: " ")
        let autor = readLine() ?? ""

        print("Ano de publicação:", terminator: " ")
        let ano = Int(readLine() ?? "") ?? 0

        adicionarLivro(nome: nome, autor: autor, anopublicacao: ano, disponibilidade: true)
        print("livro adicionado com sucesso")
       

      case "2":
        listrarLivros()

      case "3":
        buscarLivro()

      case "4":
        alterarDisponibilidade()

      case "5":
        print("Saindo...")

      default:
        print("Opção inválida")
    }
  }
}

menu()




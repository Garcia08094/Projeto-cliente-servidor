# PI_Ara0363_Turma_NomeAluno.pdf

## 1. Integrantes

- Nome completo:
- Matricula:

## 2. Projeto Escolhido

Projeto 1 - Sistema de Senhas Cliente/Servidor.

## 3. Descricao do Projeto

O projeto desenvolvido e um sistema cliente/servidor para solicitacao de senhas de atendimento. O servidor fica aguardando conexoes TCP e mantem o controle da numeracao das senhas. Cada cliente conectado pode solicitar uma nova senha, consultar a ultima senha emitida ou encerrar a conexao.

As senhas sao geradas de forma sequencial no formato A001, A002, A003 e assim por diante. Como o servidor centraliza esse controle, varios clientes podem solicitar senhas ao mesmo tempo sem repetir numeracao.

## 4. Tecnologias Utilizadas

- Linguagem C.
- GCC/MinGW.
- Sockets TCP/IP.
- Winsock2 no Windows.
- POSIX Sockets no Linux/macOS.
- Threads para atendimento de multiplos clientes.
- Mutex para proteger o contador de senhas.

## 5. Como Executar o Projeto

### Compilacao no Linux/macOS

```bash
make
```

### Compilacao no Windows

```bat
gcc src\server.c -o servidor.exe -lws2_32
gcc src\client.c -o cliente.exe -lws2_32
```

### Execucao do servidor

```bash
./build/servidor 8080
```

No Windows:

```bat
servidor.exe 8080
```

### Execucao dos clientes

```bash
./build/cliente 127.0.0.1 8080
```

No Windows:

```bat
cliente.exe 127.0.0.1 8080
```

## 6. Capturas de Tela

Inserir aqui:

- Print do servidor iniciado.
- Print do primeiro cliente solicitando senha.
- Print do segundo cliente solicitando senha.
- Print mostrando a sequencia das senhas geradas.

## 7. Participacao dos Integrantes

- Integrante 1:
- Integrante 2:
- Integrante 3:

## 8. Link do Codigo-Fonte

Inserir link do GitHub, GitLab, Google Drive ou OneDrive.

## Conclusao

O sistema atende aos requisitos do projeto ao utilizar comunicacao TCP cliente/servidor, permitir multiplos clientes conectados, gerar senhas sequenciais, tratar desconexoes e manter o codigo organizado em arquivos separados.

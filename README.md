Repositório destinado ao projeto API em dart, para um projeto com framework em flutter.



**PASSOS PARA A REALIZAÇÃO:**



1. no arquivo "pubspec.yaml", em "dependencies", acrescentar:

&#x09;shelf: ^1.4.0

&#x20; 	shelf\_router: ^1.1.0

&#x20; 	sqlite3: ^2.4.0



2\. na pasta "lib", criar o arquivo "conectar.dart", com o código;



3\. na pasta "lib", criar a pasta "rotas", com o arquivo dart do endpoint (neste projeto foi CadastroUsuario.dart, com as rotas);



4\. criar a pasta "bin", com o arquivo "server.dart" e o seu código;



5\. para rodar a API, abrir a pasta do projeto no terminal e rodar: dar run bin/server.dart;



6\. no localhost, no navegador, passar o endpoint para retornar o json.


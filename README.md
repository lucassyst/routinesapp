## __React Native Framework__

### __O que é React Native?__

React Native é um framework que se tornou muito popular nos últimos anos, baseada na linguagem JavaScript, que permite criar aplicativos móveis renderizados nativamente para iOS e Android. A estrutura permite criar um aplicativo para várias plataformas usando a mesma base de código.

O React Native foi lançado em 2015 pelo Facebook como um projeto de código aberto. Em apenas alguns anos, tornou-se uma das principais soluções adotadas no desenvolvimento móvel, e hoje é utilizada por aplicativos mundialmente famosos como o Discord, Tesla, Instagram, Facebook e entre outros.

### __História__

o desenvolvedor do Facebook, Jordan Walke, em 2013, fez uma descoberta inovadora: ele encontrou um método de gerar elementos de interface do usuário para aplicativos iOS com o JavaScript; ou seja, conseguiu desenhar uma tela de app com Javascript. Isso provocou um incêndio e um Hackathon especial foi organizado para descobrir ainda mais quanto desenvolvimento móvel poderia ser feito usando soluções JavaScript (até agora, tradicionalmente baseadas na web).

Foi assim que o React Native ganhou vida. Inicialmente desenvolvido apenas para iOS, o Facebook rapidamente o seguiu com suporte ao Android, antes de tornar o framework público em 2015. Apenas três anos depois, o React Native já era o segundo maior projeto no GitHub, medido pelo número de contribuidores.

### __Arquitetura__

A arquitetura do React Native pode ser dividida em 4 seções principais:

* O código React, em que o desenvolvedor escreve o App;
* O JavaScript que eventualmente é interpretado a partir do código que a pessoa desenvolvedora escreveu;
* Uma série de elementos que são conhecidos como The Bridge.
* O lado nativo.

![arq](https://user-images.githubusercontent.com/57464769/197052389-855058d9-4f66-48cf-98c7-9a3c2a536bba.jpg)

#### __JavaScript__

Nessa parte, o código é executado em um mecanismo JavaScript. O React Native usa score, que é um mecanismo JavaScript de código aberto para WebKit. Esse mecanismo é executado dentro de nosso aplicativo em uma das threads, sendo que um aplicativo móvel possui várias threads e que o javascript é uma delas.

#### __Na parte nativa__

No lado nativo, asos pessoas desenvolvedoraes desenvolvem em Object Swift, no caso do iOS, ou com Java/Kotlin se for para Android. Usaremos as linguagens nativas específicas da plataforma que usamos antes e a thread principal da interface do usuário estará disponível como de costume.

Em todas as plataformas, só precisamos alterar a interface do usuário da thread principal da interface do usuário e poderemos criar diferentes threads em segundo plano conforme necessário.

Ecossistema iOS – Hipsters Ponto Tech #306


#### __The Bridge__

O the bridge ou então a "ponte" do React Native é uma forma de comunicar o nosso código JavaScript com a parte nativa (o código do Android e/ou iOS). Ele funciona como se fosse o coração do React Native, se comunicando com os dois lados de forma assíncrona. Exemplo:

* É escrito o código de um componente botão;
* O JavaScriptCore vai compilar o código do componente e enviar para a bridge;
* A bridge, por sua vez, vai pegar esse código compilado e enviar para a parte nativa, para que possa ser exibido o botão;
* O nativo entende e monta o componente do botão em tela;
* Se houver uma interação no botão, ou seja, se for clicado, esse evento acontece primeiro no lado nativo, que vai para o bridge e depois para a parte em que foi programada em JavaScript para executar alguma função, por exemplo;

### __Principais Características__

* Desenvolvimento multiplataforma;
* Uso de recursos nativos;
* Modularização em forma de componentes;

### __Vantagens e Desvantagens__

### __Vantagens__

* __Desenvolvimento com menor custo:__ isso se deve a possibilidade de criar aplicativos de plataforma cruzada, desenvolvendo um aplicativo único que funcionará tanto para o Android, quanto para o Ios, sendo necessário poucos ajustes nativos, oque poupa cerca de 50% do tempo e valor gasto no desenvolvimento, e também se torna mais barato para fornecer manutenção.

* __Projetos desenvolvidos em menos tempo:__ Além de economizar metade do tempo que levaria para desenvolver para duas plataformas distintas o React Native, permite poupar tempo, pois não é necessário codar tanto quanto em outros frameworks e também há disponível muitos componentes prontos oque agiliza mais ainda o desenvolvimento do app.

* __Desenvolvimento Javascript:__ O JavaScript é considerado a linguagem de programação mais usada no mundo de acordo com o site Statista. Sendo uma vantagem considerável o maior número de profissionais JavaScript do que outras linguagens, sendo que saber javascript é metade do caminho para se tornar desenvolvedor React.

* __Equipes menores:__ Geralmente para o desenvolvimento de aplicativos nativos é exigido duas equipes e com o React Native isso não é necessário, tendo como maioria desenvolvedores React ou que tenham domínio em JavaScript e como vantagem da equipe ideal ter um desenvolvedor nativo experiente para cada plataforma na mesma equipe.

* __Open-Source:__ React Native é uma plataforma de código aberto licenciada pelo MIT, dando assim acesso para os desenvolvedores usar bibliotecas e frameworks gratuitamente.

* __Hot Reloading:__ Um recurso muito bom do React Native, assim como o React é ser recarregado em tempo de execução, não tendo necessidade de rodar novamente a aplicação, sendo necessário apenas salvar o arquivo para a mudança ocorrer quase instantaneamente. O que traz ainda mais vantagens para o desenvolvimento do aplicativo, pois não se perde tempo esperando para ver os efeitos de alterações no código.

* __Comunidade ativa de desenvolvedores:__ React Native é a estrutura de desenvolvimento de aplicativos multiplataforma mais popular hoje, com 42% de participação no mercado e 90 mil entradas no Github de acordo com o site Statista.

* __Desempenho:__ Se comparado aos aplicativos nativos o React Native fica pouca coisa atrás, pois aproveita os componentes nativos e controles presentes nos aplicativos React Native.

* __Aparência:__ O React Native tem a aparência quase que idêntica aos aplicativos nativos, sendo dificil diferenciar um aplicativo nativo de um aplicativo React Native, devido ao poder do JavaScript na interação com o ambiente nativo.

* __Design Modular:__ React Native aproveita a tecnologia de programação modular que oferece funcões na forma de blocos livres, também conhecidos como módulos, permitindo a fácil criação e integração de aplicativos por meio de módulos simples, que também são reutilizáveis para APIs da web e móveis.

* __Criação e execução rápida:__ Para aplicativos pequena sua execução e depuração é facilitada através do Expo, inicializando em poucos segundos. O que torna muito fácil testar e a criar o projeto.


### __Desvantagens__

* __Compatibilidade e depuração:__ Em aplicativos mais grandes que não existe possibilidade de usar o Expo para auxiliar a dificuldade de depuração e problemas com a mesma pode aumentar significativamente e também problemas de compatibilidade então isso se torna um desafio, considerando que o React Native ainda está em beta.

* __Necessidade de desenvolvedores nativos:__ Ainda é necessário ter desenvolvedores nativos, oque pode ser uma desvantagem caso não estejam incluídos na equipe, pois dependendo do projeto eles serão necessários.

* __Dependente do Facebook:__ O React Native foi criado pelo Facebook e se ele parar de fornecer backup a plataforma acabaria, porém tem algumas plataformas que oferecem funções semelhantes ao React Native.

* __Gerenciamento de recursos:__ pode não ser uma boa opção para gerenciar recursos de hardware de forma eficiente, principalmente o gerenciamento de memória.

* __Funções novas demoram para se adotadas:__ Novas funções demoram pra chegar no React Native, oque acaba sendo ruim, pois o mundo mobile está em constante crescimento e muitas novas funções são criadas, porém o React Native demora para fornecer esses novos recursos e em  algumas ocasiões é necessário recorrer para o suporte nativo para usar esses recursos.

* __Desafios de segurança:__ o Javascript trás consigo diversos problemas de segurança, então se o aplicativo pretendido precisa ser seguro, bem provável que o React Native não será um bom framework, porém existem maneiras de mitigar isso, deixando os recursos que precisam de segurança total, usando programação nativa para proteger os dados.

* __Componentes de terceiros:__ Muitos componentes ainda faltam no React Native e muitas vezes para implementar algo é necessário depender de componentes de desenvolvimento de terceiros para isso, oque causa dependência e pode ter que resolver um problema complexo para continuar usando.

### __Criação do Projeto__

Para Criar o Projeto é necessário ter o node instalado, com ele instalado basta digitar estes comando para criar e rodar o projeto:

Criar o Projeto usando o Expo
```
expo init PrimeiroProjeto
```
Depois para rodar
```
npm start
```

Criar o Projeto usando CLI Native
```
npx react-native init PrimeiroProjeto
```
Depois para rodar
```
cd PrimeiroProjeto
npx react-native start
ou
npx react-native run-android
ou
npx react-native run-ios
```


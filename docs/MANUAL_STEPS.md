# Passos manuais (só a equipe pode fazer)

Tudo que o código não consegue fazer sozinho. Os itens marcados ✅ já foram
feitos; os outros estão em ordem de prioridade.

## Já feito

- ✅ Projeto Firebase `bookbloom-bfcb9` criado, `lib/firebase_options.dart` no repositório.
- ✅ Login por Email/Senha, Google e Anônimo ativados.
- ✅ Firestore criado, os 2 índices compostos criados.
- ✅ Chave do Google Books restrita a `localhost:5000` (falta o domínio da Vercel, veja o passo 0).
- ✅ Nomes do grupo e nome do app no código.

## 0. Hospedagem na Vercel (uma vez, 15 min)

1. Em https://vercel.com: **Add New → Project**, importe
   `elinevieira2003/Bookbloom`, escolha **Framework Preset: Other** e deixe os
   comandos de build vazios (eles vêm do `vercel.json`). Clique em **Deploy**.
2. Firebase → **Authentication → Settings → Authorized domains** → adicione o
   domínio da Vercel (ex.: `bookbloom.vercel.app`).
3. Google Cloud → **APIs e serviços → Credenciais** → chave do Books →
   **Restrições de sites** → adicione `https://bookbloom.vercel.app/*` (o
   domínio real).
4. GitHub → **Settings → Pages** do repositório → desligue o GitHub Pages.
5. Troque a URL provisória no README pela final.

## 1. Depois de cada merge: conferir o site (5 min)

1. Na Vercel, abra o projeto e veja o deploy de **Production** do merge.
2. Espere ficar **Ready** (uns 5 minutos, porque baixa o Flutter).
   Se der erro, clique nele e veja o log do build.
3. Abra https://bookbloom.vercel.app e recarregue forçando
   (**Ctrl + Shift + R**), senão o navegador mostra a versão antiga.
4. Confira no rodapé do login: "Feito por: Camila Martins, Eline Vieira".

## 2. Conferir se as regras do Firestore estão atualizadas (3 min)

As regras mudaram no PR 9 (seguidores). Se elas não foram publicadas, a lista
de seguidores dá erro.

1. Abra https://console.firebase.google.com → projeto **bookbloom-bfcb9** →
   **Firestore Database** → aba **Regras**.
2. Procure o texto `match /followers/{followerUid}`.
3. Se não estiver lá: apague tudo, cole o conteúdo do arquivo
   [`firestore.rules`](../firestore.rules) do repositório e clique em
   **Publicar**.

## 3. Testar o app publicado com duas contas (15 min)

É o critério de aceite das Fases 5 e 8. Use duas janelas (uma normal e uma
anônima/privada, para não misturar logins).

1. Janela A: **Continuar com Google** no site publicado. Escolha um @usuário.
2. Janela B: **Criar conta** com email e senha. Escolha outro @usuário.
3. Na B, adicione um livro em *Lendo* e dê estrelas a ele.
4. Na A, vá em **Amigos**, procure o @usuário da B e toque em **Seguir**.
5. Na A, puxe a lista para atualizar: a atividade da B deve aparecer.
6. Na B, em **Amigos**, deve aparecer o aviso de novo seguidor.
7. Teste também **Continuar sem conta** e depois **Criar conta** pela conta
   (avatar no canto): os livros do convidado precisam continuar lá.

Se o login Google abrir e fechar sem entrar, o domínio não está nos
autorizados (Authentication → Settings → Authorized domains).

## 4. Android: login Google no celular (opcional, 20 min)

O site funciona sem isso. Só é preciso se forem mostrar o app instalado num
celular Android. Login por email e convidado já funcionam no Android; o
Google precisa das "digitais" do computador que gera o app.

1. Instale o **Android Studio** (https://developer.android.com/studio) e,
   no primeiro uso, deixe ele baixar o Android SDK.
2. No PowerShell, rode `flutter doctor --android-licenses` e aceite tudo (`y`).
3. Na pasta do projeto:
   ```powershell
   cd android
   .\gradlew signingReport
   ```
4. Na saída, procure o bloco `Variant: debug` e copie as linhas **SHA1** e
   **SHA-256**.
5. No Firebase: ⚙️ **Configurações do projeto** → aba **Geral** → app Android
   `com.bookbloom.bookbloom` → **Adicionar impressão digital**. Cole a SHA1,
   salve, repita com a SHA-256.
6. Na mesma tela, baixe o **google-services.json** novo e substitua
   `android/app/google-services.json` no projeto. Faça commit.
7. Ligue o celular com **depuração USB** ativada e rode `flutter run`.

Cada computador que gerar o app precisa das suas próprias digitais (repita os
passos 3 a 5 na máquina da Camila, se ela também for rodar no Android).

## 5. Toques finais no GitHub (2 min)

1. Na página do repositório, clique na engrenagem ao lado de **About**.
2. Em **Website**, cole a URL da Vercel (ex.: https://bookbloom.vercel.app).
   Salve.

## 6. Antes da apresentação

- Revise os textos em português e inglês (os outros 21 idiomas são tradução
  automática, como diz o README).
- Se quiserem prints novos no README, eles ficam em `docs/screenshots/`.
- Para mudar algo depois: abra um PR; o workflow **Checks** roda analyze,
  testes e build no PR, a Vercel publica uma prévia do PR, e o merge no
  `main` republica o site sozinho.

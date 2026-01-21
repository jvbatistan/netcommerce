if (itensCarrinho.length != 0) {
    for (let i = 0; i < itensCarrinho.length; i++) {
        let section = document.createElement("section");
        main.appendChild(section);
    }

    if (main.getElementsByTagName("section").length > 1) {
        let conteudoSection = main.getElementsByTagName("section");

        for (let i = 1; i < conteudoSection.length; i++) {
            let article = document.createElement("article");
            let div = document.createElement("div");

            let figure = document.createElement("figure");
            let img = document.createElement("img");

            let divParagrafo = document.createElement("div");
            let pDescricaoProduto = document.createElement("p");

            let divTotal = document.createElement("div");
            let spanTotal = document.createElement("span");

            let divEscolha = document.createElement("div");
            let inputText = document.createElement("input");
            let inputButtonLeft = document.createElement("input");
            let inputButtonRight = document.createElement("input");
            let span = document.createElement("span");


            // ======================================================= //
            // ARTICLE //
            article.style.display = "block";
            article.style.margin = "5px";
            article.style.padding = "10px";
            article.style.background = "#FFFFFF";
            article.style.border = "1px solid #BF1C1C";
            article.style.textAlign = "center";
            // ======================================================= //
            // IMAGEM //
            figure.style.display = "inline-block";
            figure.style.marginRight = "5px";
            figure.style.left = "right";
            figure.style.width = "auto";
            figure.style.height = "auto";

            img.style.float = "left";
            img.style.padding = "10px";
            img.src = itensCarrinho[(i - 1)][2];
            // ======================================================= //
            // DIV //
            div.style.float = "right";
            div.style.marginLeft = "5px";
            // ======================================================= //
            // DESCRICAO DO PRODUTO //
            divParagrafo.style.display = "inline-block";
            divParagrafo.style.float = "right";
            divParagrafo.style.marginBottom = "5px";
            divParagrafo.style.padding = "10px";
            divParagrafo.style.width = "100%";
            divParagrafo.style.border = "1px solid #BF1C1C"

            pDescricaoProduto.style.display = "block";
            pDescricaoProduto.innerText = itensCarrinho[(i - 1)][3];
            pDescricaoProduto.style.width = "auto";
            // ======================================================= //
            // DIV QUANTIDADE //
            divTotal.style.display = "inline-block";
            divTotal.style.marginLeft = "5px";
            divTotal.style.float = "right";
            divTotal.style.width = "auto";
            divTotal.style.height = "auto";
            divTotal.style.padding = "10px";
            divTotal.style.textAlign = "center";
            divTotal.style.border = "1px solid #BF1C1C";

            spanTotal.innerText = "R$ Total: 00,00";

            spanTotal.style.display = "block";
            spanTotal.style.width = "100%";
            spanTotal.style.color = "#000000";
            // ======================================================= //
            // DIV ESCOLHA //
            divEscolha.style.display = "flex";
            divEscolha.style.marginTop = "5px";
            divEscolha.style.padding = "10px";
            divEscolha.style.clear = "both";
            divEscolha.style.flexDirection = "row";
            divEscolha.style.flexWrap = "wrap";
            divEscolha.style.alignItems = "center";
            divEscolha.style.justifyContent = "center";
            divEscolha.style.border = "1px solid #BF1C1C"

            inputButtonLeft.type = "submit";
            inputButtonLeft.value = "<";
            inputButtonLeft.style.display = "block";
            inputButtonLeft.style.float = "left";
            inputButtonLeft.style.padding = "10px";
            inputButtonLeft.style.background = "#FFFFFF";
            inputButtonLeft.style.border = "none";
            inputButtonLeft.style.color = "#BF1C1C";
            inputButtonLeft.style.fontSize = "18px";
            inputButtonLeft.style.textAlign = "center";

            inputText.type = "text";
            inputText.pattern = "[^0-9]+";
            inputText.maxLength = "2";
            inputText.name = "quantidadeEscolhida";
            inputText.value = itensCarrinho[(i - 1)][1];

            inputText.style.float = "left";
            inputText.style.width = "50px";
            inputText.style.fontSize = "18px";
            inputText.style.textAlign = "center";

            inputButtonRight.type = "submit";
            inputButtonRight.value = ">";
            inputButtonRight.style.display = "block";
            inputButtonRight.style.float = "left";
            inputButtonRight.style.padding = "10px";
            inputButtonRight.style.border = "none";
            inputButtonRight.style.background = "#FFFFFF";
            inputButtonRight.style.color = "#BF1C1C";
            inputButtonRight.style.fontSize = "18px";

            span.style.width = "100%";
            span.style.display = "block";
            span.style.clear = "both";

            if (itensCarrinho[(i - 1)][1] < 10) {
                span.innerText = "Quantidade: 0" + itensCarrinho[(i - 1)][1];
            } else {
                span.innerText = "Quantidade: " + itensCarrinho[(i - 1)][1];
            }
            // ======================================================= //
            // CONFIGURACAO //
            divEscolha.appendChild(inputButtonLeft);
            divEscolha.appendChild(inputText);
            divEscolha.appendChild(inputButtonRight);
            divEscolha.appendChild(span);

            divParagrafo.appendChild(pDescricaoProduto);

            div.appendChild(divParagrafo);
            div.appendChild(divEscolha);

            figure.appendChild(img);
            divTotal.appendChild(spanTotal);

            article.appendChild(figure);
            article.appendChild(divTotal);
            article.appendChild(div);

            conteudoSection[i].appendChild(article);

            conteudoSection[i].style.display = "flex";
            conteudoSection[i].style.padding = "10px";
            conteudoSection[i].style.flexDirection = "row";
            conteudoSection[i].style.flexWrap = "wrap";
            conteudoSection[i].style.alignItems = "center";
            conteudoSection[i].style.justifyContent = "center";
            conteudoSection[i].style.background = "#FFFFFF";
        }
    }

    let divBotaoComprar = document.createElement("div");
    let botaoComprar = document.createElement("input");

    divBotaoComprar.style.display = "block";
    divBotaoComprar.style.margin = "0 auto";
    divBotaoComprar.style.background = "#FFFFFF";
    divBotaoComprar.style.textAlign = "center";
    divBotaoComprar.style.padding = "10px";

    botaoComprar.type = "submit";
    botaoComprar.value = "Finalizar compra";
    botaoComprar.style.padding = "15px";
    botaoComprar.style.border = "none";
    botaoComprar.style.background = "#BF1C1C";
    botaoComprar.style.borderRadius = "30px";
    botaoComprar.style.color = "#FFFFFF";
    botaoComprar.style.fontSize = "24px";
    botaoComprar.style.clear = "both";

    divBotaoComprar.appendChild(botaoComprar);
    main.appendChild(divBotaoComprar);
} else {
    let section = document.createElement("section");
    let span = document.createElement("span");

    span.innerHTML = "Você ainda não possui nenhum item em seu carrinho. Abasteça-o com nossos <a href='../jsps/todosProdutos.jsp'> produtos </a>";

    span.style.width = "100%";
    span.style.display = "block";
    span.style.clear = "both";

    span.getElementsByTagName("a")[0].style.color = "#BF1C1C";
    span.getElementsByTagName("a")[0].style.fontSize = "24px";

    section.style.display = "block";
    section.style.width = "100%";
    section.style.background = "#FFFFFF";
    section.style.padding = "10px";
    section.style.textAlign = "center";
    section.style.fontSize = "24px";


    section.appendChild(span);
    main.appendChild(section);
}
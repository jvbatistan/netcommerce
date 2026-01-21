let produtosMostrar = produtosOferta - (produtosOferta - 10);

for (let i = 0; i < Math.ceil(produtosMostrar / 5); i++) {
    let section = document.createElement("section");
    main.appendChild(section);
}

if (main.getElementsByTagName("section").length > 1) {
    let conteudoSection = main.getElementsByTagName("section");
    let produtosMostragem = dadosProdutos.length;
    let condicaoParada = 0;

    for (let i = 1; i < conteudoSection.length; i++) {
        let j = 0;
        let quantidadeRestante = 0;

        if ((produtosMostragem) >= 5) {
            quantidadeRestante = produtosMostragem - (produtosMostragem - 5);
            produtosMostragem = (produtosMostragem - 5);

            condicaoParada += quantidadeRestante;
        } else {
            condicaoParada += produtosMostragem;
        }

        if (i > 1) {
            j += ((i * 5) - 5);
        }

        for (j; j < condicaoParada; j++) {
            let article = document.createElement("article");

            let figure = document.createElement("figure");
            let img = document.createElement("img");
            let figcaption = document.createElement("figcaption");

            let div = document.createElement("div");

            let divEscolha = document.createElement("div");
            let divButton = document.createElement("div");

            let inputText = document.createElement("input");
            let inputButtonLeft = document.createElement("input");
            let inputButtonRight = document.createElement("input");
            let span = document.createElement("span");
            let inputButton = document.createElement("input");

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
            inputText.value = "0";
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
            if (dadosProdutos[j][1] < 10) {
                span.innerText = "0" + dadosProdutos[j][1] + " restantes";
            } else {
                span.innerText = dadosProdutos[j][1] + " restantes";
            }
            inputButton.type = "submit";
            inputButton.id = dadosProdutos[j][0];
            inputButton.value = "Adicionar ao Carrinho";
            inputButton.style.padding = "10px";
            inputButton.style.border = "none";
            inputButton.style.background = "#BF1C1C";
            inputButton.style.borderRadius = "30px";
            inputButton.style.color = "#FFFFFF";
            inputButton.style.fontSize = "14px";
            inputButton.style.clear = "both";

            divEscolha.style.display = "flex";
            divEscolha.style.flexDirection = "row";
            divEscolha.style.flexWrap = "wrap";
            divEscolha.style.alignItems = "center";
            divEscolha.style.justifyContent = "center";
            divEscolha.style.marginBottom = "5px";

            div.style.padding = "10px";
            div.style.borderTop = "1px solid #BF1C1C";

            img.src = dadosProdutos[j][2];
            img.style.padding = "10px";

            figcaption.innerText = dadosProdutos[j][3];
            figcaption.style.padding = "10px";
            figcaption.style.borderTop = "1px solid #BF1C1C";

            article.style.display = "block";
            article.style.float = "left";
            article.style.width = "auto";
            article.style.margin = "5px";
            article.style.background = "#FFFFFF";
            article.style.border = "1px solid #BF1C1C";
            article.style.textAlign = "center";

            divEscolha.appendChild(inputButtonLeft);
            divEscolha.appendChild(inputText);
            divEscolha.appendChild(inputButtonRight);
            divEscolha.appendChild(span);

            divButton.appendChild(inputButton);

            div.appendChild(divEscolha);
            div.appendChild(divButton);

            figure.appendChild(img);
            figure.appendChild(figcaption);

            article.appendChild(figure);
            article.appendChild(div);

            conteudoSection[i].appendChild(article);
        }

        conteudoSection[i].style.display = "flex";
        conteudoSection[i].style.flexDirection = "row";
        conteudoSection[i].style.flexWrap = "wrap";
        conteudoSection[i].style.alignItems = "center";
        conteudoSection[i].style.justifyContent = "center";
        conteudoSection[i].style.background = "#FFFFFF";
        // if (i != (main.getElementsByTagName("section").length - 1)) {
        // 	conteudoSection[i].style.marginBottom = "1px";
        // }
    }
}
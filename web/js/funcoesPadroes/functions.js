$(document).ready(function () {
    if ($(document)[0].location.href.split("/NetCommerce/")[1].toString().startsWith("CarrinhoComprasServlet")) {
        let diminuirQuantidade = $(".articleBotoesEscolha");
        let mudarQuantidade = $(".articleBotoesEscolha");
        let aumentarQuantidade = $(".articleBotoesEscolha");

        diminuirQuantidade.each(function (index) {
            $(this).children("div")
                    .children("div").eq(0)
                    .children("input").eq(0)
                    .click(function () {
                        // RECUPERA TODOS OS COOKIES DO NAVEGADOR
                        let itensCarrinho = $(document)[0].cookie;

                        // DIVIDE OS PRODUTOS
                        itensCarrinho = itensCarrinho.split("=")[1].split("SEP_ITENS");

                        // RECUPERA O CAMPO DE TEXTO ONDE SE ENCONTRA O ID
                        // DO PRODUTO
                        let produto = $(".articleBotaoAddCarrinho").eq(index)
                                .children("form")
                                .children("input");

                        // RECUPERA O VALOR UNITARIO DO PRODUTO
                        let precoProduto = $(".articleCategorias").eq(index)
                                .children("div").eq(2)
                                .children("span").text().split("R$ ");

                        // RECUPERA O NUMERO DE ITENS NO CARRINHO DE COMPRAS
                        let nTotalItens = $("#precoTotal div:eq(0) span").text().split(": ");
                        // RECUPERA O PRECO TOTAL MOSTRADO NO CARRINHO DE COMPRAS
                        let precoTotal = $("#precoTotal div:eq(1) span").text().split("R$ ");

                        for (let i = 0; i < itensCarrinho.length; i++) {
                            let item = itensCarrinho[i].split("SEP_REGISTRO");

                            // COMPARA SE O ITEM ACHADO TEM O MESMO ID DO PRODUTO
                            // QUE O USUARIO ESTA DIMINUINDO A QUANTIDADE
                            if (item[0] === produto.eq(0).val()) {
                                item[1] = parseInt(item[1]) - 1;

                                // ATUALIZA O NUMERO DE ITENS TOTAL DO CARRINHO
                                nTotalItens[1] = parseInt(nTotalItens[1]) - 1;

                                // RECALCULA O PRECO TOTAL, DIMINUINDO O PRECO UNITARIO DO
                                // PRECO TOTAL
                                precoTotal[1] = parseFloat(
                                        formatarDouble(precoTotal[1]) - formatarDouble(precoProduto[1])
                                        ).toFixed(2);

                                // ATUALIZA TODOS OS CAMPOS REFERENTES AO NOVO NUMERO DE PRODUTOS
                                // E PRECO TOTAL ATUAL
                                $("#precoTotal div:eq(0) span").text(nTotalItens[0] + ": " + nTotalItens[1]);
                                $("#precoTotal div:eq(1) span").text(precoTotal[0] + " R$ " + formatarDinheiro(precoTotal[1]));
                                $("#sectionCarrinhoCompras span").text(nTotalItens[1]);

                                // REFAZ O REGISTRO DO ITEM
                                itensCarrinho[i] = item[0].toString() + "SEP_REGISTRO" + item[1].toString();
                                break;
                            }
                        }

                        // RECONSTROI O COOKIE E SETA O NOVO VALOR
                        // NO NAVEGADOR COM DATA MAXIMA DE 30 DIAS
                        let novoCookie = "";
                        for (let i = 0; i < itensCarrinho.length; i++) {
                            if (i !== (itensCarrinho.length - 1)) {
                                novoCookie += itensCarrinho[i] + "SEP_ITENS";
                            } else {
                                novoCookie += itensCarrinho[i];
                            }
                        }

                        // SETA O COOKIE NOVAMENTE NO NAVEGADOR
                        document.cookie = "smd.ecommerce.cc=" + novoCookie + ";max-age=" + (30 * 24 * 60 * 60) + ";";
                    });
        });

        aumentarQuantidade.each(function (index) {
            $(this).children("div")
                    .children("div").eq(2)
                    .children("input").eq(0)
                    .click(function () {
                        // RECUPERA TODOS OS COOKIES DO NAVEGADOR
                        let itensCarrinho = $(document)[0].cookie;

                        // DIVIDE OS PRODUTOS
                        itensCarrinho = itensCarrinho.split("=")[1].split("SEP_ITENS");

                        // RECUPERA O CAMPO DE TEXTO ONDE SE ENCONTRA O ID
                        // DO PRODUTO
                        let produto = $(".articleBotaoAddCarrinho").eq(index)
                                .children("form")
                                .children("input");

                        // RECUPERA O VALOR UNITARIO DO PRODUTO
                        let precoProduto = $(".articleCategorias").eq(index)
                                .children("div").eq(2)
                                .children("span").text().split("R$ ");

                        // RECUPERA O NUMERO DE ITENS NO CARRINHO DE COMPRAS
                        let nTotalItens = $("#precoTotal div:eq(0) span").text().split(": ");
                        // RECUPERA O PRECO TOTAL MOSTRADO NO CARRINHO DE COMPRAS
                        let precoTotal = $("#precoTotal div:eq(1) span").text().split("R$ ");

                        for (let i = 0; i < itensCarrinho.length; i++) {
                            let item = itensCarrinho[i].split("SEP_REGISTRO");

                            // COMPARA SE O ITEM ACHADO TEM O MESMO ID DO PRODUTO
                            // QUE O USUARIO ESTA DIMINUINDO A QUANTIDADE
                            if (item[0] === produto.eq(0).val()) {
                                item[1] = parseInt(item[1]) + 1;

                                // ATUALIZA O NUMERO DE ITENS TOTAL DO CARRINHO
                                nTotalItens[1] = parseInt(nTotalItens[1]) + 1;

                                // RECALCULA O PRECO TOTAL, DIMINUINDO O PRECO UNITARIO DO
                                // PRECO TOTAL
                                precoTotal[1] = parseFloat(
                                        parseFloat(formatarDouble(precoTotal[1])) + 
                                        parseFloat(formatarDouble(precoProduto[1]))
                                        ).toFixed(2);

                                // ATUALIZA TODOS OS CAMPOS REFERENTES AO NOVO NUMERO DE PRODUTOS
                                // E PRECO TOTAL ATUAL
                                $("#precoTotal div:eq(0) span").text(nTotalItens[0] + ": " + nTotalItens[1].toString());
                                $("#precoTotal div:eq(1) span").text(precoTotal[0] + " R$ " + formatarDinheiro(precoTotal[1]).toString());
                                $("#sectionCarrinhoCompras span").text(nTotalItens[1].toString());

                                // REFAZ O REGISTRO DO ITEM
                                itensCarrinho[i] = item[0].toString() + "SEP_REGISTRO" + item[1].toString();
                                break;
                            }
                        }

                        // RECONSTROI O COOKIE E SETA O NOVO VALOR
                        // NO NAVEGADOR COM DATA MAXIMA DE 30 DIAS
                        let novoCookie = "";
                        for (let i = 0; i < itensCarrinho.length; i++) {
                            if (i !== (itensCarrinho.length - 1)) {
                                novoCookie += itensCarrinho[i] + "SEP_ITENS";
                            } else {
                                novoCookie += itensCarrinho[i];
                            }
                        }

                        // SETA O COOKIE NOVAMENTE NO NAVEGADOR
                        document.cookie = "smd.ecommerce.cc=" + novoCookie + ";max-age=" + (30 * 24 * 60 * 60) + ";";
                    });
        });
        
        mudarQuantidade.each(function (index) {
            $(this).children("div")
                    .children("div").eq(1)
                    .children("input").eq(0)
                    .keyup(function () {
//                        console.log($(this).val());
                        // RECUPERA TODOS OS COOKIES DO NAVEGADOR
                        let itensCarrinho = $(document)[0].cookie;

                        // DIVIDE OS PRODUTOS
                        itensCarrinho = itensCarrinho.split("=")[1].split("SEP_ITENS");

                        // RECUPERA O CAMPO DE TEXTO ONDE SE ENCONTRA O ID
                        // DO PRODUTO
                        let produto = $(".articleBotaoAddCarrinho").eq(index)
                                .children("form")
                                .children("input");

                        // RECUPERA O VALOR UNITARIO DO PRODUTO
                        let precoProduto = $(".articleCategorias").eq(index)
                                .children("div").eq(2)
                                .children("span").text().split("R$ ");
                        
                        // RECUPERA A QUANTIDADE DE ITENS QUE O USUARIO DIGITOU
                        let quantidadeAtual = $(".articleBotoesEscolha").eq(index)
                                .children("div")
                                .children("div").eq(1)
                                .children("input").val();
                        
                        // VERIFICA SE EH UM NUMERO VALIDO, SE NAO, RECEBE 0
                        if (isNaN(parseInt(quantidadeAtual))) {
                            quantidadeAtual = 0;
                        }

                        // RECUPERA O NUMERO DE ITENS NO CARRINHO DE COMPRAS
                        let nTotalItens = $("#precoTotal div:eq(0) span").text().split(": ");
                        // RECUPERA O PRECO TOTAL MOSTRADO NO CARRINHO DE COMPRAS
                        let precoTotal = $("#precoTotal div:eq(1) span").text().split("R$ ");

                        for (let i = 0; i < itensCarrinho.length; i++) {
                            let item = itensCarrinho[i].split("SEP_REGISTRO");

                            // COMPARA SE O ITEM ACHADO TEM O MESMO ID DO PRODUTO
                            // QUE O USUARIO ESTA DIMINUINDO A QUANTIDADE
                            if (item[0] === produto.eq(0).val()) {
                                item[1] = parseInt(item[1]);

                                // ATUALIZA O NUMERO DE ITENS TOTAL DO CARRINHO
                                // RETIRA A QUANTIDADE DE ITENS QUE HAVIA NO REGISTRO E SUBSTITUI
                                // PELA QUANTIDADE ATUAL DIGITADA PELO USUARIO
                                nTotalItens[1] = parseInt(nTotalItens[1]) - item[1] + parseInt(quantidadeAtual);

                                // RECALCULA O PRECO TOTAL, DIMINUINDO O PRECO UNITARIO PELA QUANTIDADE
                                // DE PRODUTOS NO REGISTRO E SOMA A NOVA QUANTIDADE DE PRODUTOS
                                // PELO PRECO UNITARIO DELE
                                precoTotal[1] = parseFloat(
                                        parseFloat(formatarDouble(precoTotal[1])) - 
                                        parseFloat(formatarDouble(precoProduto[1]) * item[1]) +
                                        parseFloat(formatarDouble(precoProduto[1]) * parseInt(quantidadeAtual))
                                        ).toFixed(2);

                                // ATUALIZA TODOS OS CAMPOS REFERENTES AO NOVO NUMERO DE PRODUTOS
                                // E PRECO TOTAL ATUAL
                                $("#precoTotal div:eq(0) span").text(nTotalItens[0] + ": " + nTotalItens[1].toString());
                                $("#precoTotal div:eq(1) span").text(precoTotal[0] + " R$ " + formatarDinheiro(precoTotal[1]).toString());
                                $("#sectionCarrinhoCompras span").text(nTotalItens[1].toString());

                                // REFAZ O REGISTRO DO ITEM
                                itensCarrinho[i] = item[0].toString() + "SEP_REGISTRO" + quantidadeAtual.toString();
                                
                                break;
                            }
                        }

                        // RECONSTROI O COOKIE E SETA O NOVO VALOR
                        // NO NAVEGADOR COM DATA MAXIMA DE 30 DIAS
                        let novoCookie = "";
                        for (let i = 0; i < itensCarrinho.length; i++) {
                            if (i !== (itensCarrinho.length - 1)) {
                                novoCookie += itensCarrinho[i] + "SEP_ITENS";
                            } else {
                                novoCookie += itensCarrinho[i];
                            }
                        }

                        // SETA O COOKIE NOVAMENTE NO NAVEGADOR
                        document.cookie = "smd.ecommerce.cc=" + novoCookie + ";max-age=" + (30 * 24 * 60 * 60) + ";";
                    });
        });
    }
});

function formatarDouble(string) {
    console.log(string);
    string = string.replace(".", "");
    console.log(string);
    string = string.replace(",", ".")
    console.log(string);
    console.log("");
    return string;
}

function formatarDinheiro(string) {
    return  string.toString().replace('.', ',');
}
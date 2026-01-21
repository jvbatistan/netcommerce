var itensCarrinho = [];
var verificarDadosCarrinho = sessionStorage.itensCarrinho;

if (verificarDadosCarrinho == undefined) {
    sessionStorage.setItem(encodeURIComponent("itensCarrinho"), encodeURIComponent(itensCarrinho));
}
else {
    if (verificarDadosCarrinho.length != 0) {
        let recuperarDadosCarrinho = decodeURIComponent(sessionStorage.itensCarrinho).split(",");

        for (let i = 0; i < recuperarDadosCarrinho.length; i += 4) {
            let produto = [recuperarDadosCarrinho[i], recuperarDadosCarrinho[(i + 1)], recuperarDadosCarrinho[(i + 2)], recuperarDadosCarrinho[(i + 3)]];

            itensCarrinho.push(produto);
        }
    }
}
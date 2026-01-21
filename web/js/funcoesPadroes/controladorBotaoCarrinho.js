let botaoCarrinhoCompra = $("#sectionCarrinhoCompras");
let tamanhoCarrinho = null; 

if ($("#sectionFazerLogin header h3").length !== 0) {
    tamanhoCarrinho = $("#sectionFazerLogin header h3")[0].clientHeight + "px";
}
else if ($("#sectionCliente header h3").length !== 0) {
    tamanhoCarrinho = $("#sectionCliente header h3")[0].clientHeight + "px";
}

$("#sectionCarrinhoCompras").css("width", tamanhoCarrinho);
$("#sectionCarrinhoCompras figure").css("height", tamanhoCarrinho);
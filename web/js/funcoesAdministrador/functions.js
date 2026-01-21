$(document).ready(function() {
    let botaoAlterar = $(".articleBotaoAcoes");

    botaoAlterar.each(function(index) {
        $(this).children("div").eq(0)
               .children("a")
               .click(function() {
//            console.log($(".formAlterarProduto").eq(index).css("height"))
            if ($(".formAlterarProduto").eq(index).css("height") === "0px") {
                $(".formAlterarProduto").eq(index).css("height", "auto");
                $(".formAlterarProduto").eq(index).css("opacity", "1");
                
                $("main section:eq(1) article").each(function(outroIndex) {
                    if (outroIndex !== index) {
                        $(this).css("display", "none");
                        $(".articleImage").css("display", "none");
                        $(".articleCategorias").css("display", "none");
                        $(".articleBotoesEscolha").css("display", "none");
                    }
                });
            }
            else {
                $(".formAlterarProduto").eq(index).css("height", "0px");
                $(".formAlterarProduto").eq(index).css("opacity", "0");
                
                $("main section article").each(function(outroIndex) {
                    if (outroIndex !== index) {
                        $(this).css("display", "block");
                        $(".articleImage").css("display", "block");
                        $(".articleCategorias").css("display", "block");
                        $(".articleBotoesEscolha").css("display", "block");
                    }
                });
            }
        });
    });
});

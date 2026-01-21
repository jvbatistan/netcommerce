$(document).ready(function () {
    let botaoCliqueAqui = $(".semCategoria span a").eq(0);
    let botaoCadastreCategoria = $(".cadastrarNovaCategoria a").eq(0);
    let botaoAlterarCategoria = $(".articleBotaoAcoes");
    let botaoVoltarCategoria = $(".formAtualizarCategoria");

    botaoCliqueAqui.click(function () {
        if ($(".formCadastroCategoria").css("opacity") == 0) {
            $(".formCadastroCategoria").css("opacity", "1");
            $(".formCadastroCategoria").css("width", "auto");
            $(".formCadastroCategoria").css("height", "auto");
        } else {
            $(".formCadastroCategoria").fadeOut(300, function () {
                $(".formCadastroCategoria").css("opacity", "0");
                $(".formCadastroCategoria").css("width", "0");
                $(".formCadastroCategoria").css("height", "0");
                $(".formCadastroCategoria").css("display", "block");
            });
        }
    });

    botaoCadastreCategoria.click(function() {
        if ($(".formCadastroCategoria").css("opacity") == 0) {
            $("main section:eq(1) article").hide(100, function () {
                botaoCadastreCategoria.text("Voltar");

                $(".formCadastroCategoria").css("opacity", "1");
                $(".formCadastroCategoria").css("width", "auto");
                $(".formCadastroCategoria").css("height", "auto");
            });
        } else {
            $(".formCadastroCategoria").fadeOut(100, function () {
                $(".formCadastroCategoria").css("opacity", "0");
                $(".formCadastroCategoria").css("width", "0");
                $(".formCadastroCategoria").css("height", "0");
                $(".formCadastroCategoria").css("display", "block");

                $("main section:eq(1) article").fadeIn(100, function () {
                    $(botaoCadastreCategoria).text("Cadastrar");
                });
            });
        }
    });

    botaoAlterarCategoria.each(function(index) {
        $(this).children("div")
                .children("a").eq(0).click(function () {
            if ($(".formAtualizarCategoria").css("opacity") == 0) {
                $("main section:eq(1) article").hide(100, function () {
                    $(".formAtualizarCategoria").eq(index).css("opacity", "1");
                    $(".formAtualizarCategoria").eq(index).css("width", "auto");
                    $(".formAtualizarCategoria").eq(index).css("height", "auto");

                    $(".formAtualizarCategoria").eq(index).children("form").children("section").eq(0)
                            .children("input").eq(1)[0].disabled = false;
                });
            }
        });
    });
    
    botaoVoltarCategoria.each(function(index) {
        $(this).children("form")
               .children("section").eq(1)
               .children("a").click(function() {
                   console.log(index);
            $(".formAtualizarCategoria").fadeOut(100, function () {
                $(".formAtualizarCategoria").css("opacity", "0");
                $(".formAtualizarCategoria").css("width", "0");
                $(".formAtualizarCategoria").css("height", "0");
                $(".formAtualizarCategoria").css("display", "block");

                $("main section:eq(1) article").fadeIn(100, function () {
                    $(".formAtualizarCategoria").eq(index).children("form").children("section").eq(0)
                            .children("input").eq(1)[0].disabled = true;
                });
            });
        });
    });
});
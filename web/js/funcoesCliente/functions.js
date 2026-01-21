$(document).ready(function () {
    let botaoAlterar = $(".articleBotaoAcoes div:eq(0) a");
    let botaoCancelar = $(".articleBotaoAlterar div:eq(1) a");

    botaoAlterar.click(function () {
        if ($("main section:eq(1) form section:eq(0) input:eq(2)")[0].disabled) {
            $("main section:eq(1) form section:eq(0) input").each(function (index) {
                if (index !== 0) {
                    $(this)[0].disabled = false;
                }
            });

            $(".articleBotaoAcoes").css("display", "none");
            $(".articleBotaoAlterar div").css("display", "flex");
        }
    });

    botaoCancelar.click(function () {
        if (!$("main section:eq(1) form section:eq(0) input:eq(2)")[0].disabled) {
            $("main section:eq(1) form section:eq(0) input").each(function (outroIndice) {
                if (outroIndice !== 0) {
                    $(this)[0].disabled = true;
                }
            });

            $(".articleBotaoAcoes").css("display", "block");
            $(".articleBotaoAlterar div").css("display", "none");
        }
    });
});

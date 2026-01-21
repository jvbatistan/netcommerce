$(document).ready(function () {
    let botaoAlterar = $(".articleBotaoAcoes");
    let botaoCancelar = $(".articleBotaoAlterar");

    botaoAlterar.each(function (index) {
        $(this).children("div").eq(0)
                .children("a")
                .click(function () {

                    if ($("main section:eq(1) section form").eq(index).children("section").eq(0).children("input")[2].disabled) {
                        $("main section:eq(1) section form").eq(index).children("section").eq(0).children("input").each(function (outroIndice) {
                            if (outroIndice >= 2) {
                                $(this)[0].disabled = false;
                            }
                        });

                        $(".articleBotaoAcoes").eq(index).css("display", "none");

                        $("main section:eq(1) section form").eq(index)
                                .children("section").eq(2)
                                .children("div").css("display", "flex");
                        $("main section:eq(1) section form").eq(index)
                                .children("section").eq(2).css("border", "# 1px solid")
                    }
                });
    });

    botaoCancelar.each(function (index) {
        $(this).children("div").eq(1)
                .children("a")
                .click(function () {

                    if (!$("main section:eq(1) section form").eq(index).children("section").eq(0).children("input")[2].disabled) {
                        $("main section:eq(1) section form").eq(index).children("section").eq(0).children("input").each(function (outroIndice) {
                            if (outroIndice !== 0) {
                                $(this)[0].disabled = true;
                            }
                        });

                        $(".articleBotaoAcoes").eq(index).css("display", "block");

                        $("main section:eq(1) section form").eq(index)
                                .children("section").eq(2)
                                .children("div").css("display", "none");
                        $("main section:eq(1) section form").eq(index)
                                .children("section").eq(2).css("border", "# 1px solid");
                    }
                });
    });
});

$(document).ready(function() {
    let larguraPadraoArticle = 198;
    
    let larguraSlider = 0;
    
    $(".slider").each(function(index) {
        if ($(this).children("form").length != 0) {
            larguraSlider = (
                ($(this).children("form").children("article").length * larguraPadraoArticle) +
                ($(this).children("form").children("article").length * 5)
            );
            $(this).css("width", (larguraSlider));
            $(this).css("opacity", "1");
            
            $(this).children("form").css("width", larguraPadraoArticle);
        }
        else {
            $(this).css("width", (larguraPadraoArticle));
            $(this).css("opacity", "1");
        }
    });
});
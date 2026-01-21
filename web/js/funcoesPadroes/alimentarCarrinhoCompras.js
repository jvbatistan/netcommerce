let botaoLeft = $(".articleBotoesEscolha");
let botaoRight = $(".articleBotoesEscolha");

botaoLeft.each(function(index) {
    $(this).children("div").eq(0)
           .children("div").eq(0)
           .click(function(event) {
        
        event.preventDefault();
        
        let inputText = $(".articleBotoesEscolha").eq(index)
                                                  .children("div")
                                                  .eq(0)
                                                  .children("div")
                                                  .eq(1)
                                                  .children("input");
                                          
        if (inputText.val() != "" && inputText.val() != "0") {
            inputText.val(parseInt(inputText.val()) - 1);
        }
    });
});

botaoRight.each(function(index) {
    $(this).children("div").eq(0)
           .children("div").eq(2)
           .click(function(event) {
        
        event.preventDefault();
        
        let inputText = $(".articleBotoesEscolha").eq(index)
                                                  .children("div")
                                                  .eq(0)
                                                  .children("div")
                                                  .eq(1)
                                                  .children("input");
        let regex = inputText.val().match(/^[0-9]*$/);

        if (regex["input"] != null && regex["input"] != undefined && regex["input"] != NaN && regex["input"] != "") {
            inputText.val(parseInt(inputText.val()) + 1);
        }
    });
});
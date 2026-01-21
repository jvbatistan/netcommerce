let botaoFazerLogin = $("#sectionFazerLogin header h3");
let formLogin = $("#sectionFazerLogin form");

botaoFazerLogin.click(function() {
   if (formLogin.css("display") === "none") {
       $(this).css("border", "1px solid #FDE74C");
       $(this).css("border-bottom", "none");
       
       formLogin.css("border", "1px solid #FDE74C");
       formLogin.css("border-top", "none");
       formLogin.show(300);
   }
   else {
       $(this).css("border", "none");
       $(this).css("border-bottom", "1px solid #FDE74C");
       
       formLogin.css("border", "none");
       formLogin.hide(300);
   }
});
if (itensCarrinho.length != 0) {
	let articles = document.getElementsByTagName("article");

	for (let i = 0; i < articles.length; i++) {
		let botaoLeft = articles[i].getElementsByTagName("div")[1].getElementsByTagName("div")[1].getElementsByTagName("input")[0];

		let botaoRight = articles[i].getElementsByTagName("div")[1].getElementsByTagName("div")[1].getElementsByTagName("input")[2];

		let inputTextQuantidade = articles[i].getElementsByTagName("div")[1].getElementsByTagName("div")[1].getElementsByTagName("input")[1];

		botaoLeft.onclick = function() {
			let inputText = articles[i].getElementsByTagName("div")[1].getElementsByTagName("div")[1].getElementsByTagName("input")[1];

			if (inputText.value != "" && inputText.value != "0") {
				inputText.value = (parseInt(inputText.value) - 1).toString();
			}
		}

		botaoLeft.onmouseover = function() {
			this.style.background = "#CCCCCC";
			this.style.cursor = "pointer";
		}

		botaoLeft.onmouseout = function() {
			this.style.background = "#FFFFFF";
			this.style.cursor = "default";
		}

		botaoRight.onclick = function() {
			let inputText = articles[i].getElementsByTagName("div")[1].getElementsByTagName("div")[1].getElementsByTagName("input")[1];
			let regex = inputText.value.match(/^[0-9]*$/);

			if (regex["input"] != null && regex["input"] < itensCarrinho[i][1] && regex["input"] != undefined && regex["input"] != NaN && regex["input"] != "") {
				inputText.value = (parseInt(inputText.value) + 1).toString();
			}
		}

		botaoRight.onmouseover = function() {
			this.style.background = "#CCCCCC";
			this.style.cursor = "pointer";
		}

		botaoRight.onmouseout = function() {
			this.style.background = "#FFFFFF";
			this.style.cursor = "default";
		}
	}

	document.getElementsByTagName("main")[0].lastElementChild.getElementsByTagName("input")[0].onclick = function() {
		window.alert("Você deve estar logado para poder finalizar a sua compra.")
	}


	document.getElementsByTagName("main")[0].lastElementChild.getElementsByTagName("input")[0].onmouseover = function() {
		this.style.background = "#DD0000";
		this.style.cursor = "pointer";
	}

	document.getElementsByTagName("main")[0].lastElementChild.getElementsByTagName("input")[0].onmouseout = function() {
		this.style.background = "#BF1C1C";
		this.style.cursor = "default";
	}
}
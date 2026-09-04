function checkComment(){
	var comment_text = document.getElementById("comment-text").value;
	var sendBtn = document.getElementById("send-comment-btn");
	if(comment_text.trim() === ""){
		sendBtn.disabled = true;
	}else{
		sendBtn.disabled = false;
	}
}

function loadComments(){
	var order = document.getElementById("display-order").value;
	var ajax = new XMLHttpRequest();
	ajax.open("GET", "getComments.php?id=<?php echo $id; ?>&displayOrder=" + order, true);
	ajax.send();
				
	ajax.onreadystatechange = function(){
		if(ajax.readyState == 4 && ajax.status == 200){
			document.getElementById("comments").innerHTML = ajax.responseText;
		}
	};
}
		
loadComments();
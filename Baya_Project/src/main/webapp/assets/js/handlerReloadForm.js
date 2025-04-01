$(document).ready(
    function(){

        $("input,textarea").each(function (){

          $(this).on("input",function (){
              sessionStorage.setItem($(this).attr("name"),$(this).val())
          })


            let valueSaved = sessionStorage.getItem($(this).attr("name"))

            if(valueSaved!=null){
                $(this).val(valueSaved)
            }
        })
    }
)
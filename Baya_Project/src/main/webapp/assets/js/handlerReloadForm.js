$(document).ready(function() {

    $("input, textarea").each(function() {
        $(this).on("input", function() {
            sessionStorage.setItem($(this).attr("name"), $(this).val());
        });

        let valueSaved = sessionStorage.getItem($(this).attr("name"));
        if (valueSaved != null) {
            $(this).val(valueSaved);
        }
    });

    let isTabClosed = false;

    document.addEventListener("visibilitychange", function() {
        if (document.hidden) {
            isTabClosed = true;
        } else {
            isTabClosed = false;
        }
    });


});

let isReloading = false;

window.addEventListener('beforeunload', function() {
    if (!isReloading) {
        sessionStorage.clear();
        console.log("Đã xóa sessionStorage (đóng tab)");
    }
});

window.addEventListener('keydown', function(e) {
    if (e.key === 'F5' || (e.ctrlKey && e.key === 'r')) {
        isReloading = true;
    }
});
---

url: jquery-p1-0012
title:  jQuery

subtitle: JTABLE click event
date: 2020-02-21 07:27:19

description: ""

chapters: 
    - jQuery
categories:
 - நெட்
tags:

---

While using the Jtable, user click a particular row and it will show the pop up for the purpose we can use the following code snip to make the requirement

$('#ItemTableContainer').jtable({
        

            recordsloaded: function (event, data) {

                $('.jtable-data-row').click(function () {
            var row_id = $(this).attr('data-record-key');
            var record = $(this).data('record');

                    showdiaupdateitemdetails(record)

                });

            },

});

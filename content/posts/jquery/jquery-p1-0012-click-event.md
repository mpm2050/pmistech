---
url: jquery-p1-0012
title: jQuery
chapters:
  - jQuery
subtitle: JTABLE click event
description: இங்கு நாம் JTABLE click event பற்றி அறிவோம்
categories:
  - நெட்
tags:
  - NoTags
date: 2020-02-21 07:27:19
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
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

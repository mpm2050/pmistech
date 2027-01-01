---
url: jquery-p1-0012
title: jQuery
chapters:
  - jQuery
subtitle: JTABLE click event
description: In this post We know about **JTABLE click event**
categories:
  - நெட்
tags:
  - NoTags
companies: []
date: 2007-09-06 18:00:00
lastmod: 2007-09-06 18:00:00
bannerinline: ''
fmContentType: ThingBig_Content_TypeV2
draft: true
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

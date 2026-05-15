<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default2.aspx.cs" Inherits="Default2" %>
   <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  
      <!--
        This carousel example is created with jQuery and the carouFredSel-plugin.
        http://jquery.com
        http://caroufredsel.frebsite.nl
    -->
    <meta http-equiv="content-type" content="text/html;charset=iso-8859-1" />
    <meta name="description" value="A responsive, full window width image slider, resizing a fixed number of visible images and auto-adjusting the height of the images and the carousel itself. Resize your browser and watch the carousel adapt to its new size." />
    <meta name="keywords" value="responsive, slider, carousel, example, height, width" />
    <title></title>
    <script src="http://code.jquery.com/jquery-1.8.2.min.js" type="text/javascript"></script>
    <script src="jquery.carouFredSel-6.0.4-packed.js" type="text/javascript"></script>
    <script type="text/javascript">
			$(function() {

				//	create carousel
				$('#carousel').carouFredSel({
					responsive: true,
					items: {
						width: 200,
						height: '60%',
						visible: 5
					},
					auto: {
						items: 1
					},
					prev: '#prev',
					next: '#next'
				});

				//	re-position the carousel, vertically centered
				var $elems = $('#wrapper, #prev, #next'),
					$image = $('#carousel img:first')

				$(window).bind( 'resize.example', function() {
					var height = $image.outerHeight( true );

					$elems
						.height( height )
						.css( 'marginTop', -( height/2 ) );

				}).trigger( 'resize.example' );

			});
    </script>
    <style type="text/css">
        html, body {
            height: 100%;
            padding: 0;
            margin: 0;
        }

        body {
            min-height: 300px;
            position: relative;
        }

            body h3 {
                font-family: Arial, Geneva, SunSans-Regular, sans-serif;
                font-size: 20px;
                text-align: center;
                color: #999;
                margin: 0;
                padding-top: 20px;
            }

            body * {
                font-family: Arial, Geneva, SunSans-Regular, sans-serif;
                font-size: 14px;
                color: #333;
                line-height: 22px;
            }

        #wrapper, #prev, #next {
            border-top: 1px solid #999;
            border-bottom: 1px solid #999;
            height: 170px;
            position: absolute;
            top: 20%;
            margin-top: -85px;
        }

        #wrapper {
            width: 90%;
            left: 5%;
            overflow: hidden;
            box-shadow: 0 0 10px #ccc;
        }

        #carousel img {
            margin: 10px 5px;
            border: none;
            display: block;
            float: left;
        }

        #prev, #next {
            background: center center no-repeat #ccc;
            width: 5%;
        }

            #prev:hover, #next:hover {
                background-color: #bbb;
            }

        #prev {
            background-image: url(image/img/gui-prev.png );
            left: 0;
        }

        #next {
            background-image: url( image/img/gui-next.png );
            right: 0;
        }

        #donate-spacer {
            height: 100%;
            margin-bottom: -70px;
        }

        #donate {
            border-top: 1px solid #999;
            width: 750px;
            padding: 50px 75px;
            margin: 0 auto;
            overflow: hidden;
        }

            #donate p, #donate form {
                margin: 0;
                float: left;
            }

            #donate p {
                width: 650px;
            }

            #donate form {
                width: 100px;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
      <h3>Popular TV Shows</h3>
    <div id="wrapper">
        <div id="carousel">
            <img src="image/img/dakar-1.jpg" alt="dakar-1" width="250" height="150" />
            <img src="image/img/dakar-2.jpg" alt="dakar-2" width="250" height="150" />
            <img src="image/img/dakar-4.jpg" alt="dakar-4" width="250" height="150" />
            <img src="image/img/dakar-5.jpg" alt="dakar-5" width="250" height="150" />
            <img src="image/img/dakar-7.jpg" alt="dakar-7" width="250" height="150" />
            <img src="image/img/dakar-8.jpg" alt="dakar-8" width="250" height="150" />
            <img src="image/img/dakar-9.jpg" alt="dakar-9" width="250" height="150" />
            <img src="image/img/dakar-10.jpg" alt="dakar-10" width="250" height="150" />
            <img src="image/img/dakar-11.jpg" alt="dakar-11" width="250" height="150" />
            <img src="image/img/dakar-13.jpg" alt="dakar-13" width="250" height="150" />
            <img src="image/img/dakar-14.jpg" alt="dakar-14" width="250" height="150" />
        </div>
    </div>
    <a id="prev" href="#"></a>
    <a id="next" href="#"></a>

<br /><br>

    </form>
</body>
</html>

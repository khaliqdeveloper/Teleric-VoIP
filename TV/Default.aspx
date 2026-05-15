<%@ Page Title="" Language="C#" MasterPageFile="~/TV/MasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
   <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
      <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Oswald" media="screen"/>
 
    <style>
   

  

   
    /* Styles for buttons container */
   

    /* Facebook */
    .fb-icon-bg {
    background: #354f88;
    height: 37px;
    margin: 0 0 -37px 0;
    width: 41px;
    }

    .fb-icon-bg:after {
    content: url(https://dl.dropboxusercontent.com/u/54149043/CssDeck/fb-icon.png);
    display: block;
    padding: 9px 10px 5px 15px;
    }

    .fb-bg {
    background: #3b5998;
    display: block;
    height: 37px;
    margin: 0 0 30px 41px;
    width: 166px;
    }

    .fb-bg:after {
    color: #fff;
    content: "sign in with facebook";
    font-family: 'Oswald', sans-serif;
    height: 37px;
    left: 8%;
    position: relative;
    text-transform: uppercase;
    top: 22%;
    width: 41px;
    }

    .fb-bg:hover{
    cursor: pointer;
    }

    .fb-bg:active{
    background: #354f88;
    }

    /* Twitter */
    .twi-icon-bg:after {
    content: url(https://dl.dropboxusercontent.com/u/54149043/CssDeck/twi-icon.png);
    display: block;
    padding: 11px 10px 6px 11px;
    }

    .twi-icon-bg {
    background: #40a2d1;
    height: 37px;
    margin: 0 0 -37px 0;
    width: 41px;
    }

    .twi-bg {
    background: #45b0e3;
    height: 37px;
    margin: 0 0 30px 41px;
    width: 166px;
    }

    .twi-bg:after {
    color: #fff;
    content: "sign in with twitter";
    font-family: 'Oswald', sans-serif;
    height: 37px;
    left: 11%;
    position: relative;
    text-transform: uppercase;
    top: 22%;
    width: 41px;
    }

    .twi-bg:hover {
    cursor: pointer;
    }

    .twi-bg:active {
    background: #40a2d1;
    }

    /* Google+ */
    .g-icon-bg:after {
    content: url(https://dl.dropboxusercontent.com/u/54149043/CssDeck/g-icon.png);
    display: block;
    padding: 11px 10px 6px 13px;
    }

    .g-icon-bg {
    background: #ce3e26;
    height: 37px;
    margin: 0 0 -37px 0;
    width: 41px;
    }

    .g-bg {
    background: #de4c34;
    height: 37px;
    margin-left: 41px;
    width: 166px;
    }

    .g-bg:after {
    color: #fff;
    content: "sign in with google+";
    font-family: 'Oswald', sans-serif;
    height: 37px;
    left: 10%;
    position: relative;
    text-transform: uppercase;
    top: 22%;
    width: 41px;
    }

    .g-bg:hover {
    cursor: pointer;
    }

    .g-bg:active {
    background: #ce3e26;
    }</style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
         <div class="content">
        &nbsp;<!-- banner starts --><section id="slider" class="slider">
            <div class="item">
                <div class="image-caption hidden-xs">
                    <div class="container">
                        <div class="row">
                            <div class="col-sm-12 col-md-3 col-lg-9">
                                
                               <h1 class="slider-heading "> TV on Fiber</h1>
                                <hr/>
                                <p class="boss-slider-info wow fadeInUp">
                                   With Fiber Technology- the TV signals coming to your home are so clear it looks like a window 
                                    
                                    </p>
                                <h2 class="slider-heading ">  (Who can beat it)</h2>
                                      <p class="boss-slider-info wow fadeInUp">
                                 Watch fiber TV on Any device Any where Any time in your home
                                
                                    
                                    </p>
                            
                                
                            </div>
                        </div>
                    </div>
                </div>
                <br />
				<br />
&nbsp;</div>
            </section></div>
        <section id="about_what_we_do" class="about_what_we_do about_what_we_do_border pad_btm0">
                <div class="container">
                     <div class="services-text text-left">
                                <h2 class="sub-heading">\</h2>
								<p class="sub-heading">&nbsp;</p>
								<p class="sub-heading">&nbsp;</p>
								<h2 class="sub-heading">Popular Shows</h2>
         <%--<table style="border-style: none; border-color: inherit; border-width: 1px; width: 800px; height: 262px; ">
<tr>
<td><img alt="" src="image/img/dakar-1.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-1.jpg)" /></td>
<td><img alt="" src="image/img/dakar-2.jpg"    width="154" height="116" onclick="window.open('image/img/dakar-2.jpg')" /></td>
<td><img alt="" src="image/img/dakar-3.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-3jpg')" /></td>
<td><img alt="" src="image/img/dakar-4.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-4.jpg')" /></td>
<td><img alt="" src="image/img/dakar-5.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-5.jpg')" /></td>
<td><img alt="" src="image/img/dakar-6.jpg"    width="154" height="116" onclick="window.open('image/img/dakar-6.jpg')" /></td>
<td><img alt="" src="image/img/dakar-7.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-7.jpg')" /></td>
<td><img alt="" src="image/img/dakar-8.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-8.jpg')" /></td>

</tr></table>--%>
                          <h2 class="sub-heading">Popular Movies</h2>
  <%--<table style="border-style: none; border-color: inherit; border-width: 1px; width: 800px; height: 262px; ">
<tr>
<td><img alt="" src="image/img/dakar-1.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-1.jpg)" /></td>
<td><img alt="" src="image/img/dakar-2.jpg"    width="154" height="116" onclick="window.open('image/img/dakar-2.jpg')" /></td>
<td><img alt="" src="image/img/dakar-3.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-3jpg')" /></td>
<td><img alt="" src="image/img/dakar-4.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-4.jpg')" /></td>
<td><img alt="" src="image/img/dakar-5.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-5.jpg')" /></td>
<td><img alt="" src="image/img/dakar-6.jpg"    width="154" height="116" onclick="window.open('image/img/dakar-6.jpg')" /></td>
<td><img alt="" src="image/img/dakar-7.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-7.jpg')" /></td>
<td><img alt="" src="image/img/dakar-8.jpg"   width="154" height="116" onclick="window.open('image/img/dakar-8.jpg')" /></td>

</tr></table>--%></div></div>

                    <div class="what_we_do_points">
                        <div class="row">
                            <div class="col-xs-12 col-sm-offset-1 col-sm-10 col-md-offset-2 col-md-6 col-lg-offset-3 col-lg-6 text-center">
                                <div class="plan-text wow fadeInUp">
                                    <h6>TELERIC</h6>
                                    <h2>Fiber TV on your phone / Tablet  </h2>
                                    <hr class="hr-bg bg3"/>

                                </div>
                            </div>
                        </div>
                        <div class="row speed">
                            <div class="col-xs-12 col-sm-6 col-md-5 col-lg-5 col-md-offset-1 ">
                                <div class="creative_design text-center">
                                   <img class="img-responsive " src="Images/cellphone-tablet.jpg" alt="ewbdesign-image" />
                                </div>
                            </div>
                            <div class="col-xs-12 col-sm-6 col-md-5 col-lg-5 ">
                                <div class="creative_design text-center">
                                    <div class="fb-icon-bg"></div>
                                <div class="fb-bg"></div>
                                <div class="twi-icon-bg"></div>
                                <div class="twi-bg"></div>
                                <div class="g-icon-bg"></div>
                                <div class="g-bg"></div>
                                      <br /><br /><br /><br /><br /><br />
                                </div>
                              
                            </div>

                        </div>
                    </div>
               
            </section>
      
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="WhyspeedMatters.aspx.cs" Inherits="WhyspeedMatters" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
     <style>
                .speed img {
                    margin: 0 auto;
                }

                .speed h1 {
                    letter-spacing: 0 !important;
                }

                .about_what_we_do.about_what_we_do_border .what_we_do_points .speed .creative_design {
                    padding: 20px 20px 20px;
                }

                .pad_btm0 {
                    padding-bottom: 0 !important;
                }
            </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
      <div class="content">
        <!-- banner starts -->
    <%--    <section id="banner" class="banner">
            <div class="layer">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12  text-center">
                            <div class="blog-text">
                                <h1 class="banner_heading">Why Speed Matters </h1>

                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>--%>

             <section id="about_what_we_do" class="about_what_we_do about_what_we_do_border pad_btm0">
                <div class="container">
                    <div class="what_we_do_points">
                        <div class="row">
                            <div class="col-xs-12 col-sm-offset-1 col-sm-10 col-md-offset-2 col-md-8 col-lg-offset-3 col-lg-6 text-center">
                                <div class="plan-text wow fadeInUp">
                                    <h6>TELERIC</h6>
                                    <h1>Why Speed Matters</h1>
                                    <hr class="hr-bg bg3">

                                </div>
                            </div>
                        </div>
                        <div class="row speed">
                            <div class="col-xs-12 col-sm-6 col-md-5 col-lg-5 col-md-offset-1 fadeInLeft wow" data-wow-duration="1s" style="visibility: visible; animation-duration: 1s; animation-name: fadeInLeft;">
                                <div class="creative_design text-center">
                                <%--    <a href="#"><i class="dripicons-media-play"></i></a>--%>
                                    <h1 class="services-heading">Speed Matters</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>We need high speed networks to obtain the full benefits of the information and technology revolution. Internet applications -- such as medical monitoring that allows a doctor to screen a patient at home or distance learning that permits a student to participate in classroom discussion with two-way video connection or "smart grid" monitoring of electrical usage to conserve energy and reduce utility bills – all require high-capacity two-way networks. Yet, the United States ranks 15th in the world in Internet speeds. </p>

                                    <h1 class="services-heading">Health Care</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p> The potential for using high speed Internet technology to help expand access and quality of health care in the United States is enormous. The use of advanced communications technology to transmit medical data and imaging in real-time, while linking patients to provide direct consultation, removes geographical barriers and allows people to receive the medical care they need when and where it’s needed. In the face of rising medical costs and increasing gaps in insurance coverage, the cost-cutting efficiencies of telemedicine – the delivery of quality health-related services and information using telecommunications technologies - are more valuable than ever. Universal high speed Internet access would help bring the prospect of affordable and quality health care for all Americans closer to reality.</p>
                                      <h1 class="services-heading">Distance Learning</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>Distance learning allows adults to gain vital skills training to secure employment and move beyond entry-level jobs with flexibility, whether it be through getting a college degree online or completing an online worker training program. Busy people pressed for time and money to learn online at their own place and for less money than they would typically spend on an in-person course. Distance learning allows industry specialists in remote areas to impart their knowledge to wider audiences through two-way video conferencing. Over half of students in U.S. colleges and universities live off campus, as do the vast majority of students in secondary and continuing education programs. Connecting these millions of Americans to powerful new online educational and training applications requires a commitment to universally accessible broadband. </p>
                                      <h1 class="services-heading"> Senior Citizens</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>High speed Internet can help senior citizens live independently, improve their quality of life, increase participation in economic and civic life and reduce costs of medical care. High speed broadband also enables elderly people to share their knowledge through new, influential media and to stay in touch with loved ones. These benefits can only be realized if high speed Internet is available and accessible to everyone. </p>
                                     <h1 class="services-heading">E-Government & Civic Participation</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>High speed Internet allows citizens to participate in civic life more fully and interact with government agencies with greater ease. E-Government solutions can make navigating government services more efficient, improve the quality of services, and increase transparency. Although e-government does not replace the quality of services delivered in-person by skilled government employees, especially to vulnerable populations, high speed Internet enhances public employees’ abilities to supplement these services in important ways. As federal, state, and local governments increasingly rely on the Internet to provide information, forms, and services for various government programs, the need for universal, affordable access grows. And with civic participation only a click away, high speed Internet can lower the barrier between citizens and their elected representatives. The capabilities of high speed Internet to aid in everything from simplifying interactions with public agencies to expanding the possibilities of a participatory democracy are endless.</p>
                                    <h1 class="services-heading">  LibrarieLibraries</h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>When libraries are connected to high speed Internet, the neighboring community benefits. Public libraries serve as critical gateways to information outside one’s own community, and in the Information Age this role has become even more important. Libraries give people without home computers free access to the Internet, helping America close the digital divide. As reliance upon public libraries to provide broadband telecommunications services for their community increases, it becomes essential to have universal high speed connectivity in libraries across the country.</p>


                                   
                                      <h1 class="services-heading"> Digital Literacy</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>Having the skills to use a computer and navigate the Internet – often referred to as “digital literacy” – allows people to benefit more fully from high speed Internet. Digitally literate Americans are more attractive to prospective employers, and businesses comfortable with digital technology are more economically competitive. Tech-savvy students use high speed Internet to improve their academic performance and prepare for future jobs. Broadband enables people familiar with teleconferencing and online social networks to strengthen their ties with faraway friends and family. Fundamentally, high speed Internet is a tool with endless potential, and only the digitally literate have the skills to harness it effectively.</p>
                                      
                                </div>
                                <br />
                            </div>
                            <div class="col-xs-12 col-sm-6 col-md-5 col-lg-5 fadeInRight wow" data-wow-duration="1s" style="visibility: visible; animation-duration: 1s; animation-name: fadeInRight;">
                                <div class="creative_design text-center">
                                 <%--   <a href="#"><i class="dripicons-music"></i></a>--%>
                                    <h1 class="services-heading">Economic Growth & Quality Jobs</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>Expanded access to high speed Internet generates major economic growth and rapid job creation. High speed connections accelerate business development by providing new opportunities for innovation, expansion, and e-commerce. Connected communities create wealth and opportunity by attracting businesses that want to locate in areas with a strong broadband presence.In the new global economy, access to broadband has become an essential to individual and community economic prosperity as electricity and roads. From rural to urban areas and everywhere in between, all people stand to benefit economically from a national high speed Internet network.</p>
                                       <h1 class="services-heading">K-12 Education</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>High speed Internet enhances every level of education from kindergarden through high school to college, college to graduate school. Advances in information and communications technology means that education is no longer confined to the classroom. New broadband-enabled educational tools allow for remote collaboration among fellow students on projects, videoconferences with teachers and real-time video exploration of faraway areas. The educational advantage possible with high speed Internet has become indispensable to students preparing to enter the 21st Century workforce. Those students with limited or no access in their formative elementary school years are falling behind. Computer skills must go beyond technical competency, to include higher-level skills such as critical thinking and problem solving as well as the creative use of technology. The earlier every student in America is connected to high speed Internet, the brighter our country’s future will be.</p>
                                       <h1 class="services-heading">Rural Communities</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>High speed Internet breaks down the barriers of distance and time, allowing residents of rural areas to participate in economic and civic life far beyond their geographic region. Communications made possible by broadband technology eliminates the logistical constraints of regionally-based business models, allowing businesses in isolated areas to compete with their big-city counterparts. Ultimately, the numerous economic and social advantages enabled by the availability of high speed Internet in rural areas benefits the entire country.  </p>
                                    <h1 class="services-heading"> Bridging the Digital Divide</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>When underserved communities gain access to high speed Internet, all Americans benefit. Whether they reside in remote rural communities, low-income urban neighbourhoods, or anywhere in between, it is in the nation’s interest to make sure that these disconnected communities are not left in the slow lane. High speed Internet access has become vital to the success of individuals and communities. Our nation’s commitment to equal economic opportunity, educational advancement, and democratic participation can only thrive if everyone has equivalent access to these critical communications networks. As important as it is to our country to ensure access to what we think of as more traditional resources or services for all citizens, closing the digital divide in America strengthens the entire country economically and socially.</p>
                                     <h1 class="services-heading"> Energy & Environment</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>Making affordable high speed Internet accessible to everyone creates many solutions to America’s growing energy problems. Broadband reduces our carbon footprint while promising substantial economic pay-offs. By including universally accessible, high speed Internet as an essential part of our energy plan, the United States can build a green economy, greatly reduce energy use and greenhouse gas emissions, and spur economic growth by creating new environmental jobs.</p>

                                      <h1 class="services-heading">Enabling People with Disablities </h1>
                                    <hr class="home2-hr">
                                   <%-- <div class="clearfix"></div>--%>
                                  <%--  <iframe width="80%" height="180" src="https://www.youtube.com/embed/05TA9jNnCdU" frameborder="0" allowfullscreen></iframe>--%>
                                    <p>High speed Internet empowers people with disabilities to become more independent. An Internet connection with enough speed to allow two-way voice, data, and video transfer can remove barriers that keep people with disabilities from participating in everyday activities such as employment, education, civic responsibilities and social connection. According to the 2008 U.S. Census, 50 million Americans have some kind of disability. Not only does this substantial segment of our population stand to benefit greatly from universally accessible broadband, but we all benefit from the increased participation when more people are broadband users.</p>
                                  
                                     <h1 class="services-heading">Public Safety</h1>
                                    <hr class="home2-hr">
                                  <%--  <img class="img-responsive " src="images/attachments/5.png" alt="ewbdesign-image" width="230">--%>
                                    <p>The application of high speed Internet technology to public safety initiatives – ranging from emergency services to homeland security – can save countless lives by improving on current responder-to-responder voice networks. Broadband networks enable police, fire and emergency medical personnel to react to crises more quickly while facilitating cooperation between multiple safety agencies. Advanced two-way, public networks allow safety officers to quickly access online resources, connect to network-enabled devices, and rapidly transfer critical video and data files during crisis situations. High speed Internet also promises to improve victim-to-responder communications by enabling digital transmissions to and from the broadband-enabled public, like detailed public safety announcements sent over broadband networks.</p>
                                  
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </section>

            <%-- <section id="about_what_we_do" class="about_what_we_do">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 text-center">
                            <div class="about_what_we_do-text fadeInDown wow" data-wow-duration="1s">
                             <%--   <h6>Support</h6>
                                <h1>Speed Matters </h1>
                                <hr class="hr-bg bg3">
                                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block"> We need high speed networks to obtain the full benefits of the information and technology revolution. Internet applications -- such as medical monitoring that allows a doctor to screen a patient at home or distance learning that permits a student to participate in classroom discussion with two-way video connection or "smart grid" monitoring of electrical usage to conserve energy and reduce utility bills – all require high-capacity two-way networks. Yet, the United States ranks 15th in the world in Internet speeds.</p>
                                
                                    <h1>  Economic Growth & Quality Jobs</h1>
                                   <hr class="hr-bg bg3">
                                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">Expanded access to high speed Internet generates major economic growth and rapid job creation. High speed connections accelerate business development by providing new opportunities for innovation, expansion, and e-commerce. Connected communities create wealth and opportunity by attracting businesses that want to locate in areas with a strong broadband presence.In the new global economy, access to broadband has become an essential to individual and community economic prosperity as electricity and roads. From rural to urban areas and everywhere in between, all people stand to benefit economically from a national high speed Internet network.</p>  
                                
                                      <h1>Health Care</h1>
                                  <hr class="hr-bg bg3">
    <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">  The potential for using high speed Internet technology to help expand access and quality of health care in the United States is enormous. The use of advanced communications technology to transmit medical data and imaging in real-time, while linking patients to provide direct consultation, removes geographical barriers and allows people to receive the medical care they need when and where it’s needed. In the face of rising medical costs and increasing gaps in insurance coverage, the cost-cutting efficiencies of telemedicine – the delivery of quality health-related services and information using telecommunications technologies - are more valuable than ever. Universal high speed Internet access would help bring the prospect of affordable and quality health care for all Americans closer to reality.</p> 
                                

                                  <h1> K-12 Education</h1>
                                  <hr class="hr-bg bg3">
    <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">High speed Internet enhances every level of education from kindergarden through high school to college, college to graduate school. Advances in information and communications technology means that education is no longer confined to the classroom. New broadband-enabled educational tools allow for remote collaboration among fellow students on projects, videoconferences with teachers and real-time video exploration of faraway areas. The educational advantage possible with high speed Internet has become indispensable to students preparing to enter the 21st Century workforce. Those students with limited or no access in their formative elementary school years are falling behind. Computer skills must go beyond technical competency, to include higher-level skills such as critical thinking and problem solving as well as the creative use of technology. The earlier every student in America is connected to high speed Internet, the brighter our country’s future will be.</p> 

                             <h1>Distance Learning</h1>
                                  <hr class="hr-bg bg3">
    <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">Distance learning allows adults to gain vital skills training to secure employment and move beyond entry-level jobs with flexibility, whether it be through getting a college degree online or completing an online worker training program. Busy people pressed for time and money to learn online at their own place and for less money than they would typically spend on an in-person course. Distance learning allows industry specialists in remote areas to impart their knowledge to wider audiences through two-way video conferencing. Over half of students in U.S. colleges and universities live off campus, as do the vast majority of students in secondary and continuing education programs. Connecting these millions of Americans to powerful new online educational and training applications requires a commitment to universally accessible broadband. </p>

                                    <h1>Rural Communities</h1>
                                  <hr class="hr-bg bg3">
    <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">High speed Internet breaks down the barriers of distance and time, allowing residents of rural areas to participate in economic and civic life far beyond their geographic region. Communications made possible by broadband technology eliminates the logistical constraints of regionally-based business models, allowing businesses in isolated areas to compete with their big-city counterparts. Ultimately, the numerous economic and social advantages enabled by the availability of high speed Internet in rural areas benefits the entire country.  </p>

                                 <h1> Senior Citizens</h1>
                                  <hr class="hr-bg bg3">
    <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">High speed Internet can help senior citizens live independently, improve their quality of life, increase participation in economic and civic life and reduce costs of medical care. High speed broadband also enables elderly people to share their knowledge through new, influential media and to stay in touch with loved ones. These benefits can only be realized if high speed Internet is available and accessible to everyone. </p>
                                 
                                 <h1> Bridging the Digital Divide</h1>
                                  <hr class="hr-bg bg3">
               <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">When underserved communities gain access to high speed Internet, all Americans benefit. Whether they reside in remote rural communities, low-income urban neighbourhoods, or anywhere in between, it is in the nation’s interest to make sure that these disconnected communities are not left in the slow lane. High speed Internet access has become vital to the success of individuals and communities. Our nation’s commitment to equal economic opportunity, educational advancement, and democratic participation can only thrive if everyone has equivalent access to these critical communications networks. As important as it is to our country to ensure access to what we think of as more traditional resources or services for all citizens, closing the digital divide in America strengthens the entire country economically and socially.</p>
                            
                                <h1>Energy & Environment</h1>
                                  <hr class="hr-bg bg3">
                           <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">Making affordable high speed Internet accessible to everyone creates many solutions to America’s growing energy problems. Broadband reduces our carbon footprint while promising substantial economic pay-offs. By including universally accessible, high speed Internet as an essential part of our energy plan, the United States can build a green economy, greatly reduce energy use and greenhouse gas emissions, and spur economic growth by creating new environmental jobs.</p>

                                <h1>E-Government & Civic Participation</h1>
                                  <hr class="hr-bg bg3">
           <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">High speed Internet allows citizens to participate in civic life more fully and interact with government agencies with greater ease. E-Government solutions can make navigating government services more efficient, improve the quality of services, and increase transparency. Although e-government does not replace the quality of services delivered in-person by skilled government employees, especially to vulnerable populations, high speed Internet enhances public employees’ abilities to supplement these services in important ways. As federal, state, and local governments increasingly rely on the Internet to provide information, forms, and services for various government programs, the need for universal, affordable access grows. And with civic participation only a click away, high speed Internet can lower the barrier between citizens and their elected representatives. The capabilities of high speed Internet to aid in everything from simplifying interactions with public agencies to expanding the possibilities of a participatory democracy are endless.</p>

                        <h1>  Public Safety</h1>
                                  <hr class="hr-bg bg3">
                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">The application of high speed Internet technology to public safety initiatives – ranging from emergency services to homeland security – can save countless lives by improving on current responder-to-responder voice networks. Broadband networks enable police, fire and emergency medical personnel to react to crises more quickly while facilitating cooperation between multiple safety agencies. Advanced two-way, public networks allow safety officers to quickly access online resources, connect to network-enabled devices, and rapidly transfer critical video and data files during crisis situations. High speed Internet also promises to improve victim-to-responder communications by enabling digital transmissions to and from the broadband-enabled public, like detailed public safety announcements sent over broadband networks. Expanding affordable broadband will let more people reach the help they require, and allow safety workers to provide emergency services of a higher caliber in less time.</p>

  <h1>Enabling People with Disablities</h1>
                                  <hr class="hr-bg bg3">
                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">High speed Internet empowers people with disabilities to become more independent. An Internet connection with enough speed to allow two-way voice, data, and video transfer can remove barriers that keep people with disabilities from participating in everyday activities such as employment, education, civic responsibilities and social connection. According to the 2008 U.S. Census, 50 million Americans have some kind of disability. Not only does this substantial segment of our population stand to benefit greatly from universally accessible broadband, but we all benefit from the increased participation when more people are broadband users.</p>
   
                            <h1> LibrarieLibraries</h1>
                                  <hr class="hr-bg bg3">
                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">When libraries are connected to high speed Internet, the neighboring community benefits. Public libraries serve as critical gateways to information outside one’s own community, and in the Information Age this role has become even more important. Libraries give people without home computers free access to the Internet, helping America close the digital divide. As reliance upon public libraries to provide broadband telecommunications services for their community increases, it becomes essential to have universal high speed connectivity in libraries across the country.</p>
                                

   <h1>  Digital Literacy</h1>
                                  <hr class="hr-bg bg3">
                <p class="col-xs-12 col-sm-12 col-md-7 col-lg-6 no-padding float-none center-block">Having the skills to use a computer and navigate the Internet – often referred to as “digital literacy” – allows people to benefit more fully from high speed Internet. Digitally literate Americans are more attractive to prospective employers, and businesses comfortable with digital technology are more economically competitive. Tech-savvy students use high speed Internet to improve their academic performance and prepare for future jobs. Broadband enables people familiar with teleconferencing and online social networks to strengthen their ties with faraway friends and family. Fundamentally, high speed Internet is a tool with endless potential, and only the digitally literate have the skills to harness it effectively.</p>
                                


                             
                 </div>
                </div>
              </div>
          </div>
               </section>--%>




</div>
</asp:Content>


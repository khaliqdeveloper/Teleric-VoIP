<%@ Page Language="C#" MasterPageFile="~/NewTheme.master" AutoEventWireup="true" CodeFile="Downloads.aspx.cs" Inherits="Index" %>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="Server">
    <title>Index</title>
    <style>
        .col-sm-6.no_padding {
    width: 100%;
    margin: 1%;
}
        .download .downloadlinks div {
    width: 100%;
    float: left;
    border-bottom: #ccc 1px solid;
}
        .download .downloadlinks label {
    padding: 10px;
    border: none;
    width: 75%;
    float: left;
}
    .download .downloadlinks label:hover{
        border:none;
        
    }
       .download .callout {
    float: left;
    width: 100%;
}
        .download .content{padding:0}
        .download .downloadlinks a {
    cursor: pointer;
    float: right;
    line-height: 44px;
        padding: 0 10px;
}
        .download .downloadlinks {
    float: left;
    width: 100%;
    border-left: 1px solid #ccc;
    border-right: 1px solid #ccc;
    border-top: 1px solid #ccc;
}
    </style>
    <!-- PAGE LEVEL SCRIPTS -->
    <link href="assets/css/header-1.css" rel="stylesheet" type="text/css" />
    <link href="assets/css/color_scheme/green.css" rel="stylesheet" type="text/css" id="color_scheme" />
    <link rel="stylesheet" type="text/css" href="regrow-trees.com/css_root/flaticon.css" />
        <!-- JQUERY SCRIPTS -->
    <script src="Scripts/jquery-3.0.0.js"></script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="body" runat="Server">
<div class="download">

    <section class="page-header">
			<div class="container">

				<h1>Downloads</h1>

			

			</div>
		</section>
		<!-- /PAGE HEADER -->

		<!-- -->
		<section class="content">
			<div class="container">

				<div class="row">

					<!-- LEFT COLUMNS -->
					<div class="col-md-9">

						<p class="lead">This page makes available downlodable documents and videos.</p>

						<!-- TOGGLES -->
						<div class="toggle toggle-transparent toggle-bordered-full mt-60 downloadlinks">

							<div>
								<label>1. Elevator pitch - Future pdf</label><a href="/Documents/20.01.09 Teleric Pitch v0.4.pdf" target="_blank">Download</a>
							</div>

							<div>
								<label>2. Elevator Pitch - Video</label>
							</div>
							<div>
								<label>3. Technology pdf</label>
							</div>

							<div>
								<label>4. Technology video</label>
							</div>

							<div>
								<label>5. Competition from 5G pdf</label>
							</div>

							<div>
								<label>6. Competition from 5G video</label>
							</div>

							<div>
								<label>7. Business Plan pdf</label>
							</div>

							<div>
								<label>8. Execution Plan pdf</label>
							</div>

							<div>
								<label>9. Financial Plan</label>
							</div>

							</div>

						<div class="callout alert alert-border mt-60 mb-60">

							<div class="row">

								<div class="col-md-9 col-sm-12">
									<!-- left text -->
									<h4>Call now at <strong>Call Us: 630-382-8601</strong></h4>
									<p class="font-lato fs-17">
										We truly care about our customers and our product.
									</p>
								</div><!-- /left text -->


								<div class="col-md-3 col-sm-12 text-right">
									<!-- right btn -->
									<a href="custompackage.aspx" rel="nofollow" target="_blank"
										class="btn btn-default btn-lg btn-round">PURCHASE
										NOW</a>
								</div><!-- /right btn -->

							</div>

						</div>
					

					</div>
					

				</div>

			</div>
		</section>
		<!-- / -->



</div>
</asp:Content>



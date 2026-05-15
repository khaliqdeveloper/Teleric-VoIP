<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" ClientIDMode="Static" AutoEventWireup="true" CodeFile="custompackage.aspx.cs" Inherits="AllDeals" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <style>
        .del {
            text-decoration: none;
        }

        .id {
            text-decoration: none;
        }

        .price {
            text-decoration: none;
        }

        .type {
            text-decoration: none;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div class="content">
        <div class="container">
            <ol class="breadcrumb">
                <li><a href="Default.aspx">Home</a></li>
                <li>Create your own package</li>
            </ol>
        </div>
        <asp:HiddenField ID="hdnPkgId" Value="" runat="server" />
        <asp:HiddenField ID="hdnAmount" Value="" runat="server" />
        <!-- banner ends -->
        <main class="main">
            <!-- what we do -->
            <section id="about_what_we_do" class="about_what_we_do prdt">
                <div class="container">
                    <div class="row">
                        <div class="col-xs-12 col-sm-12 col-md-12 col-lg-12 text-center">
                            <div class="about_what_we_do-text fadeInDown wow" data-wow-duration="1s">
                                <h1>Create your own package</h1>
                                <hr class="hr-bg bg3"/>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
            <section class="container">
                <div class="row">
                    <div class="col-md-6">
                        <div id="dvPackage" runat="server" style="border: 1px solid #eee; border-radius: 5px; background-color: #f8f8f8; padding: 10px;">
                           </div>
                    </div>
                    <div class="col-md-6">
                        <div style="border: 1px solid #eee; border-radius: 5px; background-color: #f8f8f8; padding: 10px;">
                            <h4>Your Selected Packages</h4>
                            <div id="dvSelected" runat="server">
                                <table id="tblSelectPackage" class="table table-responsive table-bordered">
                                    <thead>
                                        <tr>
                                            <%--<th>ID</th>--%>
                                            <th>Package Type</th>
                                            <th>Package Name</th>
                                            <th>Price</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody></tbody>
                                    <tfoot>
                                        <tr>
                                            <td colspan="2" align="right">
                                                <h4>Total Amount:</h4>
                                            </td>
                                            <td align="right">
                                                <h4>$ <span id="spTotAmount">0.00</span></h4>
                                            </td>
                                            <td></td>
                                        </tr>
                                    </tfoot>
                                </table>
                                <div class="pull-right" style="margin-top: 20px;" id="dvAddtoCart">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="clearfix"></div>
                </div>
            </section>
        </main>
    </div>
    <script src="js/jquery.min.js"></script>
    <script type="text/javascript">
        $(function () {
            $('input[type=radio]').click(function () {
                var Package = this.value;
                var lstPackage = Package.split("~");
                FindTableValue(lstPackage[1]);
                var tot = $("#spTotAmount").html();
                tot = parseInt(tot) + parseInt(lstPackage[3]);
                var value = tot.toLocaleString(undefined, { minimumFractionDigits: 2 });
                $("#spTotAmount").html(value);

                var id = $("#<%=hdnPkgId.ClientID %>").val();
                if (id != "") {
                    id = id + "," + lstPackage[0];
                    $("#<%=hdnPkgId.ClientID %>").val(id);
                }
                else {
                    $("#<%=hdnPkgId.ClientID %>").val(lstPackage[0]);
                }
                //var tblContent = "<tr><td class=\"id\">" + lstPackage[0] + "</td><td class=\"type\">" + lstPackage[1] + "</td><td>" + lstPackage[2] + "</td><td  align='right'>$ <span class=\"price\">" + lstPackage[3] + "</span></td><td><a href=\"#\" class=\"del\"><i class=\"glyphicon glyphicon-trash\"></i></a></td></tr>";
                var tblContent = "<tr><td class=\"id\">" + lstPackage[0] + "</td><td class=\"type\">" + lstPackage[1] + "</td><td>" + lstPackage[2] + "</td><td  align='right'>$ <span class=\"price\">" + lstPackage[3] + "</span></td><td><a href=\"#\" class=\"del\"><i class=\"glyphicon glyphicon-trash\"></i></a></td></tr>";
                $("#tblSelectPackage tbody").append(tblContent);
                var url = "<div class=\"ch_avail_btn\"><a class=\"trigger-iframe\" href=\"CheckAvailability.aspx?cartid=" + $("#<%=hdnPkgId.ClientID %>").val() + "&type=C&url=custompackage.aspx\"><span class=\"btn btn-primary\">Add to Cart</span></a></div>";
                $("#dvAddtoCart").html(url);
                $(".id").hide()

            });
        });
        $(document).on("click", ".del", function () {
            // alert("Delete initiated");
            var $item = $(this).closest("tr").find(".id").text();
            var $type = $(this).closest("tr").find(".type").text();
            var $price = $(this).closest("tr").find(".price").text();
            var id = $("#<%=hdnPkgId.ClientID %>").val();

            var tot = $("#spTotAmount").html();
            tot = parseInt(tot) - parseInt($price);
            var value = tot.toLocaleString(undefined, { minimumFractionDigits: 2 });
            $("#spTotAmount").html(value);
            var idList = id.split(",");
            id = removeValue(idList, $item);
            $("#<%=hdnPkgId.ClientID %>").val(id);
                var url = "<div class=\"ch_avail_btn\"><a class=\"trigger-iframe\" href=\"CheckAvailability.aspx?cartid=" + $("#<%=hdnPkgId.ClientID %>").val() + "&type=C&url=custompackage.aspx\"><span class=\"btn btn-primary\">Add to Cart</span></a></div>";
            $("#dvAddtoCart").html(url);
            $(this).parent().parent().remove();
        });

        function removeValue(list, value) {
            var index = list.indexOf(value);
            if (index >= 0) {
                list.splice(index, 1);
            }
            return list;
        };
        function CheckAvailability() {
            var pkgId = $("#<%=hdnPkgId.ClientID %>").val();
                var url = "";
                location.href = url;
            }
            function FindTableValue(val) {
                // alert(val);
                // alert($("#tblSelectPackage").find(".type").text());
                var flag = false;
                $('#tblSelectPackage tr').each(function (row, tr) {
                    if ($(tr).find('td:eq(1)').text() == val) {
                        //alert("Exist");
                        var $id = $(tr).find('td:eq(0)').text();
                        var $price = $(tr).find('td:eq(3)').text();
                        $price = $price.substring(1, $price.length);
                        // alert($id);
                        // alert($price);
                        var id = $("#<%=hdnPkgId.ClientID %>").val();
                    var idList = id.split(",");
                    id = removeValue(idList, $id);
                    $("#<%=hdnPkgId.ClientID %>").val(id);

                var tot = $("#spTotAmount").html();
                tot = parseInt(tot) - parseInt($price);
                    //  alert(tot);
                var value = tot.toLocaleString(undefined, { minimumFractionDigits: 2 });
                    //  alert(value);
                $("#spTotAmount").html(value);
                $(this).remove();

            }
            });

    }
        $(document).ready(function () {
           
        });
    </script>
</asp:Content>


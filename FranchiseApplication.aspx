<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeFile="FranchiseApplication.aspx.cs" Inherits="FranchiseApplication" %>
 <%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="cc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

   
      <%--<div class="modal-body">
                        <div class="login_sec">--%>
                            <h3>Franchaise Application Form</h3>
                      
                                <div class="form-group">
                                 <%--   <table align="center"><tr><td>
                                        <asp:Label ID="Label1" runat="server" Text="User Name "></asp:Label></td><td> <asp:TextBox ID="TextBox4" runat="server" class="form-control" Width="350px"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender4" runat="server" TargetControlID="TextBox4" WatermarkText="Username"></cc1:TextBoxWatermarkExtender></td></tr>
                                   
                             <tr><td> <asp:Label ID="Label2" runat="server" Text="Password "></asp:Label></td><td>
                             
                                      <asp:TextBox ID="TextBox5" runat="server" class="form-control"></asp:TextBox>
                                    <cc1:TextBoxWatermarkExtender ID="TextBoxWatermarkExtender5" runat="server" TargetControlID="TextBox5" WatermarkText="password"></cc1:TextBoxWatermarkExtender></td></tr>
                              
                                                                               <asp:Button ID="Button2" runat="server" Text="Login"  class="form-control"   />
                                 
                         
                                </table>--%>
                                 <table align="center"> <tr><td ></td><td colspan="2" >  
        <asp:Label ID="lblException" runat="server" ForeColor="#FF3300"></asp:Label>
        </td></tr>
     <tr><td   ><asp:Label ID="Label3" runat="server" Text=" First Name " width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtFirstName" runat="server" Width="250px"  ></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter FirstName" ControlToValidate="txtFirstName" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr>
     <tr><td   ><asp:Label ID="Label4" runat="server" Text="Last Name" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtLastName" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="EnterLastName" ControlToValidate="txtLastName" ValidationGroup="c1"></asp:RequiredFieldValidator></td></tr> 
    <tr><td   ><asp:Label ID="Label5" runat="server" Text="Date of Birth" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtDOB" runat="server" Width="250px" ></asp:TextBox><cc1:CalendarExtender ID="CalendarExtender1" runat="server" TargetControlID="txtDOB"></cc1:CalendarExtender><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Date of Birth" ControlToValidate="txtDOB" ValidationGroup="c1"></asp:RequiredFieldValidator>
    </td></tr>
     <tr><td   ><asp:Label ID="Label6" runat="server" Text="Telephone No" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txttelno" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Telephone No" ControlToValidate="txttelno" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label7" runat="server" Text="Mobile" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtMobile" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Enter Mobile No" ControlToValidate="txtMobile"   ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label8" runat="server" Text="Email Id" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtEmailId" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Enter EmailId" ControlToValidate="txtEmailId" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label9" runat="server" Text="Mailing Address" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtAddress" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Enter Address" ControlToValidate="txtAddress" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label10" runat="server" Text="City" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtCity" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Enter City" ControlToValidate="txtCity" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label11" runat="server" Text="State" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtState" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ErrorMessage="Enter State" ControlToValidate="txtState" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
      <tr><td   ><asp:Label ID="Label12" runat="server" Text="Zipcode" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtZipcode" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ErrorMessage="Enter Zip Code" ControlToValidate="txtZipcode" ValidationGroup="c1"></asp:RequiredFieldValidator>
          </td></tr>
      <tr><td   ><asp:Label ID="Label61" runat="server" Text="List any hobbies, community activities, special interests, or other pertinent information." width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtHobbies" runat="server" Width="250px" TextMode="MultiLine"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label13" runat="server" Text="Educational Profile" width="350px" ></asp:Label></td><td colspan="2" > </td></tr>
     <tr><td   ><asp:Label ID="Label14" runat="server" Text="Name of School " width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSchool" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ErrorMessage="Enter School Name" ControlToValidate="txtSchool" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr> 
    <tr><td   ><asp:Label ID="Label15" runat="server" Text="Name of College" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtCollege" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Enter College" ControlToValidate="txtCollege" ValidationGroup="c1"></asp:RequiredFieldValidator>
        </td></tr>
     <tr><td   ><asp:Label ID="Label16" runat="server" Text="Name of University" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtUniverstiy" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Enter University" ControlToValidate="txtUniverstiy" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label17" runat="server" Text="Qualifications" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtQualifications" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator14" runat="server" ErrorMessage="Enter Qualifications" ControlToValidate="txtQualifications" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label18" runat="server" Text="Technical Qualifications" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtTechnical" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label19" runat="server" Text="Working Profile" width="350px" ></asp:Label></td><td colspan="2" > </td></tr>
     <tr><td   ><asp:Label ID="Label20" runat="server" Text="Comapny Name" width="350px"></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtCompanyName" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Enter Company " ControlToValidate="txtCompanyName" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label21" runat="server" Text="Designation" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtDesignation" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator16" runat="server" ErrorMessage="Enter Designation" ControlToValidate="txtDesignation" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
      <tr><td   ><asp:Label ID="Label22" runat="server" Text="Experience" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtExperience" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator17" runat="server" ErrorMessage="Enter Experience" ControlToValidate="txtExperience" ValidationGroup="c1"></asp:RequiredFieldValidator>
          </td></tr>
     <tr><td   ><asp:Label ID="Label23" runat="server" Text="Current Salary (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSalary" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator18" runat="server" ErrorMessage="Enter Salary" ControlToValidate="txtSalary" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label24" runat="server" Text="Other Income (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtOtherIncome" runat="server" Width="250px"></asp:TextBox></td></tr> 
    <tr><td   ><asp:Label ID="Label25" runat="server" Text="Spouse Details" width="350px" ></asp:Label></td><td colspan="2" > </td></tr>
     <tr><td   ><asp:Label ID="Label26" runat="server" Text="Spouse First Name" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSpouseFN" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label27" runat="server" Text="Spouse Last Name" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSpouseLN" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label28" runat="server" Text="Date of Birth" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSpouseDOB" runat="server" Width="250px"></asp:TextBox><cc1:CalendarExtender ID="CalendarExtender2" runat="server" TargetControlID="txtSpouseDOB"></cc1:CalendarExtender></td></tr>
     <tr><td   ><asp:Label ID="Label29" runat="server" Text="Mobile No" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSpouseMobileno" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label30" runat="server" Text="Email Id" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtSpoueEmailId" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label31" runat="server" Text="Other Details" width="350px" ></asp:Label></td><td colspan="2"  ></td></tr>
 
     <tr><td   ><asp:Label ID="Label32" runat="server" Text="Have you ever been convicted of anything other than minor traffic violations?" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtTrafficViolations" runat="server" Width="250px" TextMode="MultiLine"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator19" runat="server" ErrorMessage="Enter Details" ControlToValidate="txtTrafficViolations" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     
    <tr><td   ><asp:Label ID="Label34" runat="server" Text="Are you fluent in another language?" width="350px" ></asp:Label></td><td>  
          <asp:RadioButton ID="rbtlangyes" runat="server" Text="Yes" AutoPostBack="true" OnCheckedChanged="rbtlangyes_CheckedChanged"   />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
      
              <asp:RadioButton ID="rbtlangno" runat="server" Text="No"  AutoPostBack="true" OnCheckedChanged="rbtlangno_CheckedChanged" />
          </td></tr>
     <tr><td   ><asp:Label ID="Label35" runat="server" Text="If YES, which language?" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtlanguage" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label36" runat="server" Text="Have you ever owned your own business or Franchise?"></asp:Label></td><td>  
          <asp:RadioButton ID="rbtbusinessyes" runat="server" Text="Yes"  AutoPostBack="true" OnCheckedChanged="rbtbusinessyes_CheckedChanged"  />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
         
              <asp:RadioButton ID="rbtbusinessno" runat="server" Text="No"  AutoPostBack="true" OnCheckedChanged="rbtbusinessno_CheckedChanged"  />
          </td></tr>
     <tr><td   ><asp:Label ID="Label37" runat="server" Text="Describe business or franchise you owned" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtDescribe" runat="server" Width="250px" ></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label38" runat="server" Text="Total Assets (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtAssets" runat="server" Width="250px"></asp:TextBox>
         <asp:RequiredFieldValidator ID="RequiredFieldValidator21" runat="server" ErrorMessage="Enter Total Assets" ControlToValidate="txtAssets" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label39" runat="server" Text="Total Liabilities (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtLiabilities" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator22" runat="server" ErrorMessage="Enter Liabilities" ControlToValidate="txtLiabilities" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
     <tr><td   ><asp:Label ID="Label40" runat="server" Text="Net Worth (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtNetwoth" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator25" runat="server" ErrorMessage="Enter Net Worth" ControlToValidate="txtNetwoth" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
      <tr><td   ><asp:Label ID="Label41" runat="server" Text="Total non borrowed Funds available to Invest" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtfunds" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator23" runat="server" ErrorMessage="Enter Funds  Invest" ControlToValidate="txtfunds" ValidationGroup="c1"></asp:RequiredFieldValidator>
          </td></tr>
     <tr><td   ><asp:Label ID="Label42" runat="server" Text="Current Dividends,Interest (in $s)" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtDividends" runat="server" Width="250px"></asp:TextBox><asp:RequiredFieldValidator ID="RequiredFieldValidator24" runat="server" ErrorMessage="Enter Divid  Interst" ControlToValidate="txtDividends" ValidationGroup="c1"></asp:RequiredFieldValidator>
         </td></tr>
  
      <tr><td   ><asp:Label ID="Label51" runat="server" Text="Will you devote your full time to this Business?" width="350px" ></asp:Label></td><td >  
          <asp:RadioButton ID="rbtdevoteyes" runat="server" Text="Yes" AutoPostBack="true" OnCheckedChanged="rbtdevoteyes_CheckedChanged"  />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           
              <asp:RadioButton ID="rbtdevoteno" runat="server" Text="No" AutoPostBack="true" OnCheckedChanged="rbtdevoteno_CheckedChanged"  />
          </td></tr>
     <tr><td   ><asp:Label ID="Label52" runat="server" Text="Personal Reference<br /> (other than employers or relatives)" width="350px" ></asp:Label></td><td colspan="2" > </td></tr>
     <tr><td   ><asp:Label ID="Label53" runat="server" Text="Personal Reference First Name" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtPRFname" runat="server" Width="250px"></asp:TextBox></td></tr> 
    <tr><td   ><asp:Label ID="Label54" runat="server" Text="Personal Reference Last Name" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtPRLName" runat="server" Width="250px"></asp:TextBox></td></tr>
       <tr><td   ><asp:Label ID="Label56" runat="server" Text="Personal Reference Occupation" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtPROccupation" runat="server" Width="250px"></asp:TextBox></td></tr>
       <tr><td   ><asp:Label ID="Label55" runat="server" Text="Personal Reference Address" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtPRAddress" runat="server" Width="250px"></asp:TextBox></td></tr>
     <tr><td   ><asp:Label ID="Label57" runat="server" Text="Personal Reference Telephone" width="350px" ></asp:Label></td><td colspan="2">  <asp:TextBox ID="txtPTTelno" runat="server" Width="250px"></asp:TextBox></td></tr>
   </table>

            <table align="center" ><tr><td  > &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;   Terms & Conditions </td></tr>
            
                <tr><td ><asp:TextBox ID="TextBox12" runat="server" TextMode="MultiLine" Height="93px" Width="500px"  style="margin-left:50px" Text="certify that the information contained in this Application is accurate and complete. Teleric is authorized to investigate my background as it pertains to my qualifications my suitability and my potential forTeleric Franchise ."  ReadOnly="true"></asp:TextBox></td></tr>
                 <tr><td   >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  
                    
                     <asp:RadioButton ID="rbtagree" runat="server"  Text="I agree"  AutoPostBack="true" OnCheckedChanged="rbtagree_CheckedChanged"  />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                     <asp:RadioButton ID="rbtdisagree" runat="server" Text="I disagree"  AutoPostBack="true"   OnCheckedChanged="rbtdisagree_CheckedChanged" />
                     </td></tr>
                  <tr><td  >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  
                   
                <asp:Button ID="Button1" runat="server" Text="Submit" Width="100px"  ValidationGroup="c1" OnClick="Button2_Click"/>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Button ID="Button3" runat="server" Text="Cancel" Width="100px"  OnClick="Button1_Click" />
                  
                     </td></tr></table>
            </div>               
                 
</asp:Content>


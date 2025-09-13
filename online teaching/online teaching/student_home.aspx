<%@ Page Title="" Language="C#" MasterPageFile="~/Student_master.Master" AutoEventWireup="true" CodeBehind="student_home.aspx.cs" Inherits="online_teaching.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table class="tbl" align="center">
     <tr>
         <td class="tblhead">
             My Profile</td>
     </tr>
     <tr>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td style="color: #8506A9; font-weight: bold; font-size: large">
             Name :
             <asp:Label ID="lblname" runat="server"></asp:Label>
         </td>
     </tr>
     <tr>
         <td style="color: #8506A9; font-weight: bold; font-size: large">
             Course :
             <asp:Label ID="lblcourse" runat="server"></asp:Label>
         </td>
     </tr>
     <tr>
         <td class="style5">
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style5">
             <table class="style6">
                 <tr>
                     <td class="lbl">
                         Email :</td>
                     <td>
                         <asp:TextBox ID="txtemail" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                     <td>
                         <asp:FileUpload ID="FileUpload1" runat="server" Width="160px" />
                         <asp:Button ID="btnchange" runat="server" Text="ADD" OnClick="btnchange_Click" />
                         </td>
                 </tr>
                 <tr>
                     <td class="lbl">
                         Mobile :</td>
                     <td>
                         <asp:TextBox ID="txtmobile" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                     <td rowspan="4">
                         <asp:Image ID="Imgprofile" runat="server" Height="125px" Width="112px" />
                     </td>
                 </tr>
                 <tr>
                     <td class="lbl">
                         Address :
                     </td>
                     <td>
                         <asp:TextBox ID="txtadd" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                 </tr>
                 <tr>
                     <td class="lbl">
                         City :
                     </td>
                     <td>
                         <asp:TextBox ID="txtcity" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                 </tr>
                 <tr>
                     <td class="lbl">
                         Pincode :
                     </td>
                     <td>
                         <asp:TextBox ID="txtpin" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                 </tr>
                 <tr>
                     <td>
                         &nbsp;</td>
                     <td>
                         <asp:Button ID="Button1" runat="server" Text="UPDATE" OnClick="Button1_Click" />                     </td>
                     <td>
                         &nbsp;</td>
                 </tr>
                 <tr>
                     <td>
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                 </tr>
             </table>
         </td>
     </tr>
     <tr>
         <td class="style5">
             &nbsp;</td>
     </tr>
 </table>
</asp:Content>

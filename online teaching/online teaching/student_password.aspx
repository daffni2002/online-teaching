<%@ Page Title="" Language="C#" MasterPageFile="~/Student_master.Master" AutoEventWireup="true" CodeBehind="student_password.aspx.cs" Inherits="online_teaching.WebForm29" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table align="center" class="style1" style="border: thin solid #008080">
     <tr>
         <td colspan="3" 
             style="border-bottom: thin solid #008080; font-weight: 700; text-align: center;">
             Change Password Form</td>
     </tr>
     <tr>
         <td class="style5">
             &nbsp;</td>
         <td class="style4">
             &nbsp;</td>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style6">
             Enter Current Password :
         </td>
         <td class="style4">
             <asp:TextBox ID="txtcurrentpass" runat="server" Width="120px"></asp:TextBox>
         </td>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style6">
             Enter New Password :</td>
         <td class="style4">
             <asp:TextBox ID="txtnewpass" runat="server" Width="120px"></asp:TextBox>
         &nbsp;</td>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style6">
             Confirm Password : </td>
         <td class="style4">
             <asp:TextBox ID="txtconfirmpass" runat="server" Width="120px"></asp:TextBox>
         </td>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style5">
             &nbsp;</td>
         <td class="style4">
             <asp:Button ID="Button1" runat="server" Text="Change password" />    
         </td>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="style5">
             &nbsp;</td>
         <td class="style2" colspan="2">
             <asp:Label ID="lblmsg" runat="server"></asp:Label>
         </td>
     </tr>
     <tr>
         <td colspan="3">
             &nbsp;</td>
     </tr>
 </table>
</asp:Content>

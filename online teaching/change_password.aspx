<%@ Page Title="" Language="C#" MasterPageFile="~/Staff master.Master" AutoEventWireup="true" CodeBehind="change_password.aspx.cs" Inherits="online_teaching.WebForm21" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style5 {
            margin-left: 106px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <table align="center" class="style1" style="border: thin solid #008080">
            <tr>
                <td colspan="3" 
                    style="border-bottom: thin solid #008080; font-weight: 700; text-align: center;">
                    Change Password Form</td>
            </tr>
            <div style="width:100%;height:100%">
     <table style="margin-left:35%">
         <tr>
             <td>User Name:</td>
             <td colspan="2">
                 <asp:Label ID="Label7" runat="server"></asp:Label></td>
         </tr>
         <tr>
             <td class="auto-style6">
                 <asp:Label ID="Label1" runat="server" Text="Current Password:"></asp:Label></td><td>
                     <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox><asp:Label ID="Label2" runat="server" Text="**" ForeColor="#FF3300"></asp:Label></td>
         </tr>
         <tr>
             <td class="auto-style6">
                 <asp:Label ID="Label4" runat="server" Text="New Password:"></asp:Label></td><td>
                     <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td>
             <td><asp:Label ID="Label3" runat="server" Text="**" ForeColor="#FF3300"></asp:Label></td>
         </tr>
         <tr>
             <td class="auto-style6">
                 <asp:Label ID="Label5" runat="server" Text="Confirm-Pass"></asp:Label></td>
             <td>
                 <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox></td>
             <td><asp:Label ID="Label6" runat="server" Text="**" ForeColor="#FF3300"></asp:Label></td>
         </tr>
         <tr><td colspan="2">
             <br />
             <asp:Button ID="Button1" runat="server" Text="Change Pwd" OnClick="Button1_Click" CssClass="auto-style5" /></td></tr>
         <tr>
             <td colspan="2">
                 <asp:Label ID="Label8" runat="server"></asp:Label></td>
         </tr>
     </table>
 </div>

</asp:Content>

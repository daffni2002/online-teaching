<%@ Page Title="" Language="C#" MasterPageFile="~/Staff master.Master" AutoEventWireup="true" CodeBehind="staff_page.aspx.cs" Inherits="online_teaching.WebForm22" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table width="100%"><tr><td align="center"><asp:Label ID="Label10" runat="server" Text="MY PROFILE" Font-Bold="True" Font-Size="X-Large" ForeColor="#993333"></asp:Label></td></tr></table>
<table align="center">
    <tr><td class="auto-style8">
        <strong>Name:<asp:Label ID="Label1" runat="server" ForeColor="#003366"></asp:Label></strong></td></tr>
    <tr><td class="auto-style8">
        &nbsp;</td></tr>
    &nbsp;
     &nbsp;
     &nbsp;
    <tr><td align="right"><asp:Label ID="Label3" runat="server" Text="Email:" Font-Bold="True"></asp:Label></td><td>
        <asp:TextBox ID="TextBox1" runat="server" ForeColor="Black"></asp:TextBox></td></tr>
    <tr><td align="right"><asp:Label ID="Label4" runat="server" Text="Mobile:" Font-Bold="True"></asp:Label></td><td>
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right"><asp:Label ID="Label5" runat="server" Text="Address:" Font-Bold="True"></asp:Label></td><td>
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right"><strong><asp:Label ID="Label6" runat="server" Text="City:"></asp:Label></strong></td><td>
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right"><strong><asp:Label ID="Label7" runat="server" Text="Pincode:"></asp:Label></strong></td><td>
            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right"><strong><asp:Label ID="Label8" runat="server" Text="Qualification:"></asp:Label></strong></td><td>
            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right"><strong><asp:Label ID="Label9" runat="server" Text="Experience:"></asp:Label></strong></td><td>
            <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox></td></tr>
    <tr><td align="right">
        <strong>
        <asp:Button ID="Button1" runat="server" Text="Update" OnClick="Button1_Click" />
        </strong>
        <br />
        <strong>
        <asp:Label ID="Label12" runat="server"></asp:Label>
        </strong>
        </td></tr>

</table>
    


</asp:Content>

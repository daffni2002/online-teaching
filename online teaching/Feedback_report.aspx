<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_master.Master" AutoEventWireup="true" CodeBehind="Feedback_report.aspx.cs" Inherits="online_teaching.WebForm14" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center">
    <tr><td align="center"><asp:Label ID="Label5" runat="server" Text="FEEDBACK FORM" Font-Bold="True"></asp:Label>
        </td></tr>
     <tr><td><asp:Label ID="Label3" runat="server" Text="STUDENT ID:"></asp:Label><asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
         
         </td></tr>
     <tr><td>
         <br />
         <asp:Label ID="Label6" runat="server" Text="MOBILE NO:"></asp:Label>
&nbsp;<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
         <br />
         <br />
         <asp:Label ID="Label4" runat="server" Text="Feedback:"></asp:Label><asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Width="200px" Height="40px"></asp:TextBox>

         </td></tr>
     <tr><td align="center">
         <asp:Button ID="Button1" runat="server" Text="Send" OnClick="Button1_Click" />
         
         <br />
         <asp:Label ID="Label7" runat="server"></asp:Label>
         
         </td></tr>
     <tr><td></td></tr>



</table>

</asp:Content>

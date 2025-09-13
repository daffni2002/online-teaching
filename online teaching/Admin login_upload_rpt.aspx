<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="Admin login_upload_rpt.aspx.cs" Inherits="online_teaching.WebForm35" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <h2 align="center">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; UPLOAD REPORTS</h2>
  <table border="1"width="30%" align="center">
     <tr><td align="right">
         <asp:Label ID="Label1" runat="server" Text="Select Branch:"></asp:Label></td><td>
             <asp:DropDownList ID="DropDownList1" runat="server"></asp:DropDownList></td><td>
                 <asp:Button ID="Button1" runat="server" Text="Search" OnClick="Button1_Click" /></td></tr>
      <tr><td align="right">
          <asp:Label ID="Label2" runat="server" Text="Search staff:"></asp:Label></td><td>
              <asp:DropDownList ID="DropDownList2" runat="server"></asp:DropDownList></td><td>
                  <asp:Button ID="Button2" runat="server" Text="Search" /></td></tr>
  </table>

</asp:Content>

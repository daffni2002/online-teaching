<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="admin login_add branch.aspx.cs" Inherits="online_teaching.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center">
    <tr><td align="center" class="auto-style17"><asp:Label ID="Label5" runat="server" Text=" ADD BRANCH" Font-Bold="True" Font-Italic="True" Font-Size="Medium" ForeColor="White" BackColor="#339966" Font-Overline="True"></asp:Label></td></tr>

<tr><td class="auto-style18" align="center">
    &nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Italic="True" Text="BRANCH NAME:"></asp:Label>
    &nbsp;&nbsp;<asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
 <tr><td align="center">
<br />
     <asp:Button ID="Button1" runat="server" Text="ADD BRANCH" OnClick="Button1_Click" />

     <br />
     <asp:Label ID="lblerror" runat="server"></asp:Label>

     <br />
     <asp:DataGrid ID="DataGrid1" runat="server" BackColor="White" BorderColor="#999999" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Vertical" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged1" OnDeleteCommand="DataGrid1_DeleteCommand1" DataKeyField="branchname">
         <AlternatingItemStyle BackColor="#DCDCDC" />
         <Columns>
             <asp:ButtonColumn HeaderText="Delete" Text="Delete"></asp:ButtonColumn>
         </Columns>
         <FooterStyle BackColor="#CCCCCC" ForeColor="Black" />
         <HeaderStyle BackColor="#000084" Font-Bold="True" ForeColor="White" />
         <ItemStyle BackColor="#EEEEEE" ForeColor="Black" />
         <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" Mode="NumericPages" />
         <SelectedItemStyle BackColor="#008A8C" Font-Bold="True" ForeColor="White" />
     </asp:DataGrid>

</td></tr>
        <tr>
    <td align="center">
        &nbsp;</td>
</tr>
 
    </table>
</asp:Content>

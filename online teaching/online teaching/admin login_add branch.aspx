<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="admin login_add branch.aspx.cs" Inherits="online_teaching.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center">
    <tr><td align="center" class="auto-style17"><asp:Label ID="Label5" runat="server" Text=" ADD BRANCH" Font-Bold="True" Font-Italic="True" Font-Size="Medium" ForeColor="White" BackColor="#339966" Font-Overline="True"></asp:Label></td></tr>

<tr><td class="auto-style18" align="center">
    <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Italic="True" Text="BRANCH NAME:"></asp:Label>
    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
 <tr><td align="center">
<br />
     <asp:Button ID="Button1" runat="server" Text="ADD BRANCH" OnClick="Button1_Click" />

     <br />
     <asp:Label ID="lblerror" runat="server"></asp:Label>

</td></tr>
        <tr>
    <td align="center">
        <asp:DataGrid ID="DataGrid1" runat="server" OnDeleteCommand="DataGrid1_DeleteCommand" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged">
            <Columns>
                <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
            </Columns>
        </asp:DataGrid>
        
        </td>
</tr>
 
    </table>
</asp:Content>

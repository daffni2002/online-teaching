<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="admin login_user_rpt.aspx.cs" Inherits="online_teaching.WebForm34" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table align="center"><asp:Label ID="Label1" runat="server" Text="USER REPORT" Font-Bold="True" Font-Size="X-Large" Width="253px"></asp:Label></table>       
 <br />
<table align="center"><tr><td>
    <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="stuname" OnDeleteCommand="DataGrid1_DeleteCommand1" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged">
        <Columns>
            <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
        </Columns>
    </asp:DataGrid>
                          </td></tr> </table>

</asp:Content>

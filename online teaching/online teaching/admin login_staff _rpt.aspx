<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="admin login_staff _rpt.aspx.cs" Inherits="online_teaching.WebForm33" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table align="center"> <tr><td>
         <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="staname" OnDeleteCommand="DataGrid1_DeleteCommand1" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged1">
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
         </asp:DataGrid>
     </asp:DataGrid>
     </td></tr>
     </table>

</asp:Content>

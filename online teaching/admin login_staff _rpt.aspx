<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="admin login_staff _rpt.aspx.cs" Inherits="online_teaching.WebForm33" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table align="center"> <tr><td>
         <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="staname" OnDeleteCommand="DataGrid1_DeleteCommand1" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged1" CellPadding="4" ForeColor="#333333" GridLines="None">
             <AlternatingItemStyle BackColor="White" />
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
             <EditItemStyle BackColor="#7C6F57" />
             <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
             <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
             <ItemStyle BackColor="#E3EAEB" />
             <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
             <SelectedItemStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
         </asp:DataGrid>
     </asp:DataGrid>
     </td></tr>
     </table>

</asp:Content>

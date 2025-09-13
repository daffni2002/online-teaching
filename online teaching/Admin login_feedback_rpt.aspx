<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="Admin login_feedback_rpt.aspx.cs" Inherits="online_teaching.WebForm36" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <table align="center">
    <tr><td align="center" class="auto-style17"><asp:Label ID="Label5" runat="server" Text="FEEDBACK REPORTS" Font-Bold="True" Font-Italic="True" Font-Size="X-Large"></asp:Label>
        </td></tr>
     <tr><td class="auto-style18">
         <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="stuname" OnDeleteCommand="DataGrid1_DeleteCommand" CellPadding="4" ForeColor="#333333" GridLines="None">
             <AlternatingItemStyle BackColor="White" ForeColor="#284775" />
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
             <EditItemStyle BackColor="#999999" />
             <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
             <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
             <ItemStyle BackColor="#F7F6F3" ForeColor="#333333" />
             <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
             <SelectedItemStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
         </asp:DataGrid> 
         </td></tr>
     <tr><td>
         <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
     </td>
 </tr>
     <tr><td align="center">
         
         
         <br />
                  
         
     <tr><td></td></tr>



</table>
</asp:Content>

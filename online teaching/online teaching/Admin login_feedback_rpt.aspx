<%@ Page Title="" Language="C#" MasterPageFile="~/Admin login.Master" AutoEventWireup="true" CodeBehind="Admin login_feedback_rpt.aspx.cs" Inherits="online_teaching.WebForm36" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <table align="center">
    <tr><td align="center" class="auto-style17"><asp:Label ID="Label5" runat="server" Text="FEEDBACK REPORTS" Font-Bold="True" Font-Italic="True" Font-Size="X-Large"></asp:Label>
        </td></tr>
     <tr><td class="auto-style18">
         <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="stuname" OnDeleteCommand="DataGrid1_DeleteCommand">
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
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

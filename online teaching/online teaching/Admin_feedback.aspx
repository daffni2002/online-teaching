<%@ Page Title="" Language="C#" MasterPageFile="~/admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_feedback.aspx.cs" Inherits="online_teaching.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style17 {
            height: 64px;
        }
        .auto-style18 {
            height: 55px;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center">
    <tr><td align="center" class="auto-style17"><asp:Label ID="Label5" runat="server" Text="FEEDBACK REPORTS" Font-Bold="True" Font-Italic="True" Font-Size="X-Large"></asp:Label>
        </td></tr>
     <tr><td class="auto-style18">
         <asp:DataGrid ID="DataGrid1" runat="server" DataKeyField="stuname" OnDeleteCommand="DataGrid1_DeleteCommand" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged">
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

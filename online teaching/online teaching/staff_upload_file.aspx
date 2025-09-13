<%@ Page Title="" Language="C#" MasterPageFile="~/Staff master.Master" AutoEventWireup="true" CodeBehind="staff_upload_file.aspx.cs" Inherits="online_teaching.WebForm24" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table class="tbl" align="center">
     <tr>
         <td class="tblhead">
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; <strong>Upload Materials - Documents</strong></td>
     </tr>
     <tr>
         <td>
             &nbsp;</td>
     </tr>
     <tr>
         <td>
             <table class="style1">
                 <tr>
                     <td class="style2">
                         Title :
                     </td>
                     <td>
                         <asp:TextBox ID="txttitle" runat="server" CssClass="txt"></asp:TextBox>
                     </td>
                 </tr>
                 <tr>
                     <td class="style2">
                         Upload File :</td>
                     <td>
                         <asp:FileUpload ID="FileUpload1" runat="server" CssClass="txt" Width="220px" />
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         <asp:Button ID="Button1" runat="server" Text="Button" OnClick="Button1_Click" />
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         <asp:Label ID="lblsave" runat="server"></asp:Label>
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         <asp:Label ID="lbl" runat="server" ForeColor="#660066"></asp:Label>
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         <asp:DataGrid ID="DataGrid1" runat="server" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged"></asp:DataGrid>
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                 </tr>
             </table>
         </td>
     </tr>
     <tr>
         <td>
             &nbsp;</td>
     </tr>
 </table>

</asp:Content>

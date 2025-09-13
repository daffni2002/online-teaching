<%@ Page Title="" Language="C#" MasterPageFile="~/Student_master.Master" AutoEventWireup="true" CodeBehind="student_home.aspx.cs" Inherits="online_teaching.WebForm17" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     
    <style type="text/css">
        .auto-style19 {
            width: 213px;
        }
    </style>
     
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table class="tbl" align="center">
         <tr>
             <td class="auto-style19">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 <asp:Label ID="Label14" runat="server" BackColor="#666633" Font-Bold="False" Text="STUDENT PAGE"></asp:Label>
                 <br />
        Name:<asp:Label ID="Label1" runat="server"></asp:Label></td>
         </tr>
         <tr>
             <td class="auto-style19">
                 &nbsp;</td>
         </tr>
         <tr>
             <td align="right" class="auto-style19"><asp:Label ID="Label3" runat="server" Text="Email:"></asp:Label></td><td>
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19"><asp:Label ID="Label4" runat="server" Text="Mobile:"></asp:Label></td><td>
        <asp:TextBox ID="TextBox3" runat="server" Width="242px"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19"><asp:Label ID="Label5" runat="server" Text="Address:"></asp:Label></td><td>
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19"><asp:Label ID="Label6" runat="server" Text="City:"></asp:Label></td><td>
            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19"><asp:Label ID="Label7" runat="server" Text="Pincode:"></asp:Label></td><td>
            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19">Course:</td><td>
            <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox></td>
         </tr>
         <tr>
             <td align="right" class="auto-style19">
                 <br />
                 <asp:Button ID="Button1" runat="server" OnClick="Button1_Click1" Text="Update" />
             </td><td>
                 &nbsp;</td>
         </tr>
     <tr>
         <td class="auto-style19">
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
             <asp:Label ID="Label13" runat="server"></asp:Label>
             &nbsp;</td>
     </tr>
     <tr>
         <td class="auto-style19">
             &nbsp;</td>
     </tr>
     <tr>
         <td class="auto-style19">
             &nbsp;</td>
     </tr>
 </table>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_master.Master" AutoEventWireup="true" CodeBehind="Add_staff.aspx.cs" Inherits="online_teaching.WebForm15" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style15 {
            height: 37px;
        }
        .auto-style16 {
            height: 38px;
        }
        .auto-style17 {
            height: 39px;
        }
        .auto-style18 {
            height: 40px;
        }
        .auto-style19 {
            height: 42px;
        }
        .auto-style20 {
            height: 43px;
        }
        .auto-style21 {
            height: 44px;
        }
        .auto-style22 {
            height: 45px;
        }
        .auto-style23 {
            height: 46px;
        }
        .auto-style24 {
            height: 92px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" ><tr><td> <asp:Label ID="Label1" runat="server" Text="ADD STAFF DETAILS" Font-Bold="True" Font-Size="XX-Large" Width="449px" Font-Names="Sitka Small Semibold" ForeColor="#660066" BackColor="#339933"></asp:Label></td></tr></table>
    

       <table align="center" width="50%"border="1"><tr><td align="center" class="auto-style15">
       <asp:Label ID="Label2" runat="server" Text="STAFF NAME:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold" Font-Size="Medium"></asp:Label></td><td class="auto-style17">
               <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
           </td></tr>
    <tr><td class="auto-style15" align="center"> <asp:Label ID="Label3" runat="server" Text="MOBILE NO:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style18">
        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"> <asp:Label ID="Label4" runat="server" Text="EMAIL ID:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style19">
        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label5" runat="server" Text="ADDRESS:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style20">
        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label6" runat="server" Text="CITY:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style20">
        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label7" runat="server" Text="PINCODE:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style21">
        <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label8" runat="server" Text="EDUCATION:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style20">
        <asp:TextBox ID="TextBox7" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label9" runat="server" Text="EXPERIENCE:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style19">
        <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style15" align="center"><asp:Label ID="Label10" runat="server" Text="BRANCH:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style21">
        <asp:DropDownList ID="DropDownList1" runat="server">
            <asp:ListItem>Dotnet</asp:ListItem>
            <asp:ListItem>Java </asp:ListItem>
            <asp:ListItem>Python</asp:ListItem>
            <asp:ListItem>Mern</asp:ListItem>
        </asp:DropDownList></td></tr>
     <tr><td class="auto-style24" align="center"><asp:Label ID="Label13" runat="server" Text="IMAGE:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style24">
         <asp:FileUpload ID="FileUpload1" runat="server" />
         </td></tr><br /><br />
     <tr><td class="auto-style15" align="center"><asp:Label ID="Label11" runat="server" Text="USER ID:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style22">
         <asp:TextBox ID="TextBox9" runat="server"></asp:TextBox>
         </td></tr>
     <tr><td class="auto-style15" align="center"><asp:Label ID="Label12" runat="server" Text="PASSWORD:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style23">
         <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox>
         </td></tr>
   <table align="center"> <tr><td class="auto-style16" align="center"> <asp:Button ID="Button1" runat="server" Text="ADD STAFF" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold" OnClick="Button1_Click" />
       <br />
       <asp:Label ID="lblerror" runat="server"></asp:Label>
       </td></tr></table>
</table>

</asp:Content>

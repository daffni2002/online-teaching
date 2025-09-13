<%@ Page Title="" Language="C#" MasterPageFile="~/admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_registration.aspx.cs" Inherits="online_teaching.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    <style type="text/css">
        .auto-style16 {
            width: 206px;
        }
    </style>
    <style type="text/css">
        .auto-style16 {
            width: 242px;
        }
        .auto-style17 {
            width: 242px;
            height: 48px;
        }
        .auto-style18 {
            height: 48px;
        }
        .auto-style19 {
            width: 242px;
            height: 39px;
        }
        .auto-style20 {
            height: 39px;
        }
    </style>
    <style type="text/css">
        .auto-style16 {
            height: 31px;
        }
        .auto-style17 {
            height: 43px;
        }
        .auto-style18 {
            height: 45px;
        }
        .auto-style19 {
            height: 40px;
        }
        .auto-style20 {
            height: 53px;
        }
        .auto-style21 {
            height: 35px;
        }
        .auto-style22 {
            height: 33px;
        }
        .auto-style23 {
            height: 39px;
        }
        </style>
    <style type="text/css">
        .auto-style16 {
            height: 30px;
        }
        .auto-style17 {
            height: 31px;
        }
        .auto-style18 {
            height: 32px;
        }
        .auto-style19 {
            height: 33px;
        }
        .auto-style20 {
            height: 35px;
        }
        .auto-style21 {
            height: 36px;
        }
        .auto-style22 {
            height: 37px;
        }
        .auto-style23 {
            height: 38px;
        }
        </style>
    <style type="text/css">
        .auto-style16 {
            height: 34px;
        }
        .auto-style23 {
            height: 43px;
        }
        </style>
    <style type="text/css">
        .auto-style16 {
            height: 31px;
        }
        .auto-style17 {
            height: 44px;
        }
        .auto-style18 {
            height: 48px;
        }
        .auto-style19 {
            height: 46px;
        }
        .auto-style20 {
            height: 45px;
        }
        .auto-style21 {
            height: 43px;
        }
        .auto-style22 {
            height: 47px;
        }
        .auto-style23 {
            height: 49px;
        }
    </style>
    <style type="text/css">
        .auto-style15 {
            width: 396px;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" ><tr><td> <asp:Label ID="Label1" runat="server" Text="REGISTRATION PAGE" Font-Bold="True" Font-Size="XX-Large" Width="449px" Font-Names="Sitka Small Semibold" ForeColor="#660066"></asp:Label></td></tr></table>
       
       <table align="center" width="50%"border="1"><tr><td align="center" class="auto-style15">
           <asp:Label ID="Label2" runat="server" Text="STUDENT NAME:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold" Font-Size="Medium"></asp:Label></td><td class="auto-style17">
               <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
           </td></tr>
        <tr><td class="auto-style15" align="center"> <asp:Label ID="Label3" runat="server" Text="MOBILE NO:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style18">
               <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
           &nbsp; </td></tr>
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
        <tr><td class="auto-style15" align="center"><asp:Label ID="Label8" runat="server" Text="IMAGE:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style20">
            <asp:FileUpload ID="FileUpload1" runat="server" />
            <br />
            <asp:Button ID="Button2" runat="server" Font-Bold="True" Font-Italic="False" OnClick="Button2_Click" Text="ADD IMAGE" />
&nbsp;
            <asp:Label ID="Label13" runat="server"></asp:Label>
            </td></tr>
        <tr><td class="auto-style15" align="center"><asp:Label ID="Label9" runat="server" Text="COURSE:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style19">
               <asp:DropDownList ID="DropDownList1" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" DataValueField="da" AutoPostBack="True">
                   <asp:ListItem>Mern fullstack</asp:ListItem>
                   <asp:ListItem>java fullstack</asp:ListItem>
                   <asp:ListItem>Dotnet fullstack</asp:ListItem>
                   <asp:ListItem>python fullstack</asp:ListItem>
               </asp:DropDownList>
&nbsp;</td></tr>
        <tr><td class="auto-style15" align="center"><asp:Label ID="Label10" runat="server" Text="USERNAME:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style21">
               <asp:TextBox ID="TextBox8" runat="server"></asp:TextBox>
            &nbsp;</td></tr>
        <tr><td class="auto-style15" align="center"><asp:Label ID="Label11" runat="server" Text="PASSWORD:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style22">
               <asp:TextBox ID="TextBox9" runat="server"></asp:TextBox>
               </td></tr>
        <tr><td class="auto-style15" align="center"><asp:Label ID="Label12" runat="server" Text="CONFIRM PASSWORD:" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold"></asp:Label></td><td class="auto-style23">
               <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox>
&nbsp;</td></tr>
       <table align="center"> <tr><td class="auto-style16" align="center"> <asp:Button ID="Button1" runat="server" Text="ADD STUDENT" Font-Bold="True" Font-Italic="True" Font-Names="Sitka Small Semibold" OnClick="Button1_Click" />
           <br />
           </td></tr></table>

           <tr>
    <td align="center">
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Label ID="lblerror" runat="server"></asp:Label>
    </td>
</tr>

    </table>

       
  
      
  
    
 </asp:Content>

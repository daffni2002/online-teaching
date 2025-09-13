  <%@ Page Title="" Language="C#" MasterPageFile="~/admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_login.aspx.cs" Inherits="online_teaching.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        table{
            border:5px solid;
            color:black
            
        }
        body{
           
            width:max-content;
    background-repeat:no-repeat;
    


        }
        
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <div id="login">
    <br />
    <table class="style1" align="center" border="1">
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td style="text-align: center; color: #FF0000; font-size: large; font-family: 'Arial Rounded MT Bold'; font-weight: 700;">
                ADMIN LOGIN AREA</td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td style="text-align: center">
                <strong>USER ID:</strong>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;  <asp:TextBox ID="txtname" runat="server" placeholder="Username" CssClass="txt"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="text-align: center">
                <asp:Label ID="Label2" runat="server" Font-Bold="True" Text="PASSWORD:"></asp:Label>
                &nbsp;
                <asp:TextBox ID="txtpasss" runat="server" placeholder="Password" CssClass="txt" 
                    TextMode="Password"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td style="text-align: center" class="style2">
        <asp:Button ID="Button1" runat="server" Text="LOGIN" OnClick="Button1_Click" />
            </td>
        </tr>
        <tr>
            <td style="text-align: center">
                <asp:Label ID="lbl" runat="server" ForeColor="Red"></asp:Label>
            </td>
        </tr>
    </table>
</div>
</asp:Content>

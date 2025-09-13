<%@ Page Title="" Language="C#" MasterPageFile="~/admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_home.aspx.cs" Inherits="online_teaching.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style16 {
            width: 126px;
        }
        .auto-style17 {
            width: 321px;
        }
        .auto-style18 {  
            width: 322px;
        }
    </style>
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center" width="100%"><tr><td class="auto-style16"></td></tr></table>
                <table>
                <tr><td class="auto-style17" >
                    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="Label2" runat="server" Text="STAFF LOGIN AREA" Font-Bold="True" Font-Italic="False" Font-Names="Sitka Small Semibold" Font-Underline="True"></asp:Label></td></tr>
                <tr><td class="auto-style17">
                    <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Italic="False" Text="USERNAME:"></asp:Label>
                    &nbsp;&nbsp; 
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    </td></tr>
                <tr><td class="auto-style17">
                    <br />
                    <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Italic="False" Text="PASSWORD:"></asp:Label>
                    &nbsp;&nbsp; 
                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td></tr>
                <tr><td class="auto-style17">
                    <asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/change_password.aspx">Forget password?</asp:HyperLink></td></tr>
                <tr><td class="auto-style17">
                    <br />
                    <asp:Button ID="Button1" runat="server" Text="LOGIN" CssClass="auto-style7" Width="96px" Font-Bold="True" OnClick="Button1_Click" /><asp:Button ID="Button2" runat="server" Text="CANCEL" CssClass="auto-style10" Font-Bold="True" OnClick="Button2_Click" />
                    <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                    <asp:Label ID="Label8" runat="server"></asp:Label>
                    </td></tr>
                    
                  
            </table>
    <div>
            <table>
    <tr><td class="auto-style18" >
        <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Label ID="Label3" runat="server" Text="STUDENT LOGIN AREA" Font-Bold="True" Font-Names="Sitka Small Semibold" Font-Underline="True"></asp:Label></td></tr>
    <tr><td class="auto-style18">
        <asp:Label ID="Label6" runat="server" Font-Bold="True" Text="USERNAME:"></asp:Label>
        <strong>&nbsp;</strong>&nbsp; 
        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style18">
        <br />
        <asp:Label ID="Label7" runat="server" Font-Bold="True" Text="PASSWORD:"></asp:Label>
        &nbsp; 
        <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
        </td></tr>
    <tr><td class="auto-style18">
        <asp:HyperLink ID="HyperLink8" runat="server" NavigateUrl="~/student_password.aspx">Forget password?</asp:HyperLink></td></tr>
    <tr><td class="auto-style18">
        <br />
        <asp:Button ID="Button3" runat="server" Text="LOGIN" CssClass="auto-style7" Width="96px" Font-Bold="True" OnClick="Button3_Click" /><asp:Button ID="Button4" runat="server" Text="CANCEL" CssClass="auto-style10" Font-Bold="True" OnClick="Button4_Click" />
        <br />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:Label ID="Label9" runat="server"></asp:Label>
        </td></tr>
            
             </table>

                    </div>

    
</asp:Content>

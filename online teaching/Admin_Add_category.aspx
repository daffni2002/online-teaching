<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_Add_category.aspx.cs" Inherits="online_teaching.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style15 {
            width: 286px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <table  width="100%"border="1" class="auto-style22" align="center" >
        
                    <tr>
    <td class="auto-style17"><asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/Add_branch.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#990099">ADD BRANCH</asp:HyperLink></td>
    <td class="auto-style18"><asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/Add_staff.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#993399">ADD STAFF</asp:HyperLink></td>
    <td class="auto-style19"><asp:HyperLink ID="HyperLink3" runat="server" NavigateUrl="~/Admin_staff_Report.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#990099">STAFF REPORT</asp:HyperLink></td>
    <td class="auto-style20"><asp:HyperLink ID="HyperLink4" runat="server" NavigateUrl="~/Admin_user reports.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#990099">USER REPORT</asp:HyperLink></td>
    <td class="auto-style21"><asp:HyperLink ID="HyperLink5" runat="server" NavigateUrl="~/upload_report.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#990099">UPLOAD REPORT</asp:HyperLink></td>
    <td class="auto-style15"><asp:HyperLink ID="HyperLink6" runat="server" NavigateUrl="~/Admin_feedback.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#993399" CssClass="auto-style11" Font-Size="Medium" Width="201px">FEEDBACK REPORT</asp:HyperLink></td>
    <td class="auto-style14"><asp:HyperLink ID="HyperLink7" runat="server" NavigateUrl="~/Admin_home.aspx" Font-Bold="True" Font-Italic="True" ForeColor="#993399">LOGOUT</asp:HyperLink></td>
</tr></table >
   
</asp:Content>

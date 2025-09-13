<%@ Page Title="" Language="C#" MasterPageFile="~/admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_staff_Report.aspx.cs" Inherits="online_teaching.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        table{
            background-color:aquamarine;
        }
        td{
            background-color:antiquewhite;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table align="center"> <tr><td>
        <asp:DataGrid ID="DataGrid1" runat="server" OnDeleteCommand="DataGrid1_DeleteCommand" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged" DataKeyField="staname">
            <Columns>
                <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
            </Columns>
        </asp:DataGrid>
        </td></tr>
        </table>
</asp:Content>

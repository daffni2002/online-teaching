<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_master.Master" AutoEventWireup="true" CodeBehind="Admin_user reports.aspx.cs" Inherits="online_teaching.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
       <table align="center"><asp:Label ID="Label1" runat="server" Text="USER REPORT" Font-Bold="True" Font-Size="X-Large" Width="253px"></asp:Label></table>       
       <br />
      <table align="center"><tr><td><asp:DataGrid ID="DataGrid1" runat="server" BackColor="#FFFFCC" OnDeleteCommand="DataGrid1_DeleteCommand" OnSelectedIndexChanged="DataGrid1_SelectedIndexChanged" Width="677px">
          <Columns>
              <asp:ButtonColumn CommandName="Delete" Text="Delete"></asp:ButtonColumn>
          </Columns>
       </asp:DataGrid></td></tr> </table>

</asp:Content>

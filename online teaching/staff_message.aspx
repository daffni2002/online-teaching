<%@ Page Title="" Language="C#" MasterPageFile="~/Student_master.Master" AutoEventWireup="true" CodeBehind="staff_message.aspx.cs" Inherits="online_teaching.WebForm30" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style20 {
            width: 383px;
        }
    </style>
    </asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
          <table align="center">
    <tr><td align="center" class="auto-style20"><asp:Label ID="Label5" runat="server" Text="STAFF MESSAGE" Font-Bold="True"></asp:Label>
        </td></tr>
     <tr><td class="auto-style20">&nbsp;</td></tr>
     <tr><td class="auto-style20">
         <br />
         <asp:Label ID="Label6" runat="server" Text="STAFF NAME:"></asp:Label>
&nbsp;<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
         <br />
         <br />
         &nbsp;SEND MESSAGE:<asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Width="200px" Height="40px"></asp:TextBox>

         </td></tr>
     <tr><td align="center" class="auto-style20">
         <asp:Button ID="Button1" runat="server" Text="Send" OnClick="Button1_Click" />
         
         <br />
         
         <br />
         <asp:Label ID="Label7" runat="server"></asp:Label>
         
         <br />
         <asp:DataGrid ID="DataGrid1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" OnDeleteCommand="DataGrid1_DeleteCommand">
             <AlternatingItemStyle BackColor="White" />
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" HeaderText="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
             <EditItemStyle BackColor="#2461BF" />
             <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
             <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
             <ItemStyle BackColor="#EFF3FB" />
             <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
             <SelectedItemStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
         </asp:DataGrid>
         <br />
         <br />
         <br />
         <br />
         <br />
         <br />
         <br />
         <br />
         <br />
         
         </td></tr>
     <tr><td class="auto-style20"></td></tr>



</table>


   
</asp:Content>

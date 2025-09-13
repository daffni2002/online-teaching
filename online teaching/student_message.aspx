<%@ Page Title="" Language="C#" MasterPageFile="~/Student_master.Master" AutoEventWireup="true" CodeBehind="student_message.aspx.cs" Inherits="online_teaching.WebForm26" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                       &nbsp;<html><head><title>Send/Receive Message</title></head><body><form>
           <table align="center">
    <tr><td align="center"><asp:Label ID="Label5" runat="server" Text="STUDENT MESSAGE" Font-Bold="True"></asp:Label>
        </td></tr>
     <tr><td>&nbsp;</td></tr>
     <tr><td>
         <br />
         <asp:Label ID="Label6" runat="server" Text="STUDENT NAME:"></asp:Label>
&nbsp;<asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
         <br />
         <br />
         <asp:Label ID="Label4" runat="server" Text="SEND MESSAGE:"></asp:Label><asp:TextBox ID="TextBox2" runat="server" TextMode="MultiLine" Width="200px" Height="40px"></asp:TextBox>

         </td></tr>
     <tr><td align="center">
         <asp:Button ID="Button1" runat="server" Text="Send" OnClick="Button1_Click" />
         
         <br />
         <asp:Label ID="Label7" runat="server"></asp:Label>
         
         <br />
         <br />
         <asp:DataGrid ID="DataGrid1" runat="server" BackColor="White" BorderColor="#E7E7FF" BorderStyle="None" BorderWidth="1px" CellPadding="3" GridLines="Horizontal">
             <AlternatingItemStyle BackColor="#F7F7F7" />
             <Columns>
                 <asp:ButtonColumn CommandName="Delete" HeaderText="Delete" Text="Delete"></asp:ButtonColumn>
             </Columns>
             <FooterStyle BackColor="#B5C7DE" ForeColor="#4A3C8C" />
             <HeaderStyle BackColor="#4A3C8C" Font-Bold="True" ForeColor="#F7F7F7" />
             <ItemStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" />
             <PagerStyle BackColor="#E7E7FF" ForeColor="#4A3C8C" HorizontalAlign="Right" Mode="NumericPages" />
             <SelectedItemStyle BackColor="#738A9C" Font-Bold="True" ForeColor="#F7F7F7" />
         </asp:DataGrid>
         
         </td></tr>
     <tr><td></td></tr>



</table>


</form>



</asp:Content>

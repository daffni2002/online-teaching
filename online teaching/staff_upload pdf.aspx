<%@ Page Title="" Language="C#" MasterPageFile="~/Staff master.Master" AutoEventWireup="true" CodeBehind="staff_upload pdf.aspx.cs" Inherits="online_teaching.WebForm19" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
         &nbsp;<table class="tbl" align="center">
     <tr>
         <td class="tblhead">
             &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;<strong> Upload Material-Pdf</strong></td>
     </tr>
     <tr>
         <td class="auto-style5">
             </td>
     </tr>
     <tr>
         <td>  
             <table class="style1">
                 <tr>
                     <td class="style2">
                         &nbsp;&nbsp;&nbsp;
                         <asp:Label ID="Label4" runat="server" Font-Bold="True" Text="Title:"></asp:Label>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                         <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                         <br />
&nbsp;<strong><asp:Label ID="Label6" runat="server" Text="Staff Name:"></asp:Label>
&nbsp;</strong><asp:DropDownList ID="DropDownList1" runat="server">
                             <asp:ListItem>Shalin</asp:ListItem>
                             <asp:ListItem>Muthu</asp:ListItem>
                             <asp:ListItem>venkat</asp:ListItem>
                         </asp:DropDownList>
                         <br />
                         &nbsp;
                         <asp:Label ID="Label5" runat="server" Font-Bold="True" Text="Course:"></asp:Label>
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:DropDownList ID="DropDownList2" runat="server">
                             <asp:ListItem>Dotnet</asp:ListItem>
                             <asp:ListItem>Java</asp:ListItem>
                             <asp:ListItem>Mern </asp:ListItem>
                         </asp:DropDownList>
                         <br />
                     </td>
                     <td>
                         &nbsp;</td>
                 </tr>
                 <tr>
                     <td class="style2">
                         <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Arial" ForeColor="#003366" Text="Upload Pdf:"></asp:Label>
                     </td>
                     <td>
                         <asp:FileUpload ID="FileUpload1" runat="server" CssClass="txt" Width="220px" />
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         <asp:Button ID="Button1" runat="server" Text="Upload" OnClick="Button1_Click" BackColor="Black" Font-Bold="True" Font-Names="Arial Black" ForeColor="Silver" />
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</td>
                     <td>
                         &nbsp;<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged1" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" CellPadding="4" GridLines="Horizontal">
                             <Columns>
                                 <asp:TemplateField HeaderText="File">
                                     <ItemTemplate>
                                         <asp:LinkButton ID="LinkButton1" runat="server" CommandArgument='<%# Eval("File") %>' CommandName="Download" Text='<%# Eval("File") %>'></asp:LinkButton>
                                     </ItemTemplate>
                                 </asp:TemplateField>
                                 <asp:BoundField DataField="size" HeaderText="Size in Bytes" />
                                 <asp:BoundField DataField="Type" HeaderText="File Type" />
                             </Columns>
                             <FooterStyle BackColor="White" ForeColor="#333333" />
                             <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
                             <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
                             <RowStyle BackColor="White" ForeColor="#333333" />
                             <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
                             <SortedAscendingCellStyle BackColor="#F7F7F7" />
                             <SortedAscendingHeaderStyle BackColor="#487575" />
                             <SortedDescendingCellStyle BackColor="#E5E5E5" />
                             <SortedDescendingHeaderStyle BackColor="#275353" />
                         </asp:GridView>
                     </td>
                 </tr>
                 <tr>
                     <td class="style3">
                         &nbsp;</td>
                     <td>
                         &nbsp;</td>
                 </tr>
             </table>
         </td>
     </tr>
     <tr>
         <td>
             &nbsp;</td>
     </tr>
 </table>

</asp:Content>

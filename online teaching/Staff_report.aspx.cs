using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm10 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection(Application["Constr"].ToString());
            cmd = new SqlCommand("SELECT [staname], [staeducation], [staexp], [stabranch] FROM [staff] ", con);   
            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            DataGrid1.DataSource = dr;   
            DataGrid1.DataBind();
            dr.Close();
            con.Close();

        }  
           
        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {


         }
    } 
}  
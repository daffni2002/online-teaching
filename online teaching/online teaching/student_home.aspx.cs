using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class WebForm17 : System.Web.UI.Page
    {
        SqlConnection conn;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            txtemail.Text = "My Desired Text.";
            txtemail.Text = "My Desired Text.";
            txtemail.Text = "My Desired Text.";
            txtemail.Text = "My Desired Text.";
            txtemail.Text = "My Desired Text.";

        }

        protected void btnchange_Click(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            txtemail.Text = "";
            txtmobile.Text = "New Value";
            txtadd.Text = "New Value";
            txtcity.Text = "New Value";
            txtpin.Text = "New Value";


        }
    }
}

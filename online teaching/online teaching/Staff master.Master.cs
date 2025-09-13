using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace online_teaching
{
    public partial class Teacher_master : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("Admin_home.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("staff_myprofile.aspx");
        }

        protected void Button12_Click(object sender, EventArgs e)
        {
            Response.Redirect("staff_upload_file");
        }

        protected void Button13_Click(object sender, EventArgs e)
        {
            Response.Redirect("staff_upload pdf.aspx");
        }

        protected void Button8_Click(object sender, EventArgs e)
        {
            Response.Redirect("staff_message.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("staff_password.aspx");
        }
    }
}
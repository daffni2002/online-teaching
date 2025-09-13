using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace online_teaching
{
    public partial class WebForm1 : System.Web.UI.Page
    {

        //("Data Source=LAPTOP-DESIM3QJ;Initial Catalog=imthi;User ID=sa;Password=sql;Encrypt=False");
       // string ConStr = System.Configuration.ConfigurationManager.ConnectionStrings["ConString1"].ConnectionString;
        //string constr = System.Configuration.ConfigurationSettings.AppSettings["ConString1"];
        SqlConnection conn;
        SqlCommand cmd;

       
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            conn = new SqlConnection(Application["Constr"].ToString());
            conn.Open();
            cmd = new SqlCommand("insstudent", conn);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@stuname", TextBox1.Text);
            cmd.Parameters.AddWithValue("@stumobile", TextBox2.Text);
            cmd.Parameters.AddWithValue("@stuemail", TextBox3.Text);
            cmd.Parameters.AddWithValue("@stuaddress", TextBox4.Text);
            cmd.Parameters.AddWithValue("@stucity", TextBox5.Text);
            cmd.Parameters.AddWithValue("@stupincode", TextBox6.Text);
            cmd.Parameters.AddWithValue("@stuimage", " FileUpload1.FileName");
            cmd.Parameters.AddWithValue("@stucourse", DropDownList1.Text);
            cmd.Parameters.AddWithValue("@stuusername", TextBox8.Text);
            cmd.Parameters.AddWithValue("@stupwd", TextBox9.Text);
            cmd.Parameters.AddWithValue("@stuconfirmpwd", TextBox10.Text);
            lblerror.Text = "Student Added";
            int i = cmd.ExecuteNonQuery();
            conn.Close();

             


        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {

                FileUpload1.SaveAs(@"C:\Users\Fathima Yasmin\Downloads\images.png" + FileUpload1.FileName);
                Label13.Text = "File Uploaded: " + FileUpload1.FileName;
            }
            else
            {
                Label13.Text = "No File Uploaded.";
            }


        }
    }
}

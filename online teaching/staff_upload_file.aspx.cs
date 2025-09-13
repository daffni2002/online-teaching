using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Data;
using System.Drawing;


namespace online_teaching
{
    public partial class WebForm24 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;



        protected void Page_Load(object sender, EventArgs e)
        {
            //    con = new SqlConnection(Application["Constr"].ToString());
            //    cmd = new SqlCommand();
            //    if (!IsPostBack)
            //        dis();
              }
        string filename = string.Empty;

        //public void dis()
        //{
        //    con.Open();
        //    SqlCommand cmd = new SqlCommand("dis",con);
        //    cmd.CommandType = CommandType.StoredProcedure;
        //    SqlDataReader dr=cmd.ExecuteReader();
        //    DataGrid1.DataSource = dr;
        //    DataGrid1.DataBind();
        //    dr.Close();
        //    con.Close();
        //}


        protected void DataGrid1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        
        protected void Button1_Click(object sender, EventArgs e)
        {
           // conn = new SqlConnection(Application["Constr"].ToString());
           // conn.Open();
           // cmd = new SqlCommand("instudent1", conn);
           // cmd.CommandType = CommandType.StoredProcedure;
           // cmd.Parameters.AddWithValue("@staffname", DropDownList1.Text);
           // cmd.Parameters.AddWithValue("@coursename", DropDownList2.Text);
           // cmd.Parameters.AddWithValue("@title", TextBox1.Text);
           // cmd.Parameters.AddWithValue("@fileupload", FileUpload1.ToString());
           // SqlDataReader dr = cmd.ExecuteReader();

           // Session["staffname"] = DropDownList1.Text;
           // Session["fileupload"] = FileUpload1.ToString();
           //// Response.Redirect("student_download_file.aspx");

            //Session["upload"]=();
            //Session["EditIndex"] = GridView1.EditIndex;
            //if (FileUpload1.HasFile)
            //{
            //    FileUpload1.PostedFile.SaveAs(Server.MapPath("~/Data") + FileUpload1.FileName);
            //}
            //DataTable dt = new DataTable();
            //dt.Columns.Add("File", typeof(string));
            //dt.Columns.Add("Size", typeof(string));
            //dt.Columns.Add("Type", typeof(string));





            //foreach (string strfile in Directory.GetFiles(Server.MapPath("~/Data")))
            //{
            //    FileInfo fi = new FileInfo(strfile);
            //    dt.Rows.Add( fi.Name, fi.Length, GetFileTypeByExtension (fi.Extension));
            //}
            //GridView1.DataSource = dt;
            //GridView1.DataBind();

        //    GridView1.DataSource = dr;
        //    GridView1.DataBind();
        }
        //protected void Redirect(object sender, EventArgs e)
        //{
        //    Server.Transfer("student_download_file.aspx");
        //}

        //private string GetFileTypeByExtension(string extension)
        //{
        //    switch (extension.ToLower())
        //    {
        //        case ".doc":
        //        case ".docx":
        //            return "Word document";
        //        case ".Xlsx":
        //        case ".xls":
        //            return "Excel documnet";
        //        case ".txt":
        //            return "Text document";
        //        case ".jpg":
        //        case ".png":
        //            return "Image";
        //        default:
        //            return "unknown";
        //            }


        //    }
         
        
        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        //protected void GridView1_RowCommand1(object sender, GridViewCommandEventArgs e)
        //{
        //    if (e.CommandName == "Download")
        //    {
                
        //        Response.Clear();
        //        Response.ContentType = "Applcation/octect-stream";
        //        Response.AppendHeader("Content-disposition", "Filename" + e.CommandArgument);
        //        Response.TransmitFile(Server.MapPath("~/Data/") + e.CommandArgument);
        //        Response.End();
        //    }

        //}

        protected void GridView1_SelectedIndexChanged1(object sender, EventArgs e)
        {

        }

        protected void Button1_Click1(object sender, EventArgs e)
        {
             }

        protected void Button1_Click2(object sender, EventArgs e)
        {
            //if (FileUpload1.HasFile)
            //{
            //    try
            //    {
            //        // Define the upload path
            //        string uploadFolder = Server.MapPath("~/UploadedFiles/");
            //        if (!Directory.Exists(uploadFolder))
            //        {
            //            Directory.CreateDirectory(uploadFolder);
            //        }

            //        // Get file details
            //        string fileName = Path.GetFileName(FileUpload1.PostedFile.FileName);
            //        string filePath = Path.Combine(uploadFolder, fileName);

            //        // Save file to the server
            //        FileUpload1.SaveAs(filePath);

            //        uploadStatus.InnerText = "File uploaded successfully.";
            //    }
            //    catch (Exception ex)
            //    {
            //        uploadStatus.InnerText = "Error uploading file: " + ex.Message;
            //    }
            //}
            //else
            //{
            //    uploadStatus.InnerText = "Please choose a file to upload.";
            //}


        }

        //protected void Button12_Click(object sender, EventArgs e)
        //{
        //    con.Open();
        //    cmd = new SqlCommand("insupload", con);
        //    cmd.CommandType = CommandType.StoredProcedure;
        //    cmd.Parameters.AddWithValue("@staff", Session["staff"].ToString());
        //    cmd.Parameters.AddWithValue("@cname",TextBox1.Text);
        //    cmd.Parameters.AddWithValue("@TITLE", txttitle.Text);
        //    cmd.Parameters.AddWithValue("@details", FileUpload1.FileName);
        //    int x = cmd.ExecuteNonQuery();
        //    if(x>0)
        //    {
        //        lbl.Text=x.ToString();
        //        con.Close();
        //        dis();
        //    }    
        //    else
        //    {
        //        lbl.Text = "Error";
        //    }
        //}

        protected void OnLnkUpload_Click(object sender, EventArgs e)
        {
            filename = Path.GetFileName(fileUpload1.PostedFile.FileName);
            fileUpload1.SaveAs(Server.MapPath("Data/" + filename));

            Response.Write("File uploaded sucessfully.");
            lblFilename.Text = "Data/" + fileUpload1.FileName;


        }

        protected void OnLnkDownload_Click(object sender, EventArgs e)
        {
            if (lblFilename.Text == "Download")
            {
                if (lblFilename.Text.EndsWith(".txt"))
                {
                    Response.ContentType = "application/txt";
                }
                else if (lblFilename.Text.EndsWith(".pdf"))
                {
                    Response.ContentType = "application/pdf";
                }
                else if (lblFilename.Text.EndsWith(".docx"))
                {
                    Response.ContentType = "application/docx";
                }
                else
                {
                    Response.ContentType = "image/jpg";
                }

                string filePath = lblFilename.Text;

                Response.AddHeader("Content-Disposition", "attachment;filename=\"" + filePath + "\"");
                Response.TransmitFile(Server.MapPath(filePath));
                Response.End();
            }


        }
    }
}
        
    




        
    

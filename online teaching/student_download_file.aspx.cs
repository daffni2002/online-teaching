using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Drawing;
using System.Collections;
using System.IO;
using System.Net;


namespace online_teaching
{
    public partial class WebForm27 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            //    if (!IsPostBack)
            //    {
            //        BindGrid();
            //    }
        }

       // string filename = string.Empty;

        //private void BindGrid()

        //{
        //    // string constr = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        //    con = new SqlConnection(Application["Constr"].ToString());

        //    using (SqlConnection con = new SqlConnection())
        //    {
        //        using (SqlCommand cmd = new SqlCommand())
        //        {
        //            cmd.CommandText = "Select * from staff";
        //            cmd.Connection = con;

        //            GridView1.DataSource = cmd.ExecuteReader();
        //            GridView1.DataBind();
        //            con.Close();

        //        }
        //   }
    //}

    //private void LoadDocuments()
    //{
    //    //string[] files = Directory.GetFiles(Server.MapPath("~/UploadedFiles/"));
    //    //ddlDocuments.Items.Clear();

    //    //foreach (string file in files)
    //    //{
    //    //    string filename = Path.GetFileName(file);
    //    //    ddlDocuments.Items.Add(new System.Web.UI.WebControls.ListItem(filename, filename));
    //    //}
    //}

    //protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    //{
    //    string filePath = (sender as LinkButton).CommandArgument;
    //    Response.ContentType = "Application/pdf";

    //    Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));

    //    Response.Redirect(filePath);
    //    Response.End();

    //}

    //protected void GridView2_SelectedIndexChanged(object sender, EventArgs e)
    //{

    //}
    //protected void btnOpen_Click(object sender, EventArgs e)
    //{
    //    string filePath = (sender as LinkButton).CommandArgument;
    //    Response.ContentType = "Application/pdf";
    //    //Get the physical path to the file.
    //    Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
    //    // Write the file directly to the HTTP content output stream.
    //    Response.Redirect(filePath);
    //    Response.End();

    //}


        protected void bttnpdf_Click(object sender, EventArgs e)
        {
            string FilePath = Server.MapPath("Bitrick Daffni.pdf");
            //string FilePath1 = Server.MapPath("Imthiyas Resume.Net.pdf");

            WebClient User = new WebClient();
            Byte[] FileBuffer = User.DownloadData(FilePath);
            if (FileBuffer != null)
            {
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-length", FileBuffer.Length.ToString());
                Response.BinaryWrite(FileBuffer);
            }
        }
    }
}

        //protected void Upload(object sender, EventArgs e)
        //{
        //    string filename = Path.GetFileName(FileUpload.PostedFile.FileName);
        //    string contentType = FileUpload.PostedFile.ContentType;
        //    using (Stream fs = FileUpload.PostedFile.InputStream)
        //    {
        //        using (BinaryReader br = new BinaryReader(fs))
        //        {
        //            byte[] bytes = br.ReadBytes((Int32)fs.Length);
        //            string constr = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        //            using (SqlConnection con = new SqlConnection(constr))
        //            {
        //                string query = "insert into tblFiles values (@Name,@ContentType,@Data)";
        //                using (SqlCommand cmd = new SqlCommand(query))
        //                {
        //                    cmd.Connection = con;
        //                    cmd.Parameters.AddWithValue("@Name", filename);
        //                    cmd.Parameters.AddWithValue("@ContentType", contentType);
        //                    cmd.Parameters.AddWithValue("@Data", bytes);
        //                    con.Open();
        //                    cmd.ExecuteNonQuery();
        //                    con.Close();
        //                }
        //            }


//                }

//            }
//            Response.Redirect(Request.Url.AbsoluteUri);
//        }

//        protected void DownloadFile(object sender, EventArgs e)
//        {
//            int Name = int.Parse((sender as LinkButton).CommandArgument);
//            byte[] bytes;
//            string filename, contentType;
//            string constr = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
//            using (SqlConnection con = new SqlConnection(constr))
//            {
//                using (SqlCommand cmd = new SqlCommand())

//                {

//                    cmd.CommandText = "select Name,ContentType,Data from  tblFiles where Name=@Name";
//                    cmd.Parameters.AddWithValue("@Name", Name);
//                    cmd.Connection = con;
//                    con.Open();
//                    using (SqlDataReader str = cmd.ExecuteReader())
//                    {
//                        str.Read();
//                        bytes = (byte[])str["Data"];
//                        contentType = str["contentType"].ToString();
//                        filename = str["Name"].ToString();
//                    }
//                    con.Close();
//                }
//            }
//            Response.Clear();
//            Response.Buffer = true;
//            Response.Charset = "";
//            Response.Cache.SetCacheability(HttpCacheability.NoCache);
//            Response.ContentType = contentType;
//            Response.AppendHeader("Content-Disposition", "attachment;filename=" + filename);
//            Response.BinaryWrite(bytes);
//            Response.Flush();
//            Response.End();

//        }
//    }
//}  





//        protected void Upload(object sender, EventArgs e)
//        {

//        }
//    }
//}





//con = new SqlConnection(Application["Constr"].ToString());
//cmd = new SqlCommand();
//if (!IsPostBack)
//    dis();
//////if (!IsPostBack)
//{
//    this.BindGrid();
//}
//DataTable dt = new DataTable();
//dt.Columns.Add("File", typeof(string));
//dt.Columns.Add("Size", typeof(string));
//dt.Columns.Add("Type", typeof(string));




//foreach (string strfile in Directory.GetFiles(Server.MapPath("~/Data")))
//{
//    FileInfo fi = new FileInfo(strfile);
//    dt.Rows.Add(fi.Name, fi.Length, GetFileTypeByExtension(fi.Extension));
//}
//GridView1.DataSource = dt;
//GridView1.DataBind();
//if (!IsPostBack)

//{

//    if (Session["GridData"] != null)

//    {

//GridView1.DataSource = Session["GridData"]; GridView1.DataBind();


//public void dis()
//{
//    con.Open();
//    cmd=new SqlCommand("dis",con);
//    cmd.CommandType= CommandType.StoredProcedure;
//    SqlDataReader dataReader = cmd.ExecuteReader();
//    GridView1.DataSource = dataReader;
//    GridView1.DataBind();
//    dataReader.Close();
//    con.Close();

//}
//string filename = string.Empty;
////public void dis()
//{
//    con.Open();
//    cmd= new SqlCommand("dis",con);
//    cmd.CommandType= CommandType.StoredProcedure;
//    SqlDataReader dr= cmd.ExecuteReader();
//    GridView1.DataSource=dr;
//    GridView1.DataBind();
//    dr.Close();
//    con.Close();
//}
////private void LoadFiles()
//{
//    string uploadFolder = Server.MapPath("~/UploadedFiles/");
//    if (Directory.Exists(uploadFolder))
//    {
//        var files = Directory.GetFiles(uploadFolder);
//        var fileList = new System.Collections.Generic.List<FileItem>();

//        foreach (var file in files)
//        {
//            fileList.Add(new FileItem
//            {
//                FileName = Path.GetFileName(file),
//                FilePath = "~/UploadedFiles/" + Path.GetFileName(file)
//            });
//        }

//        repFiles.DataSource = fileList;
//        repFiles.DataBind();
//    }
//}

//public class FileItem
//{
//    public string FileName { get; set; }
//    public string FilePath { get; set; }
//}

//protected void LinkButton1_Command(object sender, CommandEventArgs e)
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

//protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
//{

//    if (e.CommandName != string.Empty)
//    {
//        if (lblFilename.Text.EndsWith(".txt"))
//        {
//            Response.ContentType = "application/txt";
//        }
//        else if (lblFilename.Text.EndsWith(".pdf"))
//        {
//            Response.ContentType = "application/pdf";
//        }
//        else if (lblFilename.Text.EndsWith(".docx"))
//        {
//            Response.ContentType = "application/docx";
//        }
//        else
//        {
//            Response.ContentType = "image/jpg";
//        }

//        string filePath = e.CommandName;

//        Response.AddHeader("Content-Disposition", "attachment;filename=\"" + filePath + "\"");
//        Response.TransmitFile(Server.MapPath(filePath));
//        Response.End();
//    }
//}

//private void DownloadData(string column1Value)
//    {
//        // Set the response headers for downloading
//        Response.Clear();
//        Response.Buffer = true;
//        Response.ContentType = "application/csv";
//        Response.AddHeader("content-disposition", "attachment;filename=GridData.csv");
//        Response.Charset = "";

//        // Example: Write some data to CSV based on the column value (you can fetch more data here)
//        StringWriter sw = new StringWriter();
//        sw.WriteLine("Column1,Column2"); // CSV headers

//        // Example data
//        sw.WriteLine($"{column1Value},Example Value"); // Here you can add logic to fetch relevant data

//        // Write the CSV data to the response stream
//        Response.Output.Write(sw.ToString());
//        Response.Flush();
//        Response.End();
//    }

//    protected void OnLnkDownload_Click(object sender, EventArgs e)
//    {
//        if (lblFilename.Text == "Download")
//        {
//            if (lblFilename.Text.EndsWith(".txt"))
//            {
//                Response.ContentType = "application/txt";
//            }
//            else if (lblFilename.Text.EndsWith(".pdf"))
//            {
//                Response.ContentType = "application/pdf";
//            }
//            else if (lblFilename.Text.EndsWith(".docx"))
//            {
//                Response.ContentType = "application/docx";
//            }
//            else
//            {
//                Response.ContentType = "image/jpg";
//            }

//            string filePath = lblFilename.Text;

//            Response.AddHeader("Content-Disposition", "attachment;filename=\"" + filePath + "\"");
//            Response.TransmitFile(Server.MapPath(filePath));
//            Response.End();
//        }


//    }

//    protected void OnLnkUpload_Click(object sender, EventArgs e)
//    {
//        filename = Path.GetFileName(fileUpload1.PostedFile.FileName);
//        fileUpload1.SaveAs(Server.MapPath("Data/" + filename));

//        Response.Write("File uploaded sucessfully.");
//        lblFilename.Text = "Data/" + fileUpload1.FileName;
//    }

//    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
//    {
//        if (e.CommandArgument == "DownloadFile")
//        {
//            // Get the UID of the selected row (from CommandArgument)
//            int uid = Convert.ToInt32(e.CommandArgument);

//            // Call a method to get the file path from the database or other source based on the UID
//            string filePath = GetFilePathByUID(uid);

//            if (!string.IsNullOrEmpty(filePath) && File.Exists(filePath))
//            {
//                // Set the response to trigger a download
//                Response.Clear();
//                Response.ContentType = "application/octet-stream"; // For binary file download
//                Response.AppendHeader("Content-Disposition", "attachment; filename=" + Path.GetFileName(filePath));
//                Response.TransmitFile(Server.MapPath("_Application/Data/") + e.CommandArgument);
//                Response.End();
//            }
//            else
//            {
//                // Handle the case where the file is not found
//                Response.Write("<script>alert('File not found or invalid path');</script>");
//            }
//        }
//    }

//    // Example method to get the file path based on the UID (replace with actual logic)
//    private string GetFilePathByUID(int uid)
//    {
//        // Example: Assume the file path is stored in the database.
//        // Retrieve the file path from the database or your storage solution based on the UID
//        // Here, we'll just return a dummy path for illustration:

//        // Example: assuming the files are stored on the server's "Uploads" folder.
//        string fileDirectory = Server.MapPath("~/Uploads/");

//        // Retrieve the file name based on the UID from the database (replace this with actual DB logic)
//        string fileName = "file" + uid + ".pdf"; // Replace this with actual file name retrieval logic

//        string fullPath = Path.Combine(fileDirectory, fileName);
//        return fullPath;
//    }

//    protected void uploadData(object sender, EventArgs e)
//    {

//    }
//}
//}


// string filename = string.Empty;


//private void BindGrid()
//{
//    con = new SqlConnection(Application["Constr"].ToString());

//    //string constr = ConfigurationManager.ConnectionStrings["Constr"].ConnectionString;
//    using (SqlConnection con = new SqlConnection())
//    { con.Open();
//        using (SqlCommand cmd = new SqlCommand())
//        {
//            //cmd.Connection = con;
//           // cmd.CommandText = "select top 10 * from customers";
//            using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
//            {
//                DataTable dt = new DataTable();
//                sda.Fill(dt);
//                GridView1.DataSource = dt;
//                GridView1.DataBind();
//                con.Open();
//            }
//        }
//    }
//}
//    private string GetFileTypeByExtension(string extension)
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
//    }


//}

//    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
//{
//    Session["EditIndex"] = GridView1.EditIndex;
//    if (e.CommandName == "Download")
//    { 
//        Response.Clear();
//        Response.ContentType = "Applcation/octect-stream";
//        Response.AppendHeader("Content-disposition", "Filename" + e.CommandArgument);
//        Response.TransmitFile(Server.MapPath("~/Data/") + e.CommandArgument);
//        Response.End();
//    }


//}

//protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
//{

//}

//    protected void OnLnkUpload_Click(object sender, EventArgs e)
//    {
//        filename = Path.GetFileName(fileUpload1.PostedFile.FileName);
//        fileUpload1.SaveAs(Server.MapPath("Data/" + filename));

//        Response.Write("File uploaded sucessfully.");
//        lblFilename.Text = "Data/" + fileUpload1.FileName;
//        Session["files"] = fileUpload1.FileName;
//    }

//    protected void OnLnkDownload_Click(object sender, EventArgs e)
//    {
//        if (lblFilename.Text != string.Empty)
//        {
//            if (lblFilename.Text.EndsWith(".txt"))
//            {
//                Response.ContentType = "application/txt";
//            }
//            else if (lblFilename.Text.EndsWith(".pdf"))
//            {
//                Response.ContentType = "application/pdf";
//            }
//            else if (lblFilename.Text.EndsWith(".docx"))
//            {
//                Response.ContentType = "application/docx";
//            }
//            else
//            {
//                Response.ContentType = "image/jpg";
//            }

//            string filePath = lblFilename.Text;

//            Response.AddHeader("Content-Disposition", "attachment;filename=\"" + filePath + "\"");
//            Response.TransmitFile(Server.MapPath(filePath));
//            Response.End();
//        }
//    }

//    protected void repFiles_ItemCommand(object source, RepeaterCommandEventArgs e)
//    {

//    }
//}




//cmd = new SqlCommand("SELECT *from student1 ", con);
//con.Open();
//SqlDataReader dr = cmd.ExecuteReader();
//GridView1.DataSource = dr;
//GridView1.DataBind();
//dr.Close();
//con.Close();
//}


//protected void drpteacher_SelectedIndexChanged(object sender, EventArgs e)
//{
//    //string mainconn = ConfigurationManager.ConnectionStrings["constring"].ConnectionString;
//    con = new SqlConnection(Application["Constr"].ToString());
//    string sqlquery = "select * from student1" + drpteacher.SelectedItem.Text + "'";
//    con.Open();
//    SqlDataReader dr = cmd.ExecuteReader();
//    DataTable dt = new DataTable();
//    GvUpload.DataSource = dr;
//    GvUpload.DataBind();
//    dr.Close();
//    con.Close();
//}



//protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
//    {
//        Session["EditIndex"] = GridView1.EditIndex;
//        if (e.CommandName == "Download")
//        {
//            Response.Clear();
//            Response.ContentType = "Applcation/octect-stream";
//            Response.AppendHeader("Content-disposition", "Filename" + e.CommandArgument);
//            Response.TransmitFile(Server.MapPath("~/Data/") + e.CommandArgument);
//            Response.End();
//        }




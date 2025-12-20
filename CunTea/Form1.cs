using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace CunTea
{
    public partial class Form1 : Form
    {
        public bool IsAdmin = false;
        public string CurrentUser { get; set; } = "";

        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {
            if (!IsAdmin)
            {
                if (tabControl1.TabPages.Contains(tabPage2))
                {
                    tabControl1.TabPages.Remove(tabPage2);
                }

                if (tabControl1.TabPages.Contains(tabLog))
                {
                    tabControl1.TabPages.Remove(tabLog);
                }

                this.Text = "Fashion Manager";
            }
            else
            {
                this.Text = "Fashion Manager - Administrador";
            }

            // CarregarDadosFeed();
            LoadGeneralOptions();

            //Event Info
            txtEventSearch.AutoCompleteMode = AutoCompleteMode.SuggestAppend;
            txtEventSearch.AutoCompleteSource = AutoCompleteSource.CustomSource;
            LoadEventAutoComplete();
            LoadEventInfoOptions();

            //Model Info

            txtModelSearch.AutoCompleteMode = AutoCompleteMode.SuggestAppend;
            txtModelSearch.AutoCompleteSource = AutoCompleteSource.CustomSource;
            LoadModelAutoComplete();
            LoadModelInfoOptions();

            //Collections Info
            txtCollectionSearch.AutoCompleteMode = AutoCompleteMode.SuggestAppend;
            txtCollectionSearch.AutoCompleteSource = AutoCompleteSource.CustomSource;
            LoadCollectionAutoComplete();
            LoadCollectionInfoOptions();

            //Brands Info
            txtSearchBrand.AutoCompleteMode = AutoCompleteMode.SuggestAppend;
            txtSearchBrand.AutoCompleteSource = AutoCompleteSource.CustomSource;
            LoadMarcaAutoComplete();
            LoadMarcaInfoOptions();
            

        }



        /*=================== 
         * 
         * GENERAL FEED 
         * 
         ===================*/
        private void LoadGeneralOptions()
        {
            cbTableSelector.Items.Clear();
            cbTableSelector.Items.Add("Events");
            cbTableSelector.Items.Add("Brands");
            cbTableSelector.Items.Add("Models");
            cbTableSelector.Items.Add("Collections");
            cbTableSelector.Items.Add("Stylists");

            cbTableSelector.SelectedIndex = 0; // optional: default selection
        }

        private void LoadGeneralData(string selected)
        {
            string sql = "";
            switch (selected)
            {
                case "Events":
                    sql = "SELECT * FROM Evento"; 
                    break;
                case "Brands":
                    sql = "SELECT * FROM Marca";
                    break;
                case "Models":
                    sql = "SELECT * FROM Modelo";
                    break;
                case "Collections":
                    sql = "SELECT * FROM Colecao";
                    break;
                case "Stylists":
                    sql = "SELECT * FROM Estilista";
                    break;
                default:
                    return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(sql, cn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    dgvGeneral.DataSource = dt;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar dados: " + ex.Message);
                }
            }
        }

        private void cbTableSelector_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (cbTableSelector.SelectedItem != null)
            {
                LoadGeneralData(cbTableSelector.SelectedItem.ToString());
            }
        }


        /*=================== 
         * 
         * EVENTS FEED
         * 
         ===================*/

        private void LoadEventAutoComplete()
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";
            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("SELECT descricao FROM Evento", cn);
                SqlDataReader reader = cmd.ExecuteReader();

                AutoCompleteStringCollection collection = new AutoCompleteStringCollection();
                while (reader.Read())
                {
                    collection.Add(reader["descricao"].ToString());
                }

                txtEventSearch.AutoCompleteCustomSource = collection;
            }
        }

        private void LoadEventInfoOptions()
        {
            cbSelectEventInfo.Items.Clear();
            cbSelectEventInfo.Items.Add("Modelos");
            cbSelectEventInfo.Items.Add("Coleções");
            cbSelectEventInfo.Items.Add("Looks");
            cbSelectEventInfo.Items.Add("Roupas");
            cbSelectEventInfo.Items.Add("Estilistas");
            cbSelectEventInfo.Items.Add("All");

            cbSelectEventInfo.SelectedIndex = 0; // default selection
        }

        private void SearchEventInfo(string eventName, string infoType)
        {
            string sql = "";

            // Map ComboBox selection to SQL or view
            switch (infoType)
            {
                case "Modelos":
                    sql = @"SELECT DISTINCT descricao AS Evento, Modelo
                            FROM AllEventInfo
                            WHERE descricao LIKE @eventName";
                    break;

                case "Coleções":
                    sql = @"SELECT DISTINCT descricao AS Evento, Coleção
                            FROM  AllEventInfo
                            WHERE descricao LIKE @eventName
                            ";
                    break;
                case "Looks":
                    sql = @"SELECT DISTINCT descricao AS Evento, Look
                            FROM AllEventInfo
                            WHERE descricao LIKE @eventName";
                    break;
                case "Roupas":
                    sql = @"SELECT descricao AS Evento, Roupa
                            FROM  AllEventInfo
                            WHERE descricao LIKE @eventName";
                    break;
                case "Estilistas":
                    sql = @"SELECT DISTINCT descricao AS Evento, Estilista
                            FROM  AllEventInfo
                            WHERE descricao LIKE @eventName
                            ";
                    break;
                case "All":
                    sql = @"SELECT descricao AS Evento, Modelo, Coleção, Look, Roupa, Estilista
                            FROM AllEventInfo
                            WHERE descricao LIKE @eventName
                            ";
                    break;
                default:
                    return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand(sql, cn);
                    cmd.Parameters.AddWithValue("@eventName", "%" + eventName + "%");

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    dgvEventInfo.DataSource = dt;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar dados: " + ex.Message);
                }
            }
        }


        private void btnSearchEventInfo_Click(object sender, EventArgs e)
        {
            string eventName = txtEventSearch.Text.Trim();
            string infoType = cbSelectEventInfo.SelectedItem?.ToString();

            // Validate input before searching
            if (string.IsNullOrEmpty(eventName))
            {
                MessageBox.Show("Please enter an event name.");
                return;
            }

            if (string.IsNullOrEmpty(infoType))
            {
                MessageBox.Show("Please select the type of info to display.");
                return;
            }

            // Run the search
            SearchEventInfo(eventName, infoType);
        }



        /*=================== 
         * 
         * MODELS FEED
         * 
         ===================*/

        private void LoadModelAutoComplete()
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101; Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("SELECT nome FROM Modelo", cn);
                SqlDataReader reader = cmd.ExecuteReader();

                AutoCompleteStringCollection collection = new AutoCompleteStringCollection();
                while (reader.Read())
                {
                    collection.Add(reader["nome"].ToString());
                }

                txtModelSearch.AutoCompleteCustomSource = collection;
            }
        }

        private void LoadModelInfoOptions()
        {
            cbSelectModelInfo.Items.Clear();
            cbSelectModelInfo.Items.Add("Eventos");
            cbSelectModelInfo.Items.Add("Coleções");
            cbSelectModelInfo.Items.Add("Looks");
            cbSelectModelInfo.Items.Add("Roupas");
            cbSelectModelInfo.Items.Add("Marcas");
            cbSelectModelInfo.Items.Add("All");

            cbSelectModelInfo.SelectedIndex = 0;
        }

        private void SearchModelInfo(string modelName, string infoType)
        {
            string sql = "";

            switch (infoType)
            {
                case "Eventos":
                    sql = @"SELECT DISTINCT nome AS Modelo, Evento
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;

                case "Coleções":
                    sql = @"SELECT DISTINCT nome AS Modelo, Coleção
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;

                case "Looks":
                    sql = @"SELECT DISTINCT nome AS Modelo, Look
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;

                case "Roupas":
                    sql = @"SELECT DISTINCT nome AS Modelo, Roupa
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;

                case "Marcas":
                    sql = @"SELECT DISTINCT nome AS Modelo, Marca
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;

                case "All":
                    sql = @"SELECT DISTINCT nome AS Modelo, Followers, Marca, Evento, Coleção, Look, Roupa, Estilista
                    FROM AllModelInfo
                    WHERE nome LIKE @modelName";
                    break;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand(sql, cn);
                cmd.Parameters.AddWithValue("@modelName", "%" + modelName + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dgvModelInfo.DataSource = dt;
            }
        }

        private void btnSearchModelInfo_Click(object sender, EventArgs e)
        {
            string modelName = txtModelSearch.Text.Trim();
            string infoType = cbSelectModelInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(modelName))
            {
                MessageBox.Show("Please enter a model name.");
                return;
            }

            SearchModelInfo(modelName, infoType);
        }
        private void FollowModel()
        {
            string modelName = txtModelSearch.Text.Trim();

            if (string.IsNullOrEmpty(modelName))
            {
                MessageBox.Show("Please enter a model name to follow.");
                return;
            }

            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();

                // Get the model's ID
                int modelId;
                using (SqlCommand cmd = new SqlCommand("SELECT id FROM Modelo WHERE nome = @nome", cn))
                {
                    cmd.Parameters.AddWithValue("@nome", modelName);
                    object result = cmd.ExecuteScalar();
                    if (result == null)
                    {
                        MessageBox.Show("Model not found.");
                        return;
                    }
                    modelId = Convert.ToInt32(result);
                }

                // Call stored procedure
                using (SqlCommand cmd = new SqlCommand("sp_FollowModel", cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", CurrentUser);
                    cmd.Parameters.AddWithValue("@ModelId", modelId);

                    SqlParameter returnParam = new SqlParameter("@ReturnVal", SqlDbType.Int);
                    returnParam.Direction = ParameterDirection.ReturnValue;
                    cmd.Parameters.Add(returnParam);

                    cmd.ExecuteNonQuery();

                    int status = (int)returnParam.Value;

                    if (status == 0)
                    {
                        MessageBox.Show($"You unfollowed {modelName}.");
                        label32.Text = "Did you like this model? Follow them!";
                        FollowModelBtn.Text = "👤+";
                    }
                    else if (status == 1)
                    {
                        MessageBox.Show($"You are now following {modelName}! 💙");
                        label32.Text = "You already follow this model!";
                        FollowModelBtn.Text = "👤-";
                    }
                }

                string infoType = cbSelectModelInfo.SelectedItem?.ToString();

                if (string.IsNullOrEmpty(modelName))
                {
                    MessageBox.Show("Please enter a model name.");
                    return;
                }

                SearchModelInfo(modelName, infoType);
            }
        }



        private void btnFollowModel_Click(object sender, EventArgs e)
        {
            FollowModel();
        }



        /*=================== 
         * 
         * COLLECTIONS FEED
         * 
         ===================*/

        private void LoadCollectionAutoComplete()
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("SELECT nome FROM Colecao", cn);
                SqlDataReader reader = cmd.ExecuteReader();

                AutoCompleteStringCollection collection = new AutoCompleteStringCollection();
                while (reader.Read())
                {
                    collection.Add(reader["nome"].ToString());
                }

                txtCollectionSearch.AutoCompleteCustomSource = collection;
            }
        }

        private void LoadCollectionInfoOptions()
        {
            cbSelectCollectionInfo.Items.Clear();
            cbSelectCollectionInfo.Items.Add("Modelos");
            cbSelectCollectionInfo.Items.Add("Looks");
            cbSelectCollectionInfo.Items.Add("Roupas");
            cbSelectCollectionInfo.Items.Add("Estilistas");
            cbSelectCollectionInfo.Items.Add("All");

            cbSelectCollectionInfo.SelectedIndex = 4;
        }

        private void SearchCollectionInfo(string collectionName, string infoType)
        {
            string sql = "";

            switch (infoType)
            {
                case "Modelos":
                    sql = @"SELECT DISTINCT nome AS Coleção, Modelo
                    FROM AllCollectionInfo
                    WHERE nome LIKE @collectionName";
                    break;

                case "Looks":
                    sql = @"SELECT DISTINCT nome AS Coleção, Look, LookLikes, idLook
                    FROM AllCollectionInfo
                    WHERE nome LIKE @collectionName";
                    break;

                case "Roupas":
                    sql = @"SELECT DISTINCT nome AS Coleção, Roupa
                    FROM AllCollectionInfo
                    WHERE nome LIKE @collectionName";
                    break;

                case "Estilistas":
                    sql = @"SELECT DISTINCT nome AS Coleção, Estilista, EstilistaFollowers, idEstilista
                    FROM AllCollectionInfo
                    WHERE nome LIKE @collectionName";
                    break;

                case "All":
                    sql = @"SELECT DISTINCT nome AS Coleção, CollectionLikes, Estilista, EstilistaFollowers, idEstilista, Modelo, Look, LookLikes, idLook, Roupa
                    FROM AllCollectionInfo
                    WHERE nome LIKE @collectionName";
                    break;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand(sql, cn);
                cmd.Parameters.AddWithValue("@collectionName", "%" + collectionName + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dgvCollectionInfo.DataSource = dt;
                if (dgvCollectionInfo.Columns.Contains("idLook"))
                {
                    dgvCollectionInfo.Columns["idLook"].Visible = false;
                }

                if (dgvCollectionInfo.Columns.Contains("idEstilista"))
                {
                    dgvCollectionInfo.Columns["idEstilista"].Visible = false;
                }

            }
        }

        private void btnSearchCollectionInfo_Click(object sender, EventArgs e)
        {
            string collectionName = txtCollectionSearch.Text.Trim();
            string infoType = cbSelectCollectionInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(collectionName))
            {
                MessageBox.Show("Please enter a collection name.");
                return;
            }

            SearchCollectionInfo(collectionName, infoType);
        }



        private void LikeCollection()
        {
            string collectionName = txtCollectionSearch.Text.Trim();

            if (string.IsNullOrEmpty(collectionName))
            {
                MessageBox.Show("Please enter a collection name.");
                return;
            }

            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();

                int collectionId;
                using (SqlCommand cmd = new SqlCommand(
                    "SELECT id FROM Colecao WHERE nome = @nome", cn))
                {
                    cmd.Parameters.AddWithValue("@nome", collectionName);
                    object result = cmd.ExecuteScalar();

                    if (result == null)
                    {
                        MessageBox.Show("Collection not found.");
                        return;
                    }

                    collectionId = Convert.ToInt32(result);
                }

                using (SqlCommand cmd = new SqlCommand("sp_LikeCollection", cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", CurrentUser);
                    cmd.Parameters.AddWithValue("@CollectionId", collectionId);

                    SqlParameter returnParam = new SqlParameter();
                    returnParam.Direction = ParameterDirection.ReturnValue;
                    cmd.Parameters.Add(returnParam);

                    cmd.ExecuteNonQuery();

                    int result = (int)returnParam.Value;

                    if (result == 1)
                    {
                        MessageBox.Show("❤️ You liked this collection!");
                        LikeCollectionBtn.Text = "❤︎";
                    }

                    else
                    {
                        MessageBox.Show("💔 You removed your like.");
                        LikeCollectionBtn.Text = "♡";
                    }
                }
            }
        }


        private void btnLikeCollection_Click(object sender, EventArgs e)
        {
            LikeCollection();

            string collectionName = txtCollectionSearch.Text.Trim();
            string infoType = cbSelectCollectionInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(collectionName))
            {
                MessageBox.Show("Please enter a collection name.");
                return;
            }

            SearchCollectionInfo(collectionName, infoType);
        }





        private void btnLikeLook_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            if (!dgvCollectionInfo.Columns.Contains("idLook"))
            {
                MessageBox.Show("Look is not included in the table!");
                return;
            }

            if (dgvCollectionInfo.CurrentCell == null)
            {
                MessageBox.Show("Please select a look.");
                return;
            }

            int lookId = Convert.ToInt32(
                dgvCollectionInfo.CurrentRow.Cells["idLook"].Value
            );

            ToggleLikeLook(lookId);

            string collectionName = txtCollectionSearch.Text.Trim();
            string infoType = cbSelectCollectionInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(collectionName))
            {
                MessageBox.Show("Please enter a collection name.");
                return;
            }

            SearchCollectionInfo(collectionName, infoType);
        }

        private void ToggleLikeLook(int lookId)
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";
            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();

                SqlCommand cmd = new SqlCommand("sp_LikeLook", cn);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Username", CurrentUser);
                cmd.Parameters.AddWithValue("@LookId", lookId);

                SqlParameter returnParam = new SqlParameter();
                returnParam.Direction = ParameterDirection.ReturnValue;
                cmd.Parameters.Add(returnParam);

                cmd.ExecuteNonQuery();

                int result = (int)returnParam.Value;

                if (result == 1)
                {
                    MessageBox.Show("❤️ You liked this look!");
                    LikeLookBtn.Text = "❤︎";
                }

                else
                {
                    MessageBox.Show("💔 You removed your like.");
                    LikeLookBtn.Text = "♡";
                }
            }
        }

        private void FollowEstilista()
        {
            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            if (dgvCollectionInfo.CurrentCell == null)
            {
                MessageBox.Show("Please select an estilista.");
                return;
            }

            if (!dgvCollectionInfo.Columns.Contains("idEstilista"))
            {
                MessageBox.Show("Stylist is not included in the table!");
                return;
            }

            int estilistaId = Convert.ToInt32(
                dgvCollectionInfo.CurrentRow.Cells["idEstilista"].Value
            );

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();

                using (SqlCommand cmd = new SqlCommand("sp_FollowStylist", cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", CurrentUser);
                    cmd.Parameters.AddWithValue("@StylistId", estilistaId);

                    SqlParameter returnParam = new SqlParameter();
                    returnParam.Direction = ParameterDirection.ReturnValue;
                    cmd.Parameters.Add(returnParam);

                    cmd.ExecuteNonQuery();

                    int result = (int)returnParam.Value;

                    if (result == 1)
                    {
                        MessageBox.Show($"You are now following this stylist! 💙");
                        FollowStylistBtn.Text = "👤-";
                    }

                    else
                    {
                        MessageBox.Show($"You unfollowed this stylist! 💔");
                        FollowStylistBtn.Text = "👤+";
                    }
                        
                }
            }
        }

        private void btnFollowEstilista_Click(object sender, EventArgs e)
        {
            FollowEstilista();

            string collectionName = txtCollectionSearch.Text.Trim();
            string infoType = cbSelectCollectionInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(collectionName))
            {
                MessageBox.Show("Please enter a collection name.");
                return;
            }

            SearchCollectionInfo(collectionName, infoType);
        }

        /*=================== 
         * 
         * MARCAS FEED
         * 
         ===================*/

        private void LoadMarcaAutoComplete()
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand("SELECT nome FROM Marca", cn);
                SqlDataReader reader = cmd.ExecuteReader();

                AutoCompleteStringCollection collection = new AutoCompleteStringCollection();
                while (reader.Read())
                {
                    collection.Add(reader["nome"].ToString());
                }

                txtSearchBrand.AutoCompleteCustomSource = collection;
            }
        }

        private void LoadMarcaInfoOptions()
        {
            cbSelectBrandInfo.Items.Clear();
            cbSelectBrandInfo.Items.Add("Eventos");
            cbSelectBrandInfo.Items.Add("Coleções");
            cbSelectBrandInfo.Items.Add("Estilistas");
            cbSelectBrandInfo.Items.Add("Modelos");
            cbSelectBrandInfo.Items.Add("All");

            cbSelectBrandInfo.SelectedIndex = 4;
        }

        private void SearchMarcaInfo(string marcaName, string infoType)
        {
            string sql = "";

            switch (infoType)
            {
                case "Eventos":
                    sql = @"SELECT DISTINCT nome AS Marca, Evento
                    FROM AllBrandInfo
                    WHERE nome LIKE @marcaName";
                    break;

                case "Coleções":
                    sql = @"SELECT DISTINCT nome AS Marca, Coleção
                    FROM AllBrandInfo
                    WHERE nome LIKE @marcaName";
                    break;

                case "Estilistas":
                    sql = @"SELECT DISTINCT nome AS Marca, Estilista
                    FROM AllBrandInfo
                    WHERE nome LIKE @marcaName";
                    break;

                case "Modelos":
                    sql = @"SELECT DISTINCT nome AS Marca, Modelo
                    FROM AllBrandInfo
                    WHERE nome LIKE @marcaName";
                    break;

                case "All":
                    sql = @"SELECT DISTINCT nome AS Marca, Followers, Evento, Coleção, Estilista
                    FROM AllBrandInfo
                    WHERE nome LIKE @marcaName";
                    break;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();
                SqlCommand cmd = new SqlCommand(sql, cn);
                cmd.Parameters.AddWithValue("@marcaName", "%" + marcaName + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dgvBrandInfo.DataSource = dt;
            }
        }

        private void btnSearchMarcaInfo_Click(object sender, EventArgs e)
        {
            string marcaName = txtSearchBrand.Text.Trim();
            string infoType = cbSelectBrandInfo.SelectedItem?.ToString();

            if (string.IsNullOrEmpty(marcaName))
            {
                MessageBox.Show("Please enter a brand name.");
                return;
            }

            SearchMarcaInfo(marcaName, infoType);
        }

        private void btnFollowMarca_Click(object sender, EventArgs e)
        {
            string marcaName = txtSearchBrand.Text.Trim();

            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            if (string.IsNullOrEmpty(marcaName))
            {
                MessageBox.Show("Please enter a brand name.");
                return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                cn.Open();

                int marcaId;
                using (SqlCommand cmd = new SqlCommand("SELECT id FROM Marca WHERE nome = @nome", cn))
                {
                    cmd.Parameters.AddWithValue("@nome", marcaName);
                    object result = cmd.ExecuteScalar();
                    if (result == null)
                    {
                        MessageBox.Show("Brand not found.");
                        return;
                    }
                    marcaId = Convert.ToInt32(result);
                }

                using (SqlCommand cmd = new SqlCommand("sp_FollowMarca", cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Username", CurrentUser);
                    cmd.Parameters.AddWithValue("@MarcaId", marcaId);

                    SqlParameter returnParam = new SqlParameter("@ReturnVal", SqlDbType.Int);
                    returnParam.Direction = ParameterDirection.ReturnValue;
                    cmd.Parameters.Add(returnParam);

                    cmd.ExecuteNonQuery();

                    int status = (int)returnParam.Value;
                    if (status == 1)
                        MessageBox.Show($"You are now following {marcaName}! 💙");
                    else
                        MessageBox.Show($"You unfollowed {marcaName}.");
                }

                string infoType = cbSelectBrandInfo.SelectedItem?.ToString();

                if (string.IsNullOrEmpty(marcaName))
                {
                    MessageBox.Show("Please enter a brand name.");
                    return;
                }

                SearchMarcaInfo(marcaName, infoType);
            }
        }
























        private void btnAddMarca_Click(object sender, EventArgs e)
        {
            ExecutarSPCriacao("sp_criarMarca", cmd => {
                cmd.Parameters.AddWithValue("@Nome", txtMarcaNome.Text);
                cmd.Parameters.AddWithValue("@Sede", txtMarcaSede.Text);
                cmd.Parameters.AddWithValue("@DataCriacao", dptMarcaData.Value); 
            }, "Marca criada!");

            txtMarcaNome.Clear(); txtMarcaSede.Clear();
        }

        private void btnAddModelo_Click(object sender, EventArgs e)
        {
            ExecutarSPCriacao("sp_criarModelo", cmd => {
                cmd.Parameters.AddWithValue("@Nome", txtModeloName.Text);
                cmd.Parameters.AddWithValue("@Tipo", txtModeloTipo.Text);
                cmd.Parameters.AddWithValue("@Idade", int.Parse(txtModeloIdade.Text));
                cmd.Parameters.AddWithValue("@Origem", txtModeloOrigem.Text);
            }, "Modelo criado!");

            txtModeloName.Clear(); txtModeloTipo.Clear(); txtModeloOrigem.Clear(); txtModeloIdade.Clear();
        }

        private void btnAddEstilista_Click(object sender, EventArgs e)
        {
            ExecutarSPCriacao("sp_criarEstilista", cmd => {
                cmd.Parameters.AddWithValue("@Nome", txtEstilistaName.Text);
                if (string.IsNullOrEmpty(txtEstilistaIdMarca.Text))
                    cmd.Parameters.AddWithValue("@IdMarca", DBNull.Value);
                else
                    cmd.Parameters.AddWithValue("@IdMarca", int.Parse(txtEstilistaIdMarca.Text));
            }, "Estilista criado!");

            txtEstilistaName.Clear(); txtEstilistaIdMarca.Clear();
        }

        private void btnAddEvento_Click(object sender, EventArgs e)
        {
            ExecutarSPCriacao("sp_criarEvento", cmd => {
                cmd.Parameters.AddWithValue("@IdMarca", int.Parse(txtEventoIdMarca.Text));
                cmd.Parameters.AddWithValue("@Ano", int.Parse(txtEventoAno.Text));
                cmd.Parameters.AddWithValue("@Epoca", txtEventoEpoca.Text);
                cmd.Parameters.AddWithValue("@Local", txtEventoLocal.Text);
                cmd.Parameters.AddWithValue("@Descricao", txtEventoDesc.Text);
            }, "Evento criado!");

            txtEventoIdMarca.Clear(); txtEventoAno.Clear(); txtEventoEpoca.Clear(); txtEventoDesc.Clear(); txtEventoLocal.Clear();
        }

        private void btnAddColecao_Click(object sender, EventArgs e)
        {
            ExecutarSPCriacao("sp_criarColecao", cmd => {
                cmd.Parameters.AddWithValue("@NomeColecao", txtColecaoNome.Text);
                cmd.Parameters.AddWithValue("@IdEvento", int.Parse(txtColecaoIdEvento.Text));
                cmd.Parameters.AddWithValue("@IdMarca", int.Parse(txtColecaoIdMarca.Text));
            }, "Coleção criada!");

            txtColecaoIdEvento.Clear(); txtColecaoNome.Clear(); txtColecaoIdMarca.Clear();
        }

        private void ExecutarSPCriacao(string spName, Action<SqlCommand> addParameters, string successMessage)
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";
            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand(spName, cn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    addParameters(cmd); 
                    cmd.ExecuteNonQuery();
                    MessageBox.Show(successMessage);
                }
                catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
            }
        }

        private void RunDeleteSP(string spName, string paramName, string idValue)
        {
            if (string.IsNullOrEmpty(idValue)) { MessageBox.Show("Insere o ID!"); return; }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand(spName, cn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue(paramName, int.Parse(idValue));

                    int rows = cmd.ExecuteNonQuery();
                    if (rows > 0) MessageBox.Show("Eliminado com sucesso!");
                    else MessageBox.Show("ID não encontrado.");
                }
                catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
            }
        }

        private void btnDelMarca_Click(object sender, EventArgs e)
        {
            RunDeleteSP("sp_eliminarMarca", "@Id", txtDelIdMarca.Text);
            txtDelIdMarca.Clear();
        }

        private void btnDelModelo_Click(object sender, EventArgs e)
        {
            RunDeleteSP("sp_eliminarModelo", "@Id", txtDelIdModelo.Text);
            txtDelIdModelo.Clear();
        }

        private void btnDelEstilista_Click(object sender, EventArgs e)
        {
            RunDeleteSP("sp_eliminarEstilista", "@Id", txtDelIdEstilista.Text);
            txtDelIdEstilista.Clear();
        }

        private void btnDelColecao_Click(object sender, EventArgs e)
        {
            RunDeleteSP("sp_eliminarColecao", "@Id", txtDelIdColecao.Text);
            txtDelIdColecao.Clear();
        }

        private void btnDelEvento_Click(object sender, EventArgs e)
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand("sp_eliminarEvento", cn);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@IdEvento", int.Parse(txtDelEventoId.Text));
                    cmd.Parameters.AddWithValue("@IdMarca", int.Parse(txtDelEventoIdMarca.Text));

                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Evento eliminado!");

                    txtDelEventoId.Clear();
                    txtDelEventoIdMarca.Clear();
                }
                catch (Exception ex) { MessageBox.Show("Erro: " + ex.Message); }
            }
        }

        private void btnAddLook_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtLookDesc.Text) || string.IsNullOrEmpty(txtLookColecaoId.Text))
            {
                MessageBox.Show("Preenche pelo menos a Descrição e o ID da Coleção!");
                return;
            }

            ExecutarSPCriacao("sp_criarLook", cmd => {
                cmd.Parameters.AddWithValue("@Descricao", txtLookDesc.Text);
                cmd.Parameters.AddWithValue("@IdColecao", int.Parse(txtLookColecaoId.Text));

                if (string.IsNullOrWhiteSpace(txtLookModeloId.Text))
                {
                    cmd.Parameters.AddWithValue("@IdModelo", DBNull.Value);
                }
                else
                {
                    cmd.Parameters.AddWithValue("@IdModelo", int.Parse(txtLookModeloId.Text));
                }

            }, "Look criado com sucesso!");

            txtLookDesc.Clear();
            txtLookColecaoId.Clear();
            txtLookModeloId.Clear();
        }

        private void AtualizarListaComentarios()
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    string sql = "SELECT * FROM udf_FiltrarTea(@User, @Evento)";
                    SqlCommand cmd = new SqlCommand(sql, cn);

                    if (string.IsNullOrWhiteSpace(filtrarUser.Text))
                        cmd.Parameters.AddWithValue("@User", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@User", filtrarUser.Text);

                    if (string.IsNullOrWhiteSpace(filtrarEvent.Text))
                        cmd.Parameters.AddWithValue("@Evento", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@Evento", filtrarEvent.Text);

                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    viewComments.DataSource = dt; 
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar comentários: " + ex.Message);
                }
            }

            viewComments.Columns["idComentario"].Visible = false;
        }

        private void filtrarUser_TextChanged(object sender, EventArgs e)
        {
            AtualizarListaComentarios();
        }

        private void filtrarEvent_TextChanged(object sender, EventArgs e)
        {
            AtualizarListaComentarios();
        }

        private void tabControl1_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (tabControl1.SelectedTab == abaTea) 
            {
                AtualizarListaComentarios();
            }
            else if (tabControl1.SelectedTab == tabMinhaArea) { 
                CarregarMinhaAreaTotal();
            }
            else if (tabControl1.SelectedTab == tabLog)
            {
                CarregarLogs();
            }
        }
        private void CarregarMinhaAreaTotal()
        {
            if (string.IsNullOrEmpty(CurrentUser)) return;

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    SqlCommand cmdWritten = new SqlCommand("SELECT * FROM udf_myComments(@User)", cn);
                    cmdWritten.Parameters.AddWithValue("@User", CurrentUser);
                    DataTable dtWritten = new DataTable();
                    new SqlDataAdapter(cmdWritten).Fill(dtWritten);
                    viewMyComments.DataSource = dtWritten;

                    SqlCommand cmdLiked = new SqlCommand("SELECT * FROM udf_commentsLiked(@User)", cn);
                    cmdLiked.Parameters.AddWithValue("@User", CurrentUser);
                    DataTable dtLiked = new DataTable();
                    new SqlDataAdapter(cmdLiked).Fill(dtLiked);
                    viewLiked.DataSource = dtLiked;

                    SqlCommand cmdSegue = new SqlCommand("SELECT COUNT(*) FROM Segue WHERE username = @User", cn);
                    cmdSegue.Parameters.AddWithValue("@User", CurrentUser);
                    int countMarcas = (int)cmdSegue.ExecuteScalar();

                    lblFollowing.Text = "Following: " + countMarcas;

                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar Minha Área: " + ex.Message);
                }
            }
        }

        private void CarregarLogs()
        {
            if (!IsAdmin) return;

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();
                    string sql = "SELECT * FROM LogRemocoes ORDER BY data_remocao DESC";

                    SqlDataAdapter da = new SqlDataAdapter(sql, cn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    viewLog.DataSource = dt;

                    viewLog.AutoSizeColumnsMode = DataGridViewAutoSizeColumnsMode.Fill;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar logs: " + ex.Message);
                }
            }
        }

        private void darLike_Click(object sender, EventArgs e)
        {
            if (viewComments.CurrentRow == null) return;
            if (string.IsNullOrEmpty(CurrentUser)) { MessageBox.Show("Erro: User vazio"); return; }

            try
            {
                var valorId = viewComments.CurrentRow.Cells["idComentario"].Value;
                if (valorId == null) return;
                int idComentario = Convert.ToInt32(valorId);

                string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

                using (SqlConnection cn = new SqlConnection(connectionString))
                {
                    cn.Open();
                    SqlCommand cmd = new SqlCommand("sp_DarLikeComentario", cn);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@IdComentario", idComentario);
                    cmd.Parameters.AddWithValue("@Username", CurrentUser);
                    cmd.ExecuteNonQuery();
                }

                AtualizarListaComentarios();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Erro Like/Dislike: " + ex.Message);
            }
        }
        private void AddComment()
        {
            string commentText = txtComment.Text.Trim();

            // Placeholder protection
            if (string.IsNullOrEmpty(commentText))
            {
                MessageBox.Show("Please write a comment.");
                return;
            }

            if (string.IsNullOrEmpty(CurrentUser))
            {
                MessageBox.Show("User not logged in!");
                return;
            }

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    using (SqlCommand cmd = new SqlCommand("sp_AddComment", cn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.AddWithValue("@Username", CurrentUser);
                        cmd.Parameters.AddWithValue("@Texto", commentText);

                        cmd.ExecuteNonQuery();
                    }

                    MessageBox.Show("💬 Comment added!");
                }
                catch (SqlException ex)
                {
                    // Check for the specific trigger error
                    if (ex.Number == 80085) // matches THROW error code
                    {
                        MessageBox.Show("⚠️ ALERT: BAD WORD DETECTED! YOU NASTY! ⚠️");
                    }
                    else
                    {
                        MessageBox.Show("Error adding comment: " + ex.Message);
                    }
                }
                catch (Exception ex)
                {
                    // Catch any other unexpected errors
                    MessageBox.Show("Unexpected error: " + ex.Message);
                }
            }
        }


        private void btnAddComment_Click(object sender, EventArgs e)
        {
            AddComment();
            AtualizarListaComentarios();
        }

        private void RemoveSelectedMyComment()
        {
            // Make sure a row is selected
            if (viewMyComments.CurrentRow == null)
            {
                MessageBox.Show("Please select a comment to remove.");
                return;
            }

            // Get the comment ID from the selected row
            var valorId = viewMyComments.CurrentRow.Cells["idComentario"].Value;
            if (valorId == null)
            {
                MessageBox.Show("Could not find comment ID.");
                return;
            }

            int idComentario = Convert.ToInt32(valorId);

            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;
        Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    using (SqlCommand cmd = new SqlCommand("sp_RemoveComment", cn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.AddWithValue("@IdComentario", idComentario);
                        cmd.Parameters.AddWithValue("@Username", CurrentUser); // optional, if SP checks ownership

                        cmd.ExecuteNonQuery();
                    }

                    MessageBox.Show("✅ Comment removed successfully.");
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Error removing comment: " + ex.Message);
                }
            }

            // Refresh comments
            CarregarMinhaAreaTotal();
        }

        // Button click handler
        private void btnRemoveMyComment_Click(object sender, EventArgs e)
        {
            RemoveSelectedMyComment();
        }



        /*=================== 
         * 
         * TRENDINGS FEED
         * 
         ===================*/

        private void LoadTopTrending(string tipo, int topN)
        {
            string connectionString = @"Data Source=tcp:mednat.ieeta.pt\SQLSERVER,8101;Initial Catalog=p1g2;User ID=p1g2;Password=baddie250602!;TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    string sql = "SELECT * FROM udf_TopTrending(@Tipo, @Num)";
                    SqlCommand cmd = new SqlCommand(sql, cn);
                    cmd.Parameters.AddWithValue("@Tipo", tipo);
                    cmd.Parameters.AddWithValue("@Num", topN);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    dgvTrending.DataSource = dt; // Assumes you have a DataGridView called dgvTrending

                    // Optional: hide ID columns if present
                    if (dt.Columns.Contains("tipo"))
                        dgvTrending.Columns["tipo"].Visible = false;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro ao carregar top trendings: " + ex.Message);
                }
            }
        }

        private void btnTopModels_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumTop.Text.Trim(), out int topN) || topN <= 0 || topN > 100)
            {
                topN = 3;
            }

            LoadTopTrending("Modelo", topN);
        }

        private void btnTopBrands_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumTop.Text.Trim(), out int topN) || topN <= 0 || topN > 100)
            {
                topN = 3;
            }

            LoadTopTrending("Marca", topN);
        }

        private void btnTopCollections_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumTop.Text.Trim(), out int topN) || topN <= 0 || topN > 100)
            {
                topN = 3;
            }

            LoadTopTrending("Colecao", topN);
        }

        private void btnTopLooks_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumTop.Text.Trim(), out int topN) || topN <= 0 || topN > 100)
            {
                topN = 3;
            }

            LoadTopTrending("Look", topN);
        }

        private void btnTopStylists_Click(object sender, EventArgs e)
        {
            if (!int.TryParse(txtNumTop.Text.Trim(), out int topN) || topN <= 0 || topN > 100)
            {
                topN = 3;
            }

            LoadTopTrending("Estilista", topN);
        }



    }
}
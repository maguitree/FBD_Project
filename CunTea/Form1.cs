using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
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
                    sql = @"SELECT descricao AS Evento, nome AS Modelo
                            FROM ModeloEvento
                            WHERE descricao LIKE @eventName";
                    break;

                case "Coleções":
                    sql = @"SELECT descricao AS Evento, nome AS Coleção
                            FROM ColecaoEvento
                            WHERE descricao LIKE @eventName
                            ";
                    break;
                case "Looks":
                    sql = @"SELECT descricao AS Evento, look
                            FROM LookEvento
                            WHERE descricao LIKE @eventName";
                    break;
                case "Roupas":
                    sql = @"SELECT descricao AS Evento, nome AS Roupa
                            FROM RoupaEvento
                            WHERE descricao LIKE @eventName";
                    break;
                case "Estilistas":
                    sql = @"SELECT descricao AS Evento, nome AS Estilista
                            FROM EstilistaEvento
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
                    sql = @"SELECT descricao AS Evento, Modelo, Coleção, Look, Roupa, Estilista
                            FROM AllEventInfo
                            WHERE descricao LIKE @eventName
                            ";
                    break;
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
                    sql = @"SELECT nome AS Modelo, descricao AS Evento
                    FROM ModeloEvento
                    WHERE nome LIKE @modelName";
                    break;

                case "Coleções":
                    sql = @"SELECT nome AS Modelo, Coleção
                    FROM ModeloColecao
                    WHERE nome LIKE @modelName";
                    break;

                case "Looks":
                    sql = @"SELECT nome AS Modelo, Look
                    FROM ModeloLook
                    WHERE nome LIKE @modelName";
                    break;

                case "Roupas":
                    sql = @"SELECT nome AS Modelo, Roupa
                    FROM ModeloRoupa
                    WHERE nome LIKE @modelName";
                    break;

                case "Marcas":
                    sql = @"SELECT nome AS Modelo, Marca
                    FROM ModeloMarca
                    WHERE nome LIKE @modelName";
                    break;

                case "All":
                    sql = @"SELECT nome AS Modelo, Followers, Marca, Evento, Coleção, Look, Roupa, Estilista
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
                        MessageBox.Show($"You already follow {modelName}.");
                    else if (status == 1)
                        MessageBox.Show($"You are now following {modelName}! 💙");
                }
            }
        }



        private void btnFollowModel_Click(object sender, EventArgs e)
        {
            FollowModel();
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
    }
}
using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace CunTea
{
    public partial class Form1 : Form
    {
        public bool IsAdmin = false;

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
                this.Text = "Fashion Manager - Visitante";
            }
            else
            {
                this.Text = "Fashion Manager - Administrador";
            }

            string connectionString = @"Data Source = tcp:mednat.ieeta.pt\SQLSERVER,8101; Initial Catalog = p1g2; Persist Security Info = True; User ID = p1g2; Password=baddie250602!; TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    string sql = "SELECT * FROM Modelo"; //aqui colocamos as views, udfs, tudo oq criarmos no sql server
                    SqlCommand cmd = new SqlCommand(sql, cn);

                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    dgvFeed.DataSource = dt;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro: " + ex.Message);
                }
            }
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {

        }

        private void tabPage1_Click(object sender, EventArgs e)
        {

        }
    }
}


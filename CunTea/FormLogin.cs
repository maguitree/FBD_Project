using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient; // Não te esqueças disto!

namespace CunTea
{
    public partial class FormLogin : Form
    {
        public FormLogin()
        {
            InitializeComponent();
        }

        // ESTA ERA A PARTE QUE FALTAVA
        private void btnLogin_Click(object sender, EventArgs e)
        {
            // A tua Connection String (Copiei do teu Form1)
            string connectionString = @"Data Source = tcp:mednat.ieeta.pt\SQLSERVER,8101; Initial Catalog = p1g2; Persist Security Info = True; User ID = p1g2; Password=baddie250602!; TrustServerCertificate=True";

            using (SqlConnection cn = new SqlConnection(connectionString))
            {
                try
                {
                    cn.Open();

                    SqlCommand cmd = new SqlCommand("sp_login", cn);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@username", txtUser.Text);
                    cmd.Parameters.AddWithValue("@password", txtPass.Text);

                    object result = cmd.ExecuteScalar();

                    // Se result for -1 ou null, o login falhou
                    if (result != null )
                    {
                        int isAdmin = Convert.ToInt32(result);
                        bool eAdmin = (isAdmin == 1);

                        this.Hide(); 

                        Form1 formPrincipal = new Form1();
                        formPrincipal.IsAdmin = eAdmin;
                        formPrincipal.CurrentUser = txtUser.Text;
                        formPrincipal.ShowDialog();

                        this.Close(); 
                    }
                    else
                    {
                        MessageBox.Show("Username ou Password errados!");
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Erro de conexão: " + ex.Message);
                }
            }
        }

        // Esta função vazia serve para corrigir aquele erro antigo, caso ainda apareça
        private void textBox1_TextChanged(object sender, EventArgs e)
        {
        }
    }
}
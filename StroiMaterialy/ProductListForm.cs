using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace StroiMaterialy
{
    public partial class ProductListForm : Form
    {
        private readonly string _fullName;
        private readonly string _role;
        private bool _logoutPressed = false;

        public ProductListForm(string fullName, string role)
        {
            InitializeComponent();
            _fullName = fullName;
            _role = role;
            lblUser.Text = fullName;
            LoadProducts();
        }

        private void LoadProducts()
        {
            try
            {
                using (SqlConnection conn = DatabaseHelper.GetConnection())
                {
                    conn.Open();
                    string query = @"SELECT p.article  AS article,
                                            p.name     AS name,
                                            c.name     AS category,
                                            m.name     AS manufacturer,
                                            s.name     AS supplier,
                                            p.price    AS price,
                                            u.name     AS unit,
                                            p.stock_quantity AS stock_quantity,
                                            p.discount AS discount
                                     FROM Products p
                                     JOIN Categories    c ON p.category_id    = c.category_id
                                     JOIN Manufacturers m ON p.manufacturer_id = m.manufacturer_id
                                     JOIN Suppliers     s ON p.supplier_id    = s.supplier_id
                                     JOIN Units         u ON p.unit_id        = u.unit_id";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        adapter.Fill(dt);
                        dgvProducts.DataSource = dt;
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка загрузки данных: " + ex.Message, "Ошибка",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void btnLogout_Click(object sender, EventArgs e)
        {
            _logoutPressed = true;
            LoginForm loginForm = new LoginForm();
            loginForm.Show();
            this.Close();
        }

        protected override void OnFormClosed(FormClosedEventArgs e)
        {
            base.OnFormClosed(e);
            if (!_logoutPressed)
                Application.Exit();
        }
    }
}

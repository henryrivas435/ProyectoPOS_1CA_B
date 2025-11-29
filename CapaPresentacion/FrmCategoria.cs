using ProyectoPOS_1CA_B.CapaNegocio;
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace ProyectoPOS_1CA_B.CapaPresentacion
{
    public partial class FrmCategoria : Form
    {
        CategoriaBLL bll = new CategoriaBLL();

        int categoriaID = 0;  // Guarda el ID seleccionado
        string Modo = "Nuevo"; // Nuevo o Editar


        public FrmCategoria()
        {
            InitializeComponent();
        }

        private void FrmCategoria_Load(object sender, EventArgs e)
        {
            CargarDatos();
            HabilitarBotones();


        }

        //METODO PARA HABILITAR BOTONES EDITAR Y ELIMINAR
        void HabilitarBotones()
        {
            btnEditar.Enabled = false;
            btnEliminar.Enabled = false;
            dgvCategoria.ClearSelection();
            dgvCategoria.SelectionChanged += (s, e) =>
            {
                bool filaSeleccionada = dgvCategoria.SelectedRows.Count > 0;
                btnEditar.Enabled = filaSeleccionada;
                btnEliminar.Enabled = filaSeleccionada;
            };
        }


        void CargarDatos()
        {
            dgvCategoria.DataSource = bll.Listar();
            dgvCategoria.ClearSelection();
            categoriaID = 0;   // Reiniciar ID seleccionado

        }

        private void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            dgvCategorias.DataSource = bll.Buscar(txtBuscar.Text);

        }

        private void dgvCategorias_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            dgvCategorias.DataSource = bll.Buscar(txtBuscar.Text);

        }
        //BOTON NUEVO EVENTO CLICK
        private void btnNuevo_Click(object sender, EventArgs e)
        {

            if (categoriaID == 0)
            {
                MessageBox.Show("Seleccione una categoría",
                   "Información",
                   MessageBoxButtons.OK,
                   MessageBoxIcon.Information);
                return;
            }

            if (categoriaID == 0)
            {
                MessageBox.Show("Seleccione una categoría",
                   "Información",
                   MessageBoxButtons.OK,
                   MessageBoxIcon.Information);
                return;
            }
            FrmCategoriaGestion frm = new FrmCategoriaGestion();
            
        }
        //MODO EDITAR
        private void btnEditar_Click(object sender, EventArgs e)
        {
            frm.Modo = "Editar";
            frm.Id = categoriaID;

            // Pasar información desde el DGV
            frm.Nombre = dgvCategorias.CurrentRow.Cells["Nombre"].Value.ToString();
            frm.Descripcion = dgvCategorias.CurrentRow.Cells["Descripcion"].Value.ToString();

            frm.ShowDialog();
            CargarDatos();
        }
        //BOTON ELIMINAR
        private void btnEliminar_Click(object sender, EventArgs e)
        {
            if (categoriaID == 0)
            {
                MessageBox.Show("Seleccione una categoría",
                   "Información",
                   MessageBoxButtons.OK,
                   MessageBoxIcon.Information);
                return;

            }
            // Abrir formulario de eliminación
            FrmCategoriaEliminar frm = new FrmCategoriaEliminar();

            frm.Id = categoriaID;
            frm.Nombre = dgvCategorias.CurrentRow.Cells["Nombre"].Value.ToString();
            frm.Descripcion = dgvCategorias.CurrentRow.Cells["Descripcion"].Value.ToString();

            frm.ShowDialog();
            CargarDatos();
        }

        private void btnCerrar_Click(object sender, EventArgs e)
        {
            Close();
        }
    }
}




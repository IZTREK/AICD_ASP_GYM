using Modelo; // Importante para usar mis clases del otro proyecto
using System;
using System.Web.UI.WebControls;

namespace Crud_WebForms
{
    public partial class Aparatos : System.Web.UI.Page
    {
        Aparato aparatoObj;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verifico que no sea una recarga (PostBack) para llenar el grid al inicio
            if (!IsPostBack)
            {
                aparatoObj = new Aparato();
                aparatoObj.gridAparatos(gridAparatos);
            }
        }

        // Botón AGREGAR
        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            aparatoObj = new Aparato();
            // Mando llamar mi método agregar enviando lo que escribí en las cajas
            int ejecuta = aparatoObj.agregarAparato(txtNombre.Text, txtGrupo.Text, Convert.ToInt32(txtCantidad.Text));

            if (ejecuta > 0)
            {
                aparatoObj.gridAparatos(gridAparatos); // Actualizo el grid
                lblMensaje.Text = "Aparato Agregado Correctamente";
                Limpiar();
            }
            else
            {
                lblMensaje.Text = "Error: No se pudo agregar";
            }
        }

        // Evento al dar clic en SELECCIONAR en el Grid
        protected void gridAparatos_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Paso los datos del renglón seleccionado a las cajas de texto
            // Cells[2] es ID, Cells[3] es Nombre, etc. 
            txtNombre.Text = System.Web.HttpUtility.HtmlDecode(gridAparatos.SelectedRow.Cells[1].Text);
            txtGrupo.Text = System.Web.HttpUtility.HtmlDecode(gridAparatos.SelectedRow.Cells[2].Text);
            txtCantidad.Text = System.Web.HttpUtility.HtmlDecode(gridAparatos.SelectedRow.Cells[3].Text);
        }

        // Botón ACTUALIZAR
        protected void btnActualizar_Click(object sender, EventArgs e)
        {
            // Verifico que haya seleccionado algo del grid
            if (gridAparatos.SelectedValue != null)
            {
                aparatoObj = new Aparato();
                // Obtengo el ID oculto en DataKeyNames
                int id = Convert.ToInt32(gridAparatos.SelectedValue);

                int ejecuta = aparatoObj.actualizarAparato(id, txtNombre.Text, txtGrupo.Text, Convert.ToInt32(txtCantidad.Text));

                if (ejecuta > 0)
                {
                    aparatoObj.gridAparatos(gridAparatos);
                    lblMensaje.Text = "Aparato Modificado";
                    Limpiar();
                }
                else
                {
                    lblMensaje.Text = "No se pudo modificar";
                }
            }
        }

        // Evento al dar clic en ELIMINAR en el Grid
        protected void gridAparatos_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            aparatoObj = new Aparato();
            // Obtengo el ID usando e.Keys con el nombre exacto de mi llave primaria
            int id = Convert.ToInt32(e.Keys["id_aparato"]);

            int ejecuta = aparatoObj.eliminarAparato(id);

            if (ejecuta > 0)
            {
                aparatoObj.gridAparatos(gridAparatos);
                lblMensaje.Text = "Aparato Eliminado";
                Limpiar();
            }
            else
            {
                lblMensaje.Text = "No se pudo eliminar";
            }
        }

        // Evento que programo para el botón de búsqueda
        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            // Instancio mi objeto de la clase Aparato para acceder a los métodos
            aparatoObj = new Aparato();

            // Verifico si escribí algo en la caja de texto de búsqueda
            if (!string.IsNullOrEmpty(txtBusqueda.Text))
            {
                // Si hay texto, ejecuto mi método de búsqueda específica y actualizo el GridView
                gridAparatos.DataSource = aparatoObj.buscarAparato(txtBusqueda.Text);
                gridAparatos.DataBind();
                lblMensaje.Text = "Resultados encontrados para: " + txtBusqueda.Text;
            }
            else
            {
                // Si la caja está vacía, cargo nuevamente todo el inventario completo (Consulta General)
                aparatoObj.gridAparatos(gridAparatos);
                lblMensaje.Text = "Mostrando todo el inventario nuevamente";
            }
        }

        // Evento para el botón de LIMPIAR CAMPOS
        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            // Llamo a mi método auxiliar para borrar el texto de las cajas
            Limpiar();
            lblMensaje.Text = "Formulario limpio, listo para capturar nuevo aparato.";
        }

        // Evento para el botón de VER TODO (Resetear búsqueda)
        protected void btnVerTodo_Click(object sender, EventArgs e)
        {
            // Borro lo que haya escrito en el buscador
            txtBusqueda.Text = "";

            // Instancio mi objeto y cargo de nuevo la tabla completa sin filtros
            aparatoObj = new Aparato();
            aparatoObj.gridAparatos(gridAparatos);

            // Le aviso al usuario que está viendo todo el inventario de nuevo
            lblMensaje.Text = "Mostrando todo el inventario completo.";
        }

        // Método auxiliar para limpiar las cajas
        private void Limpiar()
        {
            txtNombre.Text = "";
            txtGrupo.Text = "";
            txtCantidad.Text = "";
            gridAparatos.SelectedIndex = -1;
        }


    }
}
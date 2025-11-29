<%@ Page Title="Gimnasio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Aparatos.aspx.cs" Inherits="Crud_WebForms.Aparatos" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Oswald:wght@400;700&family=Roboto:wght@400;500&display=swap');

        .gym-container {
            font-family: 'Roboto', sans-serif;
            background-color: #f8f9fa;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            margin-top: 20px;
        }

        .gym-title {
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            font-weight: 700;
            color: #212529;
            border-bottom: 4px solid #d63384;
            display: inline-block;
            margin-bottom: 30px;
        }

        .gym-label {
            font-weight: 500;
            color: #495057;
            text-transform: uppercase;
            font-size: 0.85rem;
            letter-spacing: 1px;
        }

        .gym-input {
            border: 2px solid #ced4da;
            border-radius: 5px;
            padding: 10px;
            font-size: 1rem;
            transition: all 0.3s;
        }
        .gym-input:focus {
            border-color: #d63384;
            box-shadow: none;
        }

        .btn-gym {
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            letter-spacing: 1px;
            padding: 10px 25px;
            border: none;
            transition: transform 0.2s;
        }
        .btn-gym:hover { transform: translateY(-2px); }
        .btn-add { background-color: #0d6efd; color: white; }
        .btn-update { background-color: #198754; color: white; }
        .btn-clean { background-color: #6c757d; color: white; } 

        .gym-grid {
            margin-top: 20px;
            border: none;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
        }
        .gym-grid th {
            background-color: #212529;
            color: white;
            font-family: 'Oswald', sans-serif;
            text-transform: uppercase;
            font-weight: 400;
            letter-spacing: 1px;
            border: none;
            padding: 15px;
        }
        .gym-grid td {
            background-color: white;
            border-bottom: 1px solid #dee2e6;
            padding: 12px;
            vertical-align: middle;
        }
        .gym-grid tr:hover td { background-color: #f1f3f5; }
        
        .btn-table {
            border-radius: 20px;
            padding: 5px 15px;
            font-size: 0.8rem;
            font-weight: 600;
        }
    </style>

    <div class="gym-container">
        
        <h2 class="gym-title">Control de Aparatos</h2>
        
        <div class="row">
            <div class="col-md-4 mb-3">
                <asp:Label ID="lblNombre" runat="server" Text="Nombre del Aparato" CssClass="gym-label"></asp:Label>
                <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control gym-input" placeholder="Ej. Caminadora Pro"></asp:TextBox>
            </div>

            <div class="col-md-4 mb-3">
                <asp:Label ID="lblGrupo" runat="server" Text="Grupo Muscular" CssClass="gym-label"></asp:Label>
                <asp:TextBox ID="txtGrupo" runat="server" CssClass="form-control gym-input" placeholder="Ej. Cardio / Pierna"></asp:TextBox>
            </div>

            <div class="col-md-4 mb-3">
                <asp:Label ID="lblCantidad" runat="server" Text="Existencias" CssClass="gym-label"></asp:Label>
                <asp:TextBox ID="txtCantidad" runat="server" CssClass="form-control gym-input" TextMode="Number" placeholder="0"></asp:TextBox>
            </div>
        </div>

        <div class="row mt-3 mb-5">
            <div class="col-12 text-end">
                <asp:Label ID="lblMensaje" runat="server" CssClass="me-3 fw-bold text-muted"></asp:Label>
                
                <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar Campos" CssClass="btn btn-gym btn-clean me-2" OnClick="btnLimpiar_Click" />
                
                <asp:Button ID="btnAgregar" runat="server" Text="Registrar Aparato" CssClass="btn btn-primary btn-gym btn-add" OnClick="btnAgregar_Click" />
                <asp:Button ID="btnActualizar" runat="server" Text="Guardar Cambios" CssClass="btn btn-success btn-gym btn-update" OnClick="btnActualizar_Click" />
            </div>
        </div>

        <div class="row align-items-end">
            <div class="col-md-7">
                <h4 class="gym-title" style="border-bottom: 2px solid #0dcaf0; font-size: 1.2rem; margin-bottom: 0;">
                    Inventario Actual
                </h4>
            </div>
            <div class="col-md-5">
                <div class="input-group">
                    <asp:TextBox ID="txtBusqueda" runat="server" CssClass="form-control" placeholder="Buscar por nombre..."></asp:TextBox>
                    <asp:Button ID="btnBuscar" runat="server" Text="🔍 Buscar" CssClass="btn btn-info text-white" OnClick="btnBuscar_Click" />
                    <asp:Button ID="btnVerTodo" runat="server" Text="🔄 Ver Todo" CssClass="btn btn-secondary text-white" OnClick="btnVerTodo_Click" />
                </div>
            </div>
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gridAparatos" runat="server" AutoGenerateColumns="False" 
                CssClass="table gym-grid" GridLines="None"
                DataKeyNames="id_aparato"
                OnSelectedIndexChanged="gridAparatos_SelectedIndexChanged"
                OnRowDeleting="gridAparatos_RowDeleting">
                
                <Columns>
                    <asp:BoundField DataField="id_aparato" HeaderText="ID" ItemStyle-Width="50px" ItemStyle-Font-Bold="true" />
                    <asp:BoundField DataField="nombre" HeaderText="Aparato" />
                    <asp:BoundField DataField="grupo_muscular" HeaderText="Zona / Grupo" />
                    <asp:BoundField DataField="cantidad" HeaderText="Stock" ItemStyle-Font-Bold="true" />

                    <asp:TemplateField HeaderText="Acciones" ItemStyle-HorizontalAlign="Center">
                        <ItemTemplate>
                            <asp:Button ID="btn_Seleccionar" runat="server" CausesValidation="False" CommandName="Select"
                                Text="Editar" CssClass="btn btn-info text-white btn-table me-2" />
                            
                            <asp:Button ID="btn_Eliminar" runat="server" CausesValidation="False" CommandName="Delete"
                                Text="Borrar" CssClass="btn btn-danger btn-table" OnClientClick="return confirm('¿Seguro que deseas eliminar este aparato?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <EmptyDataTemplate>
                    <div class="alert alert-light text-center mt-3" role="alert">
                        <h4 class="alert-heading">Sin Resultados</h4>
                        <p>No se encontraron aparatos en la búsqueda.</p>
                    </div>
                </EmptyDataTemplate>

            </asp:GridView>
        </div>

    </div>

</asp:Content>
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using Proyecto_N2.Models;

namespace Proyecto_N2.Logic
{
    public class ReciclajeLogica
    {
        public List<MaterialReciclable> ListarMateriales()
        {
            var resultado = new List<MaterialReciclable>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Material_Listar", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new MaterialReciclable { MaterialID = (int)r["MaterialID"], Nombre = r["Nombre"].ToString(), Categoria = r["Categoria"].ToString(), PuntosPorKg = (int)r["PuntosPorKg"], Activo = (bool)r["Activo"] });
            }
            return resultado;
        }

        public List<UsuarioReciclaje> ListarUsuarios()
        {
            var resultado = new List<UsuarioReciclaje>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Usuario_Listar", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new UsuarioReciclaje { UsuarioID = (int)r["UsuarioID"], Nombre = r["Nombre"].ToString(), Correo = r["Correo"].ToString(), Telefono = r["Telefono"].ToString(), PuntosDisponibles = (int)r["PuntosDisponibles"], Activo = (bool)r["Activo"] });
            }
            return resultado;
        }

        public List<RegistroReciclaje> ListarRegistros()
        {
            var resultado = new List<RegistroReciclaje>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.RegistroReciclaje_Listar", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new RegistroReciclaje { RegistroID = (int)r["RegistroID"], UsuarioID = (int)r["UsuarioID"], NombreUsuario = r["NombreUsuario"].ToString(), MaterialID = (int)r["MaterialID"], NombreMaterial = r["NombreMaterial"].ToString(), CantidadKg = (decimal)r["CantidadKg"], FechaRegistro = (DateTime)r["FechaRegistro"], PuntosObtenidos = (int)r["PuntosObtenidos"], Observaciones = r["Observaciones"].ToString() });
            }
            return resultado;
        }

        public List<Recompensa> ListarRecompensas()
        {
            var resultado = new List<Recompensa>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Recompensa_Listar", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new Recompensa { RecompensaID = (int)r["RecompensaID"], Nombre = r["Nombre"].ToString(), Descripcion = r["Descripcion"].ToString(), PuntosNecesarios = (int)r["PuntosNecesarios"], Stock = (int)r["Stock"], Activa = (bool)r["Activa"] });
            }
            return resultado;
        }

        public List<Canje> ListarCanjes()
        {
            var resultado = new List<Canje>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Canje_Listar", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new Canje { CanjeID = (int)r["CanjeID"], UsuarioID = (int)r["UsuarioID"], NombreUsuario = r["NombreUsuario"].ToString(), RecompensaID = (int)r["RecompensaID"], NombreRecompensa = r["NombreRecompensa"].ToString(), FechaCanje = (DateTime)r["FechaCanje"], PuntosUsados = (int)r["PuntosUsados"], Estado = r["Estado"].ToString() });
            }
            return resultado;
        }

        public List<EstadisticaMaterial> ListarEstadisticasMaterial()
        {
            var resultado = new List<EstadisticaMaterial>();
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Estadisticas_PorMaterial", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open();
                using (var r = q.ExecuteReader()) while (r.Read()) resultado.Add(new EstadisticaMaterial { Material = r["Material"].ToString(), TotalKg = (decimal)r["TotalKg"], TotalPuntos = (int)r["TotalPuntos"] });
            }
            return resultado;
        }

        public EstadisticasReciclaje ObtenerResumen()
        {
            using (var c = Db.Connection()) using (var q = new SqlCommand("dbo.Estadisticas_Resumen", c))
            {
                q.CommandType = CommandType.StoredProcedure; c.Open(); using (var r = q.ExecuteReader())
                {
                    if (!r.Read()) return new EstadisticasReciclaje();
                    return new EstadisticasReciclaje { TotalRegistros = (int)r["TotalRegistros"], TotalKg = (decimal)r["TotalKg"], TotalPuntos = (int)r["TotalPuntos"] };
                }
            }
        }

        public void GuardarRegistro(RegistroReciclaje modelo)
        {
            Ejecutar("dbo.RegistroReciclaje_Guardar", p => { p.Add("@UsuarioID", SqlDbType.Int).Value = modelo.UsuarioID; p.Add("@MaterialID", SqlDbType.Int).Value = modelo.MaterialID; p.Add("@CantidadKg", SqlDbType.Decimal).Value = modelo.CantidadKg; p.Add("@FechaRegistro", SqlDbType.Date).Value = modelo.FechaRegistro.Date; p.Add("@Observaciones", SqlDbType.NVarChar, 300).Value = (object)modelo.Observaciones ?? DBNull.Value; });
        }

        public void RealizarCanje(int usuarioId, int recompensaId)
        {
            Ejecutar("dbo.Canje_Realizar", p => { p.Add("@UsuarioID", SqlDbType.Int).Value = usuarioId; p.Add("@RecompensaID", SqlDbType.Int).Value = recompensaId; });
        }

        private void Ejecutar(string procedimiento, Action<SqlParameterCollection> agregarParametros)
        {
            using (var c = Db.Connection()) using (var q = new SqlCommand(procedimiento, c))
            {
                q.CommandType = CommandType.StoredProcedure; agregarParametros(q.Parameters); c.Open(); q.ExecuteNonQuery();
            }
        }
    }
}

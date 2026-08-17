using System;
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class UsuarioReciclaje
    {
        public int UsuarioID { get; set; }
        [Required, StringLength(100)] public string Nombre { get; set; }
        [Required, EmailAddress, StringLength(150)] public string Correo { get; set; }
        [StringLength(30)] public string Telefono { get; set; }
        [DataType(DataType.Password)] public string Clave { get; set; }
        public int PuntosDisponibles { get; set; }
        public bool Activo { get; set; }
        public bool PuedeCanjear(int puntosNecesarios) { return Activo && puntosNecesarios > 0 && PuntosDisponibles >= puntosNecesarios; }
    }

    public class MaterialReciclable
    {
        public int MaterialID { get; set; }
        [Required, StringLength(80)] public string Nombre { get; set; }
        [Required, StringLength(80)] public string Categoria { get; set; }
        [Range(1, 10000)] public int PuntosPorKg { get; set; }
        public bool Activo { get; set; }
        public int CalcularPuntos(decimal cantidadKg) { if (!Activo || cantidadKg <= 0) return 0; return Convert.ToInt32(Math.Round(cantidadKg * PuntosPorKg, 0)); }
    }

    public class RegistroReciclaje
    {
        public int RegistroID { get; set; }
        [Required] public int UsuarioID { get; set; }
        public string NombreUsuario { get; set; }
        [Required] public int MaterialID { get; set; }
        public string NombreMaterial { get; set; }
        [Required] public decimal CantidadKg { get; set; }
        [DataType(DataType.Date)] public DateTime FechaRegistro { get; set; }
        public int PuntosObtenidos { get; set; }
        [StringLength(300)] public string Observaciones { get; set; }
    }

    public class Recompensa
    {
        public int RecompensaID { get; set; }
        [Required, StringLength(100)] public string Nombre { get; set; }
        [StringLength(300)] public string Descripcion { get; set; }
        [Range(1, 1000000)] public int PuntosNecesarios { get; set; }
        [Range(0, 1000000)] public int Stock { get; set; }
        public bool Activa { get; set; }
    }

    public class Canje
    {
        public int CanjeID { get; set; }
        public int UsuarioID { get; set; }
        public string NombreUsuario { get; set; }
        public int RecompensaID { get; set; }
        public string NombreRecompensa { get; set; }
        public DateTime FechaCanje { get; set; }
        public int PuntosUsados { get; set; }
        public string Estado { get; set; }
    }

    public class EstadisticasReciclaje
    {
        public int TotalRegistros { get; set; }
        public decimal TotalKg { get; set; }
        public int TotalPuntos { get; set; }
    }

    public class EstadisticaMaterial
    {
        public string Material { get; set; }
        public decimal TotalKg { get; set; }
        public int TotalPuntos { get; set; }
    }
}

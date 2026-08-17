using System;
using System.Web.Mvc;
using Proyecto_N2.Logic;
using Proyecto_N2.Models;

namespace Proyecto_N2.Controllers
{
    [Authorize]
    public class ReciclajeController : Controller
    {
        private readonly ReciclajeLogica logica = new ReciclajeLogica();

        public ActionResult Index()
        {
            ViewBag.Resumen = logica.ObtenerResumen();
            ViewBag.Registros = logica.ListarRegistros();
            ViewBag.EstadisticasMaterial = logica.ListarEstadisticasMaterial();
            return View();
        }

        public ActionResult Registrar()
        {
            ViewBag.Usuarios = new SelectList(logica.ListarUsuarios(), "UsuarioID", "Nombre");
            ViewBag.Materiales = new SelectList(logica.ListarMateriales(), "MaterialID", "Nombre");
            return View(new RegistroReciclaje { FechaRegistro = DateTime.Today });
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Registrar(RegistroReciclaje modelo)
        {
            if (modelo.CantidadKg <= 0)
            {
                ModelState.AddModelError("CantidadKg", "La cantidad debe ser mayor que cero.");
            }

            if (!ModelState.IsValid)
            {
                ViewBag.Usuarios = new SelectList(
                    logica.ListarUsuarios(),
                    "UsuarioID",
                    "Nombre",
                    modelo.UsuarioID);

                ViewBag.Materiales = new SelectList(
                    logica.ListarMateriales(),
                    "MaterialID",
                    "Nombre",
                    modelo.MaterialID);

                return View(modelo);
            }

            try
            {
                logica.GuardarRegistro(modelo);
                TempData["Mensaje"] = "Registro guardado y puntos agregados correctamente.";
                return RedirectToAction("Index");
            }
            catch (Exception ex)
            {
                ModelState.AddModelError("", ex.Message);

                ViewBag.Usuarios = new SelectList(
                    logica.ListarUsuarios(),
                    "UsuarioID",
                    "Nombre",
                    modelo.UsuarioID);

                ViewBag.Materiales = new SelectList(
                    logica.ListarMateriales(),
                    "MaterialID",
                    "Nombre",
                    modelo.MaterialID);

                return View(modelo);
            }
        }

        public ActionResult Recompensas()
        {
            ViewBag.Usuarios = new SelectList(
                logica.ListarUsuarios(),
                "UsuarioID",
                "Nombre");

            return View(logica.ListarRecompensas());
        }

        [HttpPost]
        [ValidateAntiForgeryToken]
        public ActionResult Canjear(int usuarioId, int recompensaId)
        {
            try
            {
                logica.RealizarCanje(usuarioId, recompensaId);
                TempData["Mensaje"] = "Canje realizado correctamente.";
            }
            catch (Exception ex)
            {
                TempData["Error"] = ex.Message;
            }

            return RedirectToAction("Recompensas");
        }

        public ActionResult Canjes()
        {
            return View(logica.ListarCanjes());
        }
    }
}

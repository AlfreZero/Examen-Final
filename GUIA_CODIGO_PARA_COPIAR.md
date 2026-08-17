# Guía para copiar manualmente el proyecto final

Esta guía contiene el código personalizado completo. La forma más segura es abrir el proyecto en Visual Studio y reemplazar o crear los archivos respetando exactamente las rutas indicadas.

## Orden recomendado

1. Ejecuta primero `Database/SistemaMantenimiento.sql` en SQL Server Management Studio.
2. Reemplaza `Web.config` y revisa la cadena `ConexionBD`.
3. Copia los modelos, la lógica y los controladores.
4. Copia las vistas y el CSS.
5. Registra los archivos nuevos en el `.csproj` si Visual Studio no los incluye automáticamente.
6. Ejecuta el proyecto y prueba el login con `admin@sistema.local` y `123456`.

## Código por archivo

### `Web.config`

```xml
<?xml version="1.0"?>
<configuration>
  <connectionStrings>
    <add name="ConexionBD" connectionString="Server=DESKTOP-36I7E5D\SQLEXPRESS;Database=SistemaMantenimiento;Integrated Security=True;TrustServerCertificate=True;" providerName="System.Data.SqlClient" />
  </connectionStrings>
  <system.web>
    <compilation debug="true" targetFramework="4.7.2" />
    <httpRuntime targetFramework="4.7.2" />
    <authentication mode="Forms">
      <forms loginUrl="~/Cuenta/Login" timeout="30" slidingExpiration="true" />
    </authentication>
    <authorization>
      <allow users="*" />
    </authorization>
    <pages>
      <namespaces>
        <add namespace="System.Web.Mvc" />
        <add namespace="System.Web.Mvc.Ajax" />
        <add namespace="System.Web.Mvc.Html" />
        <add namespace="System.Web.Routing" />
        <add namespace="Proyecto_N2" />
        <add namespace="Proyecto_N2.Models" />
      </namespaces>
    </pages>
  </system.web>
  <system.webServer>
    <validation validateIntegratedModeConfiguration="false" />
  </system.webServer>
</configuration>

```

### `Proyecto N2.csproj`

```xml
<?xml version="1.0" encoding="utf-8"?>
<Project ToolsVersion="15.0" DefaultTargets="Build" xmlns="http://schemas.microsoft.com/developer/msbuild/2003">
  <Import Project="..\packages\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.2.0.1\build\net46\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.props" Condition="Exists('..\packages\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.2.0.1\build\net46\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.props')" />
  <Import Project="$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props" Condition="Exists('$(MSBuildExtensionsPath)\$(MSBuildToolsVersion)\Microsoft.Common.props')" />
  <PropertyGroup>
    <Configuration Condition=" '$(Configuration)' == '' ">Debug</Configuration>
    <Platform Condition=" '$(Platform)' == '' ">AnyCPU</Platform>
    <ProductVersion>
    </ProductVersion>
    <SchemaVersion>2.0</SchemaVersion>
    <ProjectGuid>{336E1012-9553-4CAE-94B8-329D031EC961}</ProjectGuid>
    <ProjectTypeGuids>{349c5851-65df-11da-9384-00065b846f21};{fae04ec0-301f-11d3-bf4b-00c04f79efbc}</ProjectTypeGuids>
    <OutputType>Library</OutputType>
    <AppDesignerFolder>Properties</AppDesignerFolder>
    <RootNamespace>Proyecto_N2</RootNamespace>
    <AssemblyName>Proyecto N2</AssemblyName>
    <TargetFrameworkVersion>v4.7.2</TargetFrameworkVersion>
    <MvcBuildViews>false</MvcBuildViews>
    <UseIISExpress>true</UseIISExpress>
    <Use64BitIISExpress />
    <IISExpressSSLPort>44326</IISExpressSSLPort>
    <IISExpressAnonymousAuthentication />
    <IISExpressWindowsAuthentication />
    <IISExpressUseClassicPipelineMode />
    <UseGlobalApplicationHostFile />
    <NuGetPackageImportStamp>
    </NuGetPackageImportStamp>
  </PropertyGroup>
  <PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Debug|AnyCPU' ">
    <DebugSymbols>true</DebugSymbols>
    <DebugType>full</DebugType>
    <Optimize>false</Optimize>
    <OutputPath>bin\</OutputPath>
    <DefineConstants>DEBUG;TRACE</DefineConstants>
    <ErrorReport>prompt</ErrorReport>
    <WarningLevel>4</WarningLevel>
  </PropertyGroup>
  <PropertyGroup Condition=" '$(Configuration)|$(Platform)' == 'Release|AnyCPU' ">
    <DebugSymbols>true</DebugSymbols>
    <DebugType>pdbonly</DebugType>
    <Optimize>true</Optimize>
    <OutputPath>bin\</OutputPath>
    <DefineConstants>TRACE</DefineConstants>
    <ErrorReport>prompt</ErrorReport>
    <WarningLevel>4</WarningLevel>
  </PropertyGroup>
  <ItemGroup>
    <Reference Include="Microsoft.CSharp" />
    <Reference Include="System" />
    <Reference Include="System.Data" />
    <Reference Include="System.Drawing" />
    <Reference Include="System.Web.DynamicData" />
    <Reference Include="System.Web.Entity" />
    <Reference Include="System.Web.ApplicationServices" />
    <Reference Include="System.ComponentModel.DataAnnotations" />
    <Reference Include="System.Core" />
    <Reference Include="System.Data.DataSetExtensions" />
    <Reference Include="System.Xml.Linq" />
    <Reference Include="System.Web" />
    <Reference Include="System.Web.Extensions" />
    <Reference Include="System.Web.Abstractions" />
    <Reference Include="System.Web.Routing" />
    <Reference Include="System.Xml" />
    <Reference Include="System.Configuration" />
    <Reference Include="System.Web.Services" />
    <Reference Include="System.EnterpriseServices" />
    <Reference Include="Microsoft.Web.Infrastructure, Version=2.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.Web.Infrastructure.2.0.0\lib\net40\Microsoft.Web.Infrastructure.dll</HintPath>
    </Reference>
    <Reference Include="System.Net.Http">
    </Reference>
    <Reference Include="System.Net.Http.WebRequest">
    </Reference>
    <Reference Include="System.Web.Helpers, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.WebPages.3.2.9\lib\net45\System.Web.Helpers.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.Mvc, Version=5.2.9.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.Mvc.5.2.9\lib\net45\System.Web.Mvc.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.Optimization">
      <HintPath>..\packages\Microsoft.AspNet.Web.Optimization.1.1.3\lib\net40\System.Web.Optimization.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.Razor, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.Razor.3.2.9\lib\net45\System.Web.Razor.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.WebPages, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.WebPages.3.2.9\lib\net45\System.Web.WebPages.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.WebPages.Deployment, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.WebPages.3.2.9\lib\net45\System.Web.WebPages.Deployment.dll</HintPath>
    </Reference>
    <Reference Include="System.Web.WebPages.Razor, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35, processorArchitecture=MSIL">
      <Private>True</Private>
      <HintPath>..\packages\Microsoft.AspNet.WebPages.3.2.9\lib\net45\System.Web.WebPages.Razor.dll</HintPath>
    </Reference>
    <Reference Include="Newtonsoft.Json">
      <HintPath>..\packages\Newtonsoft.Json.13.0.3\lib\net45\Newtonsoft.Json.dll</HintPath>
    </Reference>
    <Reference Include="WebGrease">
      <Private>True</Private>
      <HintPath>..\packages\WebGrease.1.6.0\lib\WebGrease.dll</HintPath>
    </Reference>
    <Reference Include="Antlr3.Runtime">
      <Private>True</Private>
      <HintPath>..\packages\Antlr.3.5.0.2\lib\Antlr3.Runtime.dll</HintPath>
    </Reference>
  </ItemGroup>
  <ItemGroup>
    <Reference Include="Microsoft.CodeDom.Providers.DotNetCompilerPlatform">
      <HintPath>..\packages\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.2.0.1\lib\net45\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.dll</HintPath>
    </Reference>
  </ItemGroup>
  <ItemGroup>
    <Compile Include="App_Start\BundleConfig.cs" />
    <Compile Include="App_Start\FilterConfig.cs" />
    <Compile Include="App_Start\RouteConfig.cs" />
    <Compile Include="Controllers\HomeController.cs" />
    <Compile Include="Global.asax.cs">
      <DependentUpon>Global.asax</DependentUpon>
    </Compile>
    <Compile Include="Logic\UsuarioLogica.cs" />
    <Compile Include="Models\Equipo.cs" />
    <Compile Include="Models\Tecnico.cs" />
    <Compile Include="Models\Usuario.cs" />
    <Compile Include="Properties\AssemblyInfo.cs" />
    <Compile Include="Models\Reparacion.cs" />
    <Compile Include="Models\DetalleReparacion.cs" />
    <Compile Include="Models\Asignacion.cs" />
    <Compile Include="Logic\TecnicoLogica.cs" />
    <Compile Include="Logic\ReparacionLogica.cs" />
    <Compile Include="Logic\EquipoLogica.cs" />
    <Compile Include="Logic\DetalleReparacionLogica.cs" />
    <Compile Include="Logic\Db.cs" />
    <Compile Include="Logic\AsignacionLogica.cs" />
    <Compile Include="Controllers\UsuariosController.cs" />
    <Compile Include="Controllers\TecnicosController.cs" />
    <Compile Include="Controllers\ReparacionesController.cs" />
    <Compile Include="Controllers\EquiposController.cs" />
    <Compile Include="Controllers\DetallesReparacionController.cs" />
    <Compile Include="Controllers\AsignacionesController.cs" />
    <Compile Include="Controllers\CuentaController.cs" />
    <Compile Include="Logic\CuentaLogica.cs" />
    <Compile Include="Models\LoginViewModel.cs" />
  </ItemGroup>
  <ItemGroup>
    <Content Include="Content\bootstrap-grid.css" />
    <Content Include="Content\bootstrap-grid.min.css" />
    <Content Include="Content\bootstrap-grid.rtl.css" />
    <Content Include="Content\bootstrap-grid.rtl.min.css" />
    <Content Include="Content\bootstrap-reboot.css" />
    <Content Include="Content\bootstrap-reboot.min.css" />
    <Content Include="Content\bootstrap-reboot.rtl.css" />
    <Content Include="Content\bootstrap-reboot.rtl.min.css" />
    <Content Include="Content\bootstrap-utilities.css" />
    <Content Include="Content\bootstrap-utilities.min.css" />
    <Content Include="Content\bootstrap-utilities.rtl.css" />
    <Content Include="Content\bootstrap-utilities.rtl.min.css" />
    <Content Include="Content\bootstrap.css" />
    <Content Include="Content\bootstrap.min.css" />
    <Content Include="Content\bootstrap.rtl.css" />
    <Content Include="Content\bootstrap.rtl.min.css" />
    <Content Include="favicon.ico" />
    <Content Include="Global.asax" />
    <Content Include="Content\Site.css" />
    <Content Include="Scripts\bootstrap.bundle.js" />
    <Content Include="Scripts\bootstrap.bundle.min.js" />
    <Content Include="Scripts\bootstrap.esm.js" />
    <Content Include="Scripts\bootstrap.esm.min.js" />
    <Content Include="Scripts\bootstrap.js" />
    <Content Include="Scripts\bootstrap.min.js" />
    <None Include="Scripts\jquery-3.7.0.intellisense.js" />
    <Content Include="Scripts\jquery-3.7.0.js" />
    <Content Include="Scripts\jquery-3.7.0.min.js" />
    <Content Include="Scripts\jquery-3.7.0.slim.js" />
    <Content Include="Scripts\jquery-3.7.0.slim.min.js" />
    <None Include="Scripts\jquery.validate-vsdoc.js" />
    <Content Include="Scripts\jquery.validate.js" />
    <Content Include="Scripts\jquery.validate.min.js" />
    <Content Include="Scripts\jquery.validate.unobtrusive.js" />
    <Content Include="Scripts\jquery.validate.unobtrusive.min.js" />
    <Content Include="Scripts\modernizr-2.8.3.js" />
    <Content Include="Web.config" />
    <Content Include="Web.Debug.config">
      <DependentUpon>Web.config</DependentUpon>
    </Content>
    <Content Include="Web.Release.config">
      <DependentUpon>Web.config</DependentUpon>
    </Content>
    <Content Include="Views\Web.config" />
    <Content Include="Views\_ViewStart.cshtml" />
    <Content Include="Views\Usuarios\Editar.cshtml" />
    <Content Include="Views\Usuarios\Crear.cshtml" />
    <Content Include="Views\Tecnicos\Index.cshtml" />
    <Content Include="Views\Tecnicos\Editar.cshtml" />
    <Content Include="Views\Tecnicos\Crear.cshtml" />
    <Content Include="Views\Reparaciones\Index.cshtml" />
    <Content Include="Views\Reparaciones\Editar.cshtml" />
    <Content Include="Views\Reparaciones\Crear.cshtml" />
    <Content Include="Views\Equipos\Index.cshtml" />
    <Content Include="Views\Equipos\Editar.cshtml" />
    <Content Include="Views\Equipos\Crear.cshtml" />
    <Content Include="Views\DetallesReparacion\Index.cshtml" />
    <Content Include="Views\DetallesReparacion\Editar.cshtml" />
    <Content Include="Views\DetallesReparacion\Crear.cshtml" />
    <Content Include="Views\Asignaciones\Index.cshtml" />
    <Content Include="Views\Asignaciones\Editar.cshtml" />
    <Content Include="Views\Asignaciones\Crear.cshtml" />
    <Content Include="Views\Shared\Error.cshtml" />
    <Content Include="Views\Shared\_Layout.cshtml" />
    <Content Include="Content\Crud.css" />
    <Content Include="Views\Home\About.cshtml" />
    <Content Include="Views\Home\Contact.cshtml" />
    <Content Include="Views\Home\Index.cshtml" />
    <Content Include="Views\Cuenta\Login.cshtml" />
    <Content Include="Views\Usuarios\Index.cshtml" />
  </ItemGroup>
  <ItemGroup>
    <Folder Include="App_Data\" />
    <Folder Include="Views\UsuariosControllercs\" />
  </ItemGroup>
  <ItemGroup>
    <Content Include="Content\bootstrap.rtl.min.css.map" />
    <Content Include="Content\bootstrap.rtl.css.map" />
    <Content Include="Content\bootstrap.min.css.map" />
    <Content Include="Content\bootstrap.css.map" />
    <Content Include="Content\bootstrap-utilities.rtl.min.css.map" />
    <Content Include="Content\bootstrap-utilities.rtl.css.map" />
    <Content Include="Content\bootstrap-utilities.min.css.map" />
    <Content Include="Content\bootstrap-utilities.css.map" />
    <Content Include="Content\bootstrap-reboot.rtl.min.css.map" />
    <Content Include="Content\bootstrap-reboot.rtl.css.map" />
    <Content Include="Content\bootstrap-reboot.min.css.map" />
    <Content Include="Content\bootstrap-reboot.css.map" />
    <Content Include="Content\bootstrap-grid.rtl.min.css.map" />
    <Content Include="Content\bootstrap-grid.rtl.css.map" />
    <Content Include="Content\bootstrap-grid.min.css.map" />
    <Content Include="Content\bootstrap-grid.css.map" />
    <None Include="packages.config" />
    <Content Include="Scripts\bootstrap.min.js.map" />
    <Content Include="Scripts\bootstrap.js.map" />
    <Content Include="Scripts\bootstrap.esm.min.js.map" />
    <Content Include="Scripts\bootstrap.esm.js.map" />
    <Content Include="Scripts\bootstrap.bundle.min.js.map" />
    <Content Include="Scripts\bootstrap.bundle.js.map" />
    <Content Include="Scripts\jquery-3.7.0.slim.min.map" />
    <Content Include="Scripts\jquery-3.7.0.min.map" />
  </ItemGroup>
  <PropertyGroup>
    <VisualStudioVersion Condition="'$(VisualStudioVersion)' == ''">10.0</VisualStudioVersion>
    <VSToolsPath Condition="'$(VSToolsPath)' == ''">$(MSBuildExtensionsPath32)\Microsoft\VisualStudio\v$(VisualStudioVersion)</VSToolsPath>
  </PropertyGroup>
  <Import Project="$(MSBuildBinPath)\Microsoft.CSharp.targets" />
  <Import Project="$(VSToolsPath)\WebApplications\Microsoft.WebApplication.targets" Condition="'$(VSToolsPath)' != ''" />
  <Import Project="$(MSBuildExtensionsPath32)\Microsoft\VisualStudio\v10.0\WebApplications\Microsoft.WebApplication.targets" Condition="false" />
  <Target Name="MvcBuildViews" AfterTargets="AfterBuild" Condition="'$(MvcBuildViews)'=='true'">
    <AspNetCompiler VirtualPath="temp" PhysicalPath="$(WebProjectOutputDir)" />
  </Target>
  <ProjectExtensions>
    <VisualStudio>
      <FlavorProperties GUID="{349c5851-65df-11da-9384-00065b846f21}">
        <WebProjectProperties>
          <UseIIS>True</UseIIS>
          <AutoAssignPort>True</AutoAssignPort>
          <DevelopmentServerPort>52839</DevelopmentServerPort>
          <DevelopmentServerVPath>/</DevelopmentServerVPath>
          <IISUrl>https://localhost:44326/</IISUrl>
          <NTLMAuthentication>False</NTLMAuthentication>
          <UseCustomServer>False</UseCustomServer>
          <CustomServerUrl>
          </CustomServerUrl>
          <SaveServerSettingsInUserFile>False</SaveServerSettingsInUserFile>
        </WebProjectProperties>
      </FlavorProperties>
    </VisualStudio>
  </ProjectExtensions>
  <!-- To modify your build process, add your task inside one of the targets below and uncomment it.
       Other similar extension points exist, see Microsoft.Common.targets.
  <Target Name="BeforeBuild">
  </Target>
  <Target Name="AfterBuild">
  </Target> -->
  <Target Name="EnsureNuGetPackageBuildImports" BeforeTargets="PrepareForBuild">
    <PropertyGroup>
      <ErrorText>Este proyecto hace referencia a los paquetes NuGet que faltan en este equipo. Use la restauración de paquetes NuGet para descargarlos. Para obtener más información, consulte http://go.microsoft.com/fwlink/?LinkID=322105. El archivo que falta es {0}.</ErrorText>
    </PropertyGroup>
    <Error Condition="!Exists('..\packages\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.2.0.1\build\net46\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.props')" Text="$([System.String]::Format('$(ErrorText)', '..\packages\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.2.0.1\build\net46\Microsoft.CodeDom.Providers.DotNetCompilerPlatform.props'))" />
  </Target>
</Project>
```

### `Content/Site.css`

```css
/* Set padding to keep content from hitting the edges */
.body-content {
    margin-top: 15px;
    padding-left: 15px;
    padding-right: 15px;
}

/* Override the default bootstrap behavior where horizontal description lists 
   will truncate terms that are too long to fit in the left column 
*/
.dl-horizontal dt {
    white-space: normal;
}

/* Set width on the form input elements since they're 100% wide by default */
input,
select,
textarea {
    max-width: 280px;
}

/* Menú principal del proyecto final */
:root{--ink:#172033;--muted:#667085;--primary:#1769aa;--primary-dark:#0f4775;--surface:#f5f8fc;--line:#dce4ee}
body{margin:0;background:var(--surface);color:var(--ink);font-family:Segoe UI,Arial,sans-serif}.site-shell{width:min(1180px,calc(100% - 32px));margin:0 auto}.site-header{background:#fff;border-bottom:1px solid var(--line);box-shadow:0 2px 12px rgba(23,32,51,.06)}.site-header .site-shell{min-height:76px;display:flex;align-items:center;gap:28px}.brand{display:flex;align-items:center;gap:10px;color:var(--ink);text-decoration:none;min-width:230px}.brand:hover{color:var(--primary);text-decoration:none}.brand-mark{display:grid;place-items:center;width:42px;height:42px;border-radius:12px;background:linear-gradient(135deg,var(--primary),#4aa5df);color:#fff;font-weight:800;letter-spacing:-1px}.brand strong,.brand small{display:block}.brand small{margin-top:2px;color:var(--muted);font-size:11px}.main-menu{display:flex;align-items:center;gap:4px;flex:1}.main-menu a{color:#3c4a5d;text-decoration:none;padding:11px 10px;border-radius:8px;font-size:14px}.main-menu a:hover,.main-menu a:focus{background:#edf5fb;color:var(--primary);text-decoration:none}.main-menu .menu-login{margin-left:auto;background:var(--primary);color:#fff;padding-left:16px;padding-right:16px}.main-menu .menu-login:hover{background:var(--primary-dark);color:#fff}.menu-toggle{display:none;border:0;background:transparent;font-size:24px;color:var(--ink)}.page-content{min-height:calc(100vh - 140px);padding-top:24px;padding-bottom:36px}.site-footer{background:var(--ink);color:#d8e1ec;padding:18px 0;font-size:13px}@media(max-width:980px){.site-header .site-shell{position:relative;flex-wrap:wrap;min-height:68px}.menu-toggle{display:block;margin-left:auto}.main-menu{display:none;flex-basis:100%;flex-direction:column;align-items:stretch;padding:8px 0 14px}.main-menu.is-open{display:flex}.main-menu a{padding:10px 12px}.main-menu .menu-login{margin-left:0;text-align:center;margin-top:6px}}

.login-page{min-height:calc(100vh - 190px);display:grid;place-items:center;padding:30px 0}.login-card{width:min(430px,100%);background:#fff;border:1px solid var(--line);border-radius:18px;padding:34px;box-shadow:0 14px 40px rgba(23,32,51,.1)}.login-icon{width:54px;height:54px;display:grid;place-items:center;margin:0 auto 16px;border-radius:16px;background:linear-gradient(135deg,var(--primary),#4aa5df);color:#fff;font-weight:800}.login-card h1{text-align:center;margin:0;font-size:28px}.login-subtitle{text-align:center;color:var(--muted);margin:8px 0 24px}.login-field{margin-bottom:16px}.login-field label{display:block;font-weight:600;margin-bottom:6px}.login-field input{display:block;max-width:none;width:100%;box-sizing:border-box;padding:11px 12px;border:1px solid #cbd5e1;border-radius:8px}.login-field input:focus{outline:2px solid #b8dcf5;border-color:var(--primary)}.login-submit{width:100%;border:0;border-radius:8px;padding:12px;background:var(--primary);color:#fff;font-weight:700;cursor:pointer}.login-submit:hover{background:var(--primary-dark)}.login-help{text-align:center;margin:20px 0 0;padding-top:16px;border-top:1px solid var(--line);font-size:13px;color:var(--muted)}.validation-summary-errors,.field-validation-error{display:block;color:#b42318;font-size:13px;margin-top:5px}.validation-summary-errors ul{margin:0 0 14px;padding-left:18px}

.menu-user{list-style:none;color:var(--muted);font-size:13px;padding:10px 8px;margin-left:auto}.menu-logout{display:inline;margin:0}.menu-logout button{border:0;background:transparent;color:#b42318;padding:11px 10px;border-radius:8px;font-size:14px;cursor:pointer}.menu-logout button:hover{background:#fff0ee}@media(max-width:980px){.menu-user{margin-left:0}.menu-logout button{width:100%;text-align:left;padding-left:12px}}

```

### `Views/Shared/_Layout.cshtml`

```razor
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>@ViewBag.Title - Sistema de Mantenimiento</title>
    @Styles.Render("~/Content/css")
    @Scripts.Render("~/bundles/modernizr")
</head>
<body>
    <header class="site-header">
        <div class="site-shell">
            <a class="brand" href="@Url.Action("Index", "Home")">
                <span class="brand-mark">SM</span>
                <span><strong>Sistema</strong><small>Mantenimiento técnico</small></span>
            </a>
            <button class="menu-toggle" type="button" aria-controls="main-menu" aria-expanded="false" onclick="document.getElementById('main-menu').classList.toggle('is-open');">☰</button>
            <nav id="main-menu" class="main-menu" aria-label="Menú principal">
                <a href="@Url.Action("Index", "Home")">Inicio</a>
                <a href="@Url.Action("Index", "Usuarios")">Usuarios</a>
                <a href="@Url.Action("Index", "Equipos")">Equipos</a>
                <a href="@Url.Action("Index", "Tecnicos")">Técnicos</a>
                <a href="@Url.Action("Index", "Reparaciones")">Reparaciones</a>
                <a href="@Url.Action("Index", "DetallesReparacion")">Detalles</a>
                <a href="@Url.Action("Index", "Asignaciones")">Asignaciones</a>
                @if (Request.IsAuthenticated) {<li class="menu-user">@User.Identity.Name</li><li><form method="post" action="@Url.Action("Logout", "Cuenta")" class="menu-logout">@Html.AntiForgeryToken()<button type="submit">Cerrar sesión</button></form></li>} else {<li><a class="menu-login" href="@Url.Action("Login", "Cuenta")">Iniciar sesión</a></li>}
            </nav>
        </div>
    </header>
    <main class="site-shell page-content">
        @RenderBody()
    </main>
    <footer class="site-footer"><div class="site-shell">&copy; @DateTime.Now.Year Sistema de Mantenimiento</div></footer>
    @Scripts.Render("~/bundles/jquery")
    @Scripts.Render("~/bundles/bootstrap")
    @RenderSection("scripts", required: false)
</body>
</html>

```

### `Views/Web.config`

```xml
<?xml version="1.0"?><configuration><configSections><sectionGroup name="system.web.webPages.razor" type="System.Web.WebPages.Razor.Configuration.RazorWebSectionGroup, System.Web.WebPages.Razor, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35"><section name="host" type="System.Web.WebPages.Razor.Configuration.HostSection, System.Web.WebPages.Razor, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35" requirePermission="false"/><section name="pages" type="System.Web.WebPages.Razor.Configuration.RazorPagesSection, System.Web.WebPages.Razor, Version=3.0.0.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35" requirePermission="false"/></sectionGroup></configSections><system.web.webPages.razor><host factoryType="System.Web.Mvc.MvcWebRazorHostFactory, System.Web.Mvc, Version=5.2.9.0, Culture=neutral, PublicKeyToken=31BF3856AD364E35"/><pages pageBaseType="System.Web.Mvc.WebViewPage"><namespaces><add namespace="System.Collections.Generic"/><add namespace="System.Web.Mvc"/><add namespace="System.Web.Mvc.Ajax"/><add namespace="System.Web.Mvc.Html"/><add namespace="System.Web.Routing"/><add namespace="Proyecto_N2"/><add namespace="Proyecto_N2.Models"/></namespaces></pages></system.web.webPages.razor><appSettings><add key="webpages:Enabled" value="false"/></appSettings><system.web><httpHandlers><add path="*" verb="*" type="System.Web.HttpNotFoundHandler"/></httpHandlers><pages validateRequest="false" pageParserFilterType="System.Web.Mvc.ViewTypeParserFilter, System.Web.Mvc, Version=5.2.9.0"/></system.web><system.webServer><validation validateIntegratedModeConfiguration="false"/><handlers><remove name="BlockViewHandler"/><add name="BlockViewHandler" path="*" verb="*" preCondition="integratedMode" type="System.Web.HttpNotFoundHandler"/></handlers></system.webServer></configuration>
```

### `Controllers/CuentaController.cs`

```csharp
using System.Web.Security;
using System.Web.Mvc;
using Proyecto_N2.Logic;
using Proyecto_N2.Models;

namespace Proyecto_N2.Controllers
{
    public class CuentaController : Controller
    {
        private readonly CuentaLogica logica = new CuentaLogica();

        [AllowAnonymous]
        public ActionResult Login(string returnUrl)
        {
            ViewBag.ReturnUrl = returnUrl;
            return View(new LoginViewModel());
        }

        [HttpPost, AllowAnonymous, ValidateAntiForgeryToken]
        public ActionResult Login(LoginViewModel modelo, string returnUrl)
        {
            if (!ModelState.IsValid) return View(modelo);

            var usuario = logica.Validar(modelo);
            if (usuario == null)
            {
                ModelState.AddModelError("", "El correo o la contraseña no son correctos.");
                return View(modelo);
            }

            FormsAuthentication.SetAuthCookie(usuario.CorreoElectronico, false);
            Session["UsuarioActual"] = usuario;
            return RedirectToLocal(returnUrl);
        }

        [HttpPost, ValidateAntiForgeryToken]
        public ActionResult Logout()
        {
            FormsAuthentication.SignOut();
            Session.Clear();
            return RedirectToAction("Login", "Cuenta");
        }

        private ActionResult RedirectToLocal(string returnUrl)
        {
            return !string.IsNullOrEmpty(returnUrl) && Url.IsLocalUrl(returnUrl)
                ? (ActionResult)Redirect(returnUrl)
                : RedirectToAction("Index", "Home");
        }
    }
}

```

### `Logic/CuentaLogica.cs`

```csharp
using System;
using System.Data;
using System.Data.SqlClient;
using Proyecto_N2.Models;

namespace Proyecto_N2.Logic
{
    public class CuentaLogica
    {
        public Usuario Validar(LoginViewModel modelo)
        {
            using (var conexion = Db.Connection())
            using (var comando = new SqlCommand("dbo.Login_Validar", conexion))
            {
                comando.CommandType = CommandType.StoredProcedure;
                comando.Parameters.Add("@CorreoElectronico", SqlDbType.NVarChar, 150).Value = modelo.CorreoElectronico;
                comando.Parameters.Add("@Clave", SqlDbType.NVarChar, 200).Value = modelo.Clave;
                conexion.Open();
                using (var lector = comando.ExecuteReader())
                {
                    if (!lector.Read()) return null;
                    return new Usuario
                    {
                        UsuarioID = Convert.ToInt32(lector["UsuarioID"]),
                        Nombre = lector["Nombre"].ToString(),
                        CorreoElectronico = lector["CorreoElectronico"].ToString()
                    };
                }
            }
        }
    }
}

```

### `Logic/Db.cs`

```csharp
using System.Configuration;
using System.Data.SqlClient;

namespace Proyecto_N2.Logic
{
    public static class Db
    {
        public static SqlConnection Connection()
        {
            var setting = ConfigurationManager.ConnectionStrings["ConexionBD"];
            if (setting == null) throw new ConfigurationErrorsException("No existe la cadena ConexionBD.");
            return new SqlConnection(setting.ConnectionString);
        }
    }
}
```

### `Models/LoginViewModel.cs`

```csharp
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class LoginViewModel
    {
        [Required, EmailAddress, Display(Name = "Correo electrónico")]
        public string CorreoElectronico { get; set; }

        [Required, DataType(DataType.Password), Display(Name = "Contraseña")]
        public string Clave { get; set; }
    }
}

```

### `Views/Cuenta/Login.cshtml`

```razor
@model Proyecto_N2.Models.LoginViewModel
@{
    ViewBag.Title = "Iniciar sesión";
    Layout = "~/Views/Shared/_Layout.cshtml";
}
<div class="login-page">
    <section class="login-card" aria-labelledby="login-title">
        <div class="login-icon">SM</div>
        <h1 id="login-title">Bienvenido</h1>
        <p class="login-subtitle">Ingresa para administrar el sistema de mantenimiento.</p>
        @using (Html.BeginForm("Login", "Cuenta", new { ReturnUrl = ViewBag.ReturnUrl }, FormMethod.Post, new { @class = "login-form" }))
        {
            @Html.AntiForgeryToken()
            @Html.ValidationSummary(true, "No fue posible iniciar sesión.")
            <div class="login-field">
                @Html.LabelFor(m => m.CorreoElectronico)
                @Html.TextBoxFor(m => m.CorreoElectronico, new { type = "email", placeholder = "correo@ejemplo.com", autocomplete = "username" })
                @Html.ValidationMessageFor(m => m.CorreoElectronico)
            </div>
            <div class="login-field">
                @Html.LabelFor(m => m.Clave)
                @Html.PasswordFor(m => m.Clave, new { placeholder = "Contraseña", autocomplete = "current-password" })
                @Html.ValidationMessageFor(m => m.Clave)
            </div>
            <button class="login-submit" type="submit">Entrar al sistema</button>
        }
        <p class="login-help">Usuario de prueba: <strong>admin@sistema.local</strong><br />Contraseña: <strong>123456</strong></p>
    </section>
</div>

```

### `Controllers/UsuariosController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class UsuariosController : Controller
{ private readonly UsuarioLogica logica = new UsuarioLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { return View(new Usuario()); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(Usuario item) { if(!ModelState.IsValid)return View(item); logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); return item==null?HttpNotFound():View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(Usuario item) { if(!ModelState.IsValid)return View(item); logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
} }
```

### `Logic/UsuarioLogica.cs`

```csharp
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using Proyecto_N2.Models;

namespace Proyecto_N2.Logic
{
    public class UsuarioLogica
    {
        public List<Usuario> Listar() { var r = new List<Usuario>(); using (var c=Db.Connection()) using(var q=new SqlCommand("EXEC dbo.Usuarios_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(Map(d));}} return r; }
        public Usuario ObtenerPorId(int id) { using(var c=Db.Connection()) using(var q=new SqlCommand("EXEC dbo.Usuarios_Obtener @UsuarioID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?Map(d):null;} }
        public void Guardar(Usuario x) { using(var c=Db.Connection()) using(var q=new SqlCommand("EXEC dbo.Usuarios_Guardar @Nombre=@n,@CorreoElectronico=@e,@Telefono=@t",c)){Add(q,x);c.Open();q.ExecuteNonQuery();} }
        public void Editar(Usuario x) { using(var c=Db.Connection()) using(var q=new SqlCommand("EXEC dbo.Usuarios_Editar @UsuarioID=@id,@Nombre=@n,@CorreoElectronico=@e,@Telefono=@t",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.UsuarioID;Add(q,x);c.Open();q.ExecuteNonQuery();} }
        public void Eliminar(int id) { using(var c=Db.Connection()) using(var q=new SqlCommand("EXEC dbo.Usuarios_Eliminar @UsuarioID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();} }
        private static Usuario Map(IDataRecord d) { return new Usuario { UsuarioID=Convert.ToInt32(d["UsuarioID"]),Nombre=d["Nombre"].ToString(),CorreoElectronico=d["CorreoElectronico"].ToString(),Telefono=d["Telefono"]==DBNull.Value?null:d["Telefono"].ToString() }; }
        private static void Add(SqlCommand q, Usuario x) { q.Parameters.Add("@n",SqlDbType.NVarChar,100).Value=x.Nombre; q.Parameters.Add("@e",SqlDbType.NVarChar,150).Value=x.CorreoElectronico; q.Parameters.Add("@t",SqlDbType.NVarChar,30).Value=(object)x.Telefono??DBNull.Value; }
    }
}
```

### `Models/Usuario.cs`

```csharp
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class Usuario
    {
        public int UsuarioID { get; set; }
        [Required, StringLength(100)] public string Nombre { get; set; }
        [Required, EmailAddress, StringLength(150)] public string CorreoElectronico { get; set; }
        [StringLength(30)] public string Telefono { get; set; }
    }
}
```

### `Views/Usuarios/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.Usuario>
@{ ViewBag.Title = "Mantenimiento de Usuarios"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Usuarios</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Nombre</th><th>Correo</th><th>Teléfono</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.UsuarioID</td><td>@item.Nombre</td><td>@item.CorreoElectronico</td><td>@item.Telefono</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.UsuarioID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.UsuarioID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/Usuarios/Crear.cshtml`

```razor
@model Proyecto_N2.Models.Usuario
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Nombre</label><input type="text" name="Nombre" value="@Model.Nombre" required />@Html.ValidationMessageFor(m => m.Nombre)</div><div><label>Correo electrónico</label><input type="text" name="CorreoElectronico" value="@Model.CorreoElectronico" required />@Html.ValidationMessageFor(m => m.CorreoElectronico)</div><div><label>Teléfono</label><input type="text" name="Telefono" value="@Model.Telefono" />@Html.ValidationMessageFor(m => m.Telefono)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/Usuarios/Editar.cshtml`

```razor
@model Proyecto_N2.Models.Usuario
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="UsuarioID" value="@Model.UsuarioID" /><div><label>Nombre</label><input type="text" name="Nombre" value="@Model.Nombre" required />@Html.ValidationMessageFor(m => m.Nombre)</div><div><label>Correo electrónico</label><input type="text" name="CorreoElectronico" value="@Model.CorreoElectronico" required />@Html.ValidationMessageFor(m => m.CorreoElectronico)</div><div><label>Teléfono</label><input type="text" name="Telefono" value="@Model.Telefono" />@Html.ValidationMessageFor(m => m.Telefono)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Controllers/EquiposController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class EquiposController : Controller
{ private readonly EquipoLogica logica = new EquipoLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { CargarUsuarios(); return View(new Equipo()); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(Equipo item) { if(!ModelState.IsValid) { CargarUsuarios(); return View(item); } logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); if(item==null)return HttpNotFound(); CargarUsuarios(); return View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(Equipo item) { if(!ModelState.IsValid) { CargarUsuarios(); return View(item); } logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
private void CargarUsuarios() { ViewBag.Usuarios = new UsuarioLogica().Listar(); }
} }
```

### `Logic/EquipoLogica.cs`

```csharp
using System; using System.Collections.Generic; using System.Data; using System.Data.SqlClient; using Proyecto_N2.Models;
namespace Proyecto_N2.Logic { public class EquipoLogica {
public List<Equipo> Listar(){var r=new List<Equipo>(); using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Equipos_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(Map(d));}}return r;}
public Equipo ObtenerPorId(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Equipos_Obtener @EquipoID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?new Equipo{EquipoID=(int)d["EquipoID"],TipoEquipo=d["TipoEquipo"].ToString(),Modelo=d["Modelo"].ToString(),UsuarioID=(int)d["UsuarioID"]}:null;}}
public void Guardar(Equipo x){Exec("EXEC dbo.Equipos_Guardar @TipoEquipo=@t,@Modelo=@m,@UsuarioID=@u",x);}
public void Editar(Equipo x){Exec("EXEC dbo.Equipos_Editar @EquipoID=@id,@TipoEquipo=@t,@Modelo=@m,@UsuarioID=@u",x);}
public void Eliminar(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Equipos_Eliminar @EquipoID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();}}
private static Equipo Map(IDataRecord d){return new Equipo{EquipoID=(int)d["EquipoID"],TipoEquipo=d["TipoEquipo"].ToString(),Modelo=d["Modelo"].ToString(),UsuarioID=(int)d["UsuarioID"],NombreUsuario=d["NombreUsuario"].ToString()};}
private static void Exec(string s,Equipo x){using(var c=Db.Connection())using(var q=new SqlCommand(s,c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.EquipoID;q.Parameters.Add("@t",SqlDbType.NVarChar,80).Value=x.TipoEquipo;q.Parameters.Add("@m",SqlDbType.NVarChar,80).Value=x.Modelo;q.Parameters.Add("@u",SqlDbType.Int).Value=x.UsuarioID;c.Open();q.ExecuteNonQuery();}}
} }
```

### `Models/Equipo.cs`

```csharp
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class Equipo
    {
        public int EquipoID { get; set; }
        [Required, StringLength(80)] public string TipoEquipo { get; set; }
        [Required, StringLength(80)] public string Modelo { get; set; }
        [Required] public int UsuarioID { get; set; }
        public string NombreUsuario { get; set; }
    }
}
```

### `Views/Equipos/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.Equipo>
@{ ViewBag.Title = "Mantenimiento de Equipos"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Equipos</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Tipo</th><th>Modelo</th><th>Usuario</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.EquipoID</td><td>@item.TipoEquipo</td><td>@item.Modelo</td><td>@item.NombreUsuario</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.EquipoID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.EquipoID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/Equipos/Crear.cshtml`

```razor
@model Proyecto_N2.Models.Equipo
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Tipo de equipo</label><input type="text" name="TipoEquipo" value="@Model.TipoEquipo" required />@Html.ValidationMessageFor(m => m.TipoEquipo)</div><div><label>Modelo</label><input type="text" name="Modelo" value="@Model.Modelo" required />@Html.ValidationMessageFor(m => m.Modelo)</div><div><label>Usuario</label><select name="UsuarioID" required><option value="">Seleccione un usuario</option>@foreach (var usuario in ViewBag.Usuarios as IEnumerable<Proyecto_N2.Models.Usuario>) {<option value="@usuario.UsuarioID">@usuario.Nombre (@usuario.CorreoElectronico)</option>}</select>@Html.ValidationMessageFor(m => m.UsuarioID)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/Equipos/Editar.cshtml`

```razor
@model Proyecto_N2.Models.Equipo
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="EquipoID" value="@Model.EquipoID" /><div><label>Tipo de equipo</label><input type="text" name="TipoEquipo" value="@Model.TipoEquipo" required />@Html.ValidationMessageFor(m => m.TipoEquipo)</div><div><label>Modelo</label><input type="text" name="Modelo" value="@Model.Modelo" required />@Html.ValidationMessageFor(m => m.Modelo)</div><div><label>Usuario</label><select name="UsuarioID" required><option value="">Seleccione un usuario</option>@foreach (var usuario in ViewBag.Usuarios as IEnumerable<Proyecto_N2.Models.Usuario>) {<option value="@usuario.UsuarioID" @(usuario.UsuarioID == Model.UsuarioID ? "selected" : "")>@usuario.Nombre (@usuario.CorreoElectronico)</option>}</select>@Html.ValidationMessageFor(m => m.UsuarioID)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Controllers/TecnicosController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class TecnicosController : Controller
{ private readonly TecnicoLogica logica = new TecnicoLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { return View(new Tecnico()); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(Tecnico item) { if(!ModelState.IsValid)return View(item); logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); return item==null?HttpNotFound():View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(Tecnico item) { if(!ModelState.IsValid)return View(item); logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
} }
```

### `Logic/TecnicoLogica.cs`

```csharp
using System; using System.Collections.Generic; using System.Data; using System.Data.SqlClient; using Proyecto_N2.Models;
namespace Proyecto_N2.Logic { public class TecnicoLogica {
public List<Tecnico> Listar(){var r=new List<Tecnico>();using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Tecnicos_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(new Tecnico{TecnicoID=(int)d["TecnicoID"],Nombre=d["Nombre"].ToString(),Especialidad=d["Especialidad"].ToString()});}}return r;}
public Tecnico ObtenerPorId(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Tecnicos_Obtener @TecnicoID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?new Tecnico{TecnicoID=(int)d["TecnicoID"],Nombre=d["Nombre"].ToString(),Especialidad=d["Especialidad"].ToString()}:null;}}
public void Guardar(Tecnico x){Exec("EXEC dbo.Tecnicos_Guardar @Nombre=@n,@Especialidad=@e",x);}
public void Editar(Tecnico x){Exec("EXEC dbo.Tecnicos_Editar @TecnicoID=@id,@Nombre=@n,@Especialidad=@e",x);}
public void Eliminar(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Tecnicos_Eliminar @TecnicoID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();}}
private static void Exec(string s,Tecnico x){using(var c=Db.Connection())using(var q=new SqlCommand(s,c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.TecnicoID;q.Parameters.Add("@n",SqlDbType.NVarChar,100).Value=x.Nombre;q.Parameters.Add("@e",SqlDbType.NVarChar,100).Value=x.Especialidad;c.Open();q.ExecuteNonQuery();}}
} }
```

### `Models/Tecnico.cs`

```csharp
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class Tecnico
    {
        public int TecnicoID { get; set; }
        [Required, StringLength(100)] public string Nombre { get; set; }
        [Required, StringLength(100)] public string Especialidad { get; set; }
    }
}
```

### `Views/Tecnicos/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.Tecnico>
@{ ViewBag.Title = "Mantenimiento de Técnicos"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Técnicos</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Nombre</th><th>Especialidad</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.TecnicoID</td><td>@item.Nombre</td><td>@item.Especialidad</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.TecnicoID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.TecnicoID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/Tecnicos/Crear.cshtml`

```razor
@model Proyecto_N2.Models.Tecnico
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Nombre</label><input type="text" name="Nombre" value="@Model.Nombre" required />@Html.ValidationMessageFor(m => m.Nombre)</div><div><label>Especialidad</label><input type="text" name="Especialidad" value="@Model.Especialidad" required />@Html.ValidationMessageFor(m => m.Especialidad)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/Tecnicos/Editar.cshtml`

```razor
@model Proyecto_N2.Models.Tecnico
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="TecnicoID" value="@Model.TecnicoID" /><div><label>Nombre</label><input type="text" name="Nombre" value="@Model.Nombre" required />@Html.ValidationMessageFor(m => m.Nombre)</div><div><label>Especialidad</label><input type="text" name="Especialidad" value="@Model.Especialidad" required />@Html.ValidationMessageFor(m => m.Especialidad)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Controllers/ReparacionesController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class ReparacionesController : Controller
{ private readonly ReparacionLogica logica = new ReparacionLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { CargarEquipos(); return View(new Reparacion { FechaSolicitud = System.DateTime.Today }); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(Reparacion item) { if(!ModelState.IsValid) { CargarEquipos(); return View(item); } logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); if(item==null)return HttpNotFound(); CargarEquipos(); return View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(Reparacion item) { if(!ModelState.IsValid) { CargarEquipos(); return View(item); } logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
private void CargarEquipos() { ViewBag.Equipos = new EquipoLogica().Listar(); }
} }
```

### `Logic/ReparacionLogica.cs`

```csharp
using System; using System.Collections.Generic; using System.Data; using System.Data.SqlClient; using Proyecto_N2.Models;
namespace Proyecto_N2.Logic { public class ReparacionLogica {
public List<Reparacion> Listar(){var r=new List<Reparacion>();using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Reparaciones_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(Map(d));}}return r;}
public Reparacion ObtenerPorId(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Reparaciones_Obtener @ReparacionID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?new Reparacion{ReparacionID=(int)d["ReparacionID"],EquipoID=(int)d["EquipoID"],FechaSolicitud=(DateTime)d["FechaSolicitud"],Estado=d["Estado"].ToString()}:null;}}
public void Guardar(Reparacion x){Exec("EXEC dbo.Reparaciones_Guardar @EquipoID=@e,@FechaSolicitud=@f,@Estado=@s",x);}
public void Editar(Reparacion x){Exec("EXEC dbo.Reparaciones_Editar @ReparacionID=@id,@EquipoID=@e,@FechaSolicitud=@f,@Estado=@s",x);}
public void Eliminar(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Reparaciones_Eliminar @ReparacionID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();}}
private static Reparacion Map(IDataRecord d){return new Reparacion{ReparacionID=(int)d["ReparacionID"],EquipoID=(int)d["EquipoID"],TipoEquipo=d["TipoEquipo"].ToString(),FechaSolicitud=(DateTime)d["FechaSolicitud"],Estado=d["Estado"].ToString()};}
private static void Exec(string s,Reparacion x){using(var c=Db.Connection())using(var q=new SqlCommand(s,c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.ReparacionID;q.Parameters.Add("@e",SqlDbType.Int).Value=x.EquipoID;q.Parameters.Add("@f",SqlDbType.Date).Value=x.FechaSolicitud.Date;q.Parameters.Add("@s",SqlDbType.NVarChar,40).Value=x.Estado;c.Open();q.ExecuteNonQuery();}}
} }
```

### `Models/Reparacion.cs`

```csharp
using System;
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class Reparacion
    {
        public int ReparacionID { get; set; }
        [Required] public int EquipoID { get; set; }
        public string TipoEquipo { get; set; }
        [Required, DataType(DataType.Date)] public DateTime FechaSolicitud { get; set; }
        [Required, StringLength(40)] public string Estado { get; set; }
    }
}
```

### `Views/Reparaciones/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.Reparacion>
@{ ViewBag.Title = "Mantenimiento de Reparaciones"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Reparaciones</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Equipo</th><th>Fecha solicitud</th><th>Estado</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.ReparacionID</td><td>@item.TipoEquipo</td><td>@item.FechaSolicitud</td><td>@item.Estado</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.ReparacionID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.ReparacionID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/Reparaciones/Crear.cshtml`

```razor
@model Proyecto_N2.Models.Reparacion
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Equipo</label><select name="EquipoID" required><option value="">Seleccione un equipo</option>@foreach (var equipo in ViewBag.Equipos as IEnumerable<Proyecto_N2.Models.Equipo>) {<option value="@equipo.EquipoID" @(equipo.EquipoID == Model.EquipoID ? "selected" : "")>@equipo.TipoEquipo - @equipo.Modelo</option>}</select>@Html.ValidationMessageFor(m => m.EquipoID)</div><div><label>Fecha de solicitud</label><input type="date" name="FechaSolicitud" value="@(Model.FechaSolicitud.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaSolicitud)</div><div><label>Estado</label><input type="text" name="Estado" value="@Model.Estado" required />@Html.ValidationMessageFor(m => m.Estado)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/Reparaciones/Editar.cshtml`

```razor
@model Proyecto_N2.Models.Reparacion
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="ReparacionID" value="@Model.ReparacionID" /><div><label>Equipo</label><select name="EquipoID" required><option value="">Seleccione un equipo</option>@foreach (var equipo in ViewBag.Equipos as IEnumerable<Proyecto_N2.Models.Equipo>) {<option value="@equipo.EquipoID" @(equipo.EquipoID == Model.EquipoID ? "selected" : "")>@equipo.TipoEquipo - @equipo.Modelo</option>}</select>@Html.ValidationMessageFor(m => m.EquipoID)</div><div><label>Fecha de solicitud</label><input type="date" name="FechaSolicitud" value="@(Model.FechaSolicitud.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaSolicitud)</div><div><label>Estado</label><input type="text" name="Estado" value="@Model.Estado" required />@Html.ValidationMessageFor(m => m.Estado)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Controllers/DetallesReparacionController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class DetallesReparacionController : Controller
{ private readonly DetalleReparacionLogica logica = new DetalleReparacionLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { CargarReparaciones(); return View(new DetalleReparacion { FechaInicio = System.DateTime.Today }); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(DetalleReparacion item) { if(!ModelState.IsValid) { CargarReparaciones(); return View(item); } logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); if(item==null)return HttpNotFound(); CargarReparaciones(); return View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(DetalleReparacion item) { if(!ModelState.IsValid) { CargarReparaciones(); return View(item); } logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
private void CargarReparaciones() { ViewBag.Reparaciones = new ReparacionLogica().Listar(); }
} }
```

### `Logic/DetalleReparacionLogica.cs`

```csharp
using System; using System.Collections.Generic; using System.Data; using System.Data.SqlClient; using Proyecto_N2.Models;
namespace Proyecto_N2.Logic { public class DetalleReparacionLogica {
public List<DetalleReparacion> Listar(){var r=new List<DetalleReparacion>();using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.DetallesReparacion_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(Map(d));}}return r;}
public DetalleReparacion ObtenerPorId(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.DetallesReparacion_Obtener @DetalleID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?Map(d):null;}}
public void Guardar(DetalleReparacion x){Exec("EXEC dbo.DetallesReparacion_Guardar @ReparacionID=@r,@Descripcion=@d,@FechaInicio=@i,@FechaFin=@f",x);}
public void Editar(DetalleReparacion x){Exec("EXEC dbo.DetallesReparacion_Editar @DetalleID=@id,@ReparacionID=@r,@Descripcion=@d,@FechaInicio=@i,@FechaFin=@f",x);}
public void Eliminar(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.DetallesReparacion_Eliminar @DetalleID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();}}
private static DetalleReparacion Map(IDataRecord d){return new DetalleReparacion{DetalleID=(int)d["DetalleID"],ReparacionID=(int)d["ReparacionID"],Descripcion=d["Descripcion"].ToString(),FechaInicio=(DateTime)d["FechaInicio"],FechaFin=d["FechaFin"]==DBNull.Value?(DateTime?)null:(DateTime)d["FechaFin"]};}
private static void Exec(string s,DetalleReparacion x){using(var c=Db.Connection())using(var q=new SqlCommand(s,c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.DetalleID;q.Parameters.Add("@r",SqlDbType.Int).Value=x.ReparacionID;q.Parameters.Add("@d",SqlDbType.NVarChar,1000).Value=x.Descripcion;q.Parameters.Add("@i",SqlDbType.Date).Value=x.FechaInicio.Date;q.Parameters.Add("@f",SqlDbType.Date).Value=(object)(x.FechaFin.HasValue?(object)x.FechaFin.Value.Date:DBNull.Value);c.Open();q.ExecuteNonQuery();}}
} }
```

### `Models/DetalleReparacion.cs`

```csharp
using System;
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class DetalleReparacion
    {
        public int DetalleID { get; set; }
        [Required] public int ReparacionID { get; set; }
        [Required, StringLength(1000)] public string Descripcion { get; set; }
        [Required, DataType(DataType.Date)] public DateTime FechaInicio { get; set; }
        [DataType(DataType.Date)] public DateTime? FechaFin { get; set; }
    }
}
```

### `Views/DetallesReparacion/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.DetalleReparacion>
@{ ViewBag.Title = "Mantenimiento de Detalles de Reparación"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Detalles de Reparación</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Reparación</th><th>Descripción</th><th>Inicio</th><th>Fin</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.DetalleID</td><td>@item.ReparacionID</td><td>@item.Descripcion</td><td>@item.FechaInicio</td><td>@item.FechaFin</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.DetalleID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.DetalleID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/DetallesReparacion/Crear.cshtml`

```razor
@model Proyecto_N2.Models.DetalleReparacion
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Reparación</label><select name="ReparacionID" required><option value="">Seleccione una reparación</option>@foreach (var reparacion in ViewBag.Reparaciones as IEnumerable<Proyecto_N2.Models.Reparacion>) {<option value="@reparacion.ReparacionID" @(reparacion.ReparacionID == Model.ReparacionID ? "selected" : "")>Reparación #@reparacion.ReparacionID - @reparacion.Estado</option>}</select>@Html.ValidationMessageFor(m => m.ReparacionID)</div><div><label>Descripción</label><textarea name="Descripcion" rows="4">@Model.Descripcion</textarea>@Html.ValidationMessageFor(m => m.Descripcion)</div><div><label>Fecha de inicio</label><input type="date" name="FechaInicio" value="@(Model.FechaInicio.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaInicio)</div><div><label>Fecha de fin</label><input type="date" name="FechaFin" value="@(Model.FechaFin.HasValue ? Model.FechaFin.Value.ToString("yyyy-MM-dd") : "")" />@Html.ValidationMessageFor(m => m.FechaFin)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/DetallesReparacion/Editar.cshtml`

```razor
@model Proyecto_N2.Models.DetalleReparacion
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="DetalleID" value="@Model.DetalleID" /><div><label>Reparación</label><select name="ReparacionID" required><option value="">Seleccione una reparación</option>@foreach (var reparacion in ViewBag.Reparaciones as IEnumerable<Proyecto_N2.Models.Reparacion>) {<option value="@reparacion.ReparacionID" @(reparacion.ReparacionID == Model.ReparacionID ? "selected" : "")>Reparación #@reparacion.ReparacionID - @reparacion.Estado</option>}</select>@Html.ValidationMessageFor(m => m.ReparacionID)</div><div><label>Descripción</label><textarea name="Descripcion" rows="4">@Model.Descripcion</textarea>@Html.ValidationMessageFor(m => m.Descripcion)</div><div><label>Fecha de inicio</label><input type="date" name="FechaInicio" value="@(Model.FechaInicio.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaInicio)</div><div><label>Fecha de fin</label><input type="date" name="FechaFin" value="@(Model.FechaFin.HasValue ? Model.FechaFin.Value.ToString("yyyy-MM-dd") : "")" />@Html.ValidationMessageFor(m => m.FechaFin)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Controllers/AsignacionesController.cs`

```csharp
using System.Web.Mvc; using Proyecto_N2.Logic; using Proyecto_N2.Models;
namespace Proyecto_N2.Controllers
{ [Authorize]
public class AsignacionesController : Controller
{ private readonly AsignacionLogica logica = new AsignacionLogica();
public ActionResult Index() { return View(logica.Listar()); }
public ActionResult Crear() { CargarCatalogos(); return View(new Asignacion { FechaAsignacion = System.DateTime.Today }); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Crear(Asignacion item) { if(!ModelState.IsValid) { CargarCatalogos(); return View(item); } logica.Guardar(item); return RedirectToAction("Index"); }
public ActionResult Editar(int id) { var item=logica.ObtenerPorId(id); if(item==null)return HttpNotFound(); CargarCatalogos(); return View(item); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Editar(Asignacion item) { if(!ModelState.IsValid) { CargarCatalogos(); return View(item); } logica.Editar(item); return RedirectToAction("Index"); }
[HttpPost, ValidateAntiForgeryToken] public ActionResult Eliminar(int id) { logica.Eliminar(id); return RedirectToAction("Index"); }
private void CargarCatalogos() { ViewBag.Reparaciones = new ReparacionLogica().Listar(); ViewBag.Tecnicos = new TecnicoLogica().Listar(); }
} }
```

### `Logic/AsignacionLogica.cs`

```csharp
using System; using System.Collections.Generic; using System.Data; using System.Data.SqlClient; using Proyecto_N2.Models;
namespace Proyecto_N2.Logic { public class AsignacionLogica {
public List<Asignacion> Listar(){var r=new List<Asignacion>();using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Asignaciones_Listar",c)){c.Open();using(var d=q.ExecuteReader()){while(d.Read())r.Add(Map(d));}}return r;}
public Asignacion ObtenerPorId(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Asignaciones_Obtener @AsignacionID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();using(var d=q.ExecuteReader())return d.Read()?new Asignacion{AsignacionID=(int)d["AsignacionID"],ReparacionID=(int)d["ReparacionID"],TecnicoID=(int)d["TecnicoID"],FechaAsignacion=(DateTime)d["FechaAsignacion"]}:null;}}
public void Guardar(Asignacion x){Exec("EXEC dbo.Asignaciones_Guardar @ReparacionID=@r,@TecnicoID=@t,@FechaAsignacion=@f",x);}
public void Editar(Asignacion x){Exec("EXEC dbo.Asignaciones_Editar @AsignacionID=@id,@ReparacionID=@r,@TecnicoID=@t,@FechaAsignacion=@f",x);}
public void Eliminar(int id){using(var c=Db.Connection())using(var q=new SqlCommand("EXEC dbo.Asignaciones_Eliminar @AsignacionID=@id",c)){q.Parameters.Add("@id",SqlDbType.Int).Value=id;c.Open();q.ExecuteNonQuery();}}
private static Asignacion Map(IDataRecord d){return new Asignacion{AsignacionID=(int)d["AsignacionID"],ReparacionID=(int)d["ReparacionID"],TecnicoID=(int)d["TecnicoID"],FechaAsignacion=(DateTime)d["FechaAsignacion"],NombreTecnico=d["NombreTecnico"].ToString(),EstadoReparacion=d["EstadoReparacion"].ToString()};}
private static void Exec(string s,Asignacion x){using(var c=Db.Connection())using(var q=new SqlCommand(s,c)){q.Parameters.Add("@id",SqlDbType.Int).Value=x.AsignacionID;q.Parameters.Add("@r",SqlDbType.Int).Value=x.ReparacionID;q.Parameters.Add("@t",SqlDbType.Int).Value=x.TecnicoID;q.Parameters.Add("@f",SqlDbType.Date).Value=x.FechaAsignacion.Date;c.Open();q.ExecuteNonQuery();}}
} }
```

### `Models/Asignacion.cs`

```csharp
using System;
using System.ComponentModel.DataAnnotations;

namespace Proyecto_N2.Models
{
    public class Asignacion
    {
        public int AsignacionID { get; set; }
        [Required] public int ReparacionID { get; set; }
        [Required] public int TecnicoID { get; set; }
        [Required, DataType(DataType.Date)] public DateTime FechaAsignacion { get; set; }
        public string NombreTecnico { get; set; }
        public string EstadoReparacion { get; set; }
    }
}
```

### `Views/Asignaciones/Index.cshtml`

```razor
@model IEnumerable<Proyecto_N2.Models.Asignacion>
@{ ViewBag.Title = "Mantenimiento de Asignaciones"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="crud-container"><div class="header-bar"><h2>Mantenimiento de Asignaciones</h2><a class="btn btn-add" href="@Url.Action("Crear")">+ Nuevo registro</a></div>
<table class="crud-table"><thead><tr><th>ID</th><th>Reparación</th><th>Técnico</th><th>Fecha</th><th>Estado</th><th>Acciones</th></tr></thead><tbody>@foreach(var item in Model){<tr><td>@item.AsignacionID</td><td>@item.ReparacionID</td><td>@item.NombreTecnico</td><td>@item.FechaAsignacion</td><td>@item.EstadoReparacion</td><td><a class="btn btn-edit" href="@Url.Action("Editar", new { id=item.AsignacionID })">Editar</a><form method="post" action="@Url.Action("Eliminar")" style="display:inline" onsubmit="return confirm('¿Eliminar este registro?');">@Html.AntiForgeryToken()<input type="hidden" name="id" value="@item.AsignacionID" /><button class="btn btn-delete" type="submit">Eliminar</button></form></td></tr>}</tbody></table></div>
```

### `Views/Asignaciones/Crear.cshtml`

```razor
@model Proyecto_N2.Models.Asignacion
@{ ViewBag.Title = "Crear registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Crear registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <div><label>Reparación</label><select name="ReparacionID" required><option value="">Seleccione una reparación</option>@foreach (var reparacion in ViewBag.Reparaciones as IEnumerable<Proyecto_N2.Models.Reparacion>) {<option value="@reparacion.ReparacionID" @(reparacion.ReparacionID == Model.ReparacionID ? "selected" : "")>Reparación #@reparacion.ReparacionID - @reparacion.Estado</option>}</select>@Html.ValidationMessageFor(m => m.ReparacionID)</div><div><label>Técnico</label><select name="TecnicoID" required><option value="">Seleccione un técnico</option>@foreach (var tecnico in ViewBag.Tecnicos as IEnumerable<Proyecto_N2.Models.Tecnico>) {<option value="@tecnico.TecnicoID" @(tecnico.TecnicoID == Model.TecnicoID ? "selected" : "")>@tecnico.Nombre - @tecnico.Especialidad</option>}</select>@Html.ValidationMessageFor(m => m.TecnicoID)</div><div><label>Fecha de asignación</label><input type="date" name="FechaAsignacion" value="@(Model.FechaAsignacion.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaAsignacion)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

### `Views/Asignaciones/Editar.cshtml`

```razor
@model Proyecto_N2.Models.Asignacion
@{ ViewBag.Title = "Editar registro"; }
<link rel="stylesheet" href="~/Content/Crud.css" />
<div class="form-card"><h2>Editar registro</h2>@using (Html.BeginForm()) { @Html.AntiForgeryToken() @Html.ValidationSummary(true) <input type="hidden" name="AsignacionID" value="@Model.AsignacionID" /><div><label>Reparación</label><select name="ReparacionID" required><option value="">Seleccione una reparación</option>@foreach (var reparacion in ViewBag.Reparaciones as IEnumerable<Proyecto_N2.Models.Reparacion>) {<option value="@reparacion.ReparacionID" @(reparacion.ReparacionID == Model.ReparacionID ? "selected" : "")>Reparación #@reparacion.ReparacionID - @reparacion.Estado</option>}</select>@Html.ValidationMessageFor(m => m.ReparacionID)</div><div><label>Técnico</label><select name="TecnicoID" required><option value="">Seleccione un técnico</option>@foreach (var tecnico in ViewBag.Tecnicos as IEnumerable<Proyecto_N2.Models.Tecnico>) {<option value="@tecnico.TecnicoID" @(tecnico.TecnicoID == Model.TecnicoID ? "selected" : "")>@tecnico.Nombre - @tecnico.Especialidad</option>}</select>@Html.ValidationMessageFor(m => m.TecnicoID)</div><div><label>Fecha de asignación</label><input type="date" name="FechaAsignacion" value="@(Model.FechaAsignacion.ToString("yyyy-MM-dd"))" required />@Html.ValidationMessageFor(m => m.FechaAsignacion)</div><p><button class="btn btn-add" type="submit">Guardar</button> <a class="btn btn-edit" href="@Url.Action("Index")">Cancelar</a></p> }</div>
```

## Script SQL

El script completo está en el archivo separado `Database/SistemaMantenimiento.sql`, porque es más práctico ejecutarlo directamente desde SQL Server Management Studio.

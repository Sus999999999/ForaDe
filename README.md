# ForaDe

**Autores:**
- Jesus Alberto Manazano Garcia
- Omar Enrique Cano Gomez

Aplicación móvil desarrollada en **Flutter** con backend en **Supabase** y mapas con **OpenStreetMap** para buscar, publicar y gestionar departamentos en renta, con chat en tiempo real e historial de estancias.

---

## Ficha de distribución

- **Título:** ForaDe
- **Versión actual:** `1.0.0+1`
- **Categoría:** Estilo de vida / Bienes raíces / Vivienda
- **Plataforma:** Android (APK firmado)
- **Descripción corta:** Encuentra, publica y gestiona departamentos en renta con mapa interactivo y chat en tiempo real.
- **Descripción completa:** ForaDe conecta a personas que buscan un departamento (*rentadores*) con propietarios (*renteros*). Permite explorar opciones cercanas en un mapa interactivo con ubicación GPS, filtrar y guardar favoritos, consultar detalles y fotografías reales, comunicarse mediante chat en tiempo real y llevar el control de estancias. Incluye panel de administración para moderación y gestión de usuarios e inmuebles.

### Permisos y nota de privacidad

ForaDe solicita únicamente los permisos necesarios para su funcionamiento:
- **Internet (`INTERNET`):** Conexión con Supabase (autenticación, base de datos, almacenamiento de fotos y chat en tiempo real) y carga de mapas de OpenStreetMap.
- **Ubicación (`ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`):** Mostrar departamentos cercanos a tu posición actual y permitir ubicar inmuebles en el mapa.
- **Notificaciones (`POST_NOTIFICATIONS`):** Mostrar avisos locales sobre mensajes nuevos y actualizaciones de estancias.
- **Cámara / Galería:** Seleccionar o tomar fotografías para el perfil y la publicación de departamentos (cuando el usuario elige subir una imagen).

**Privacidad:** Los datos de registro (nombre, correo, rol y foto de perfil) y la información de departamentos/mensajes se almacenan de forma segura en Supabase con políticas de control de acceso (RLS) y autenticación JWT. No se comparten datos personales con terceros con fines publicitarios.

---

## Instalación desde GitHub Releases (Android)

1. Entra a la sección **[Releases](https://github.com/Sus999999999/ForaDe/releases)** del repositorio.
2. Descarga el archivo `app-release.apk` de la versión más reciente (por ejemplo `v1.0.0`).
3. En tu dispositivo Android, abre el archivo descargado; si el sistema lo solicita, autoriza la instalación desde tu navegador o gestor de archivos (*Instalar aplicaciones desconocidas*).
4. Completa la instalación y abre **ForaDe**.

> **Nota para compilación local:** El repositorio excluye el archivo `android/key.properties` y el keystore (`.jks`) por seguridad. Para generar un APK de producción localmente, configura `android/key.properties` con tu propia firma y ejecuta `flutter build apk --release`.

---

## Capturas de pantalla

Splash Screen <br>
<img width="209" height="429" alt="image" src="https://github.com/user-attachments/assets/e6307aff-d215-48b1-bccd-3f4b0d07d377" />
<br><br>

Autenticacion <br>
Pantalla para elegir un rol (el rol de administrador no se mostrara para el publico)
<br>
<img width="258" height="482" alt="image" src="https://github.com/user-attachments/assets/c5936249-03ca-4eca-916c-5f686772354e" />
<br><br>
Login con validacion <br>
<img width="258" height="479" alt="image" src="https://github.com/user-attachments/assets/b162d409-3271-4c19-896c-d5311425173d" />
<br><br>
Pantalla principal <br>
<img width="256" height="480" alt="image" src="https://github.com/user-attachments/assets/74b34645-0e8d-4e5c-94df-fe921ac4f87a" />
<br><br>
Sider con opciones <br>
<img width="260" height="479" alt="image" src="https://github.com/user-attachments/assets/ad3b94c0-239b-4f05-809c-05592f643abb" />
<br><br>

Dashboards <br>
El usuario rentero puede agregar departamentos / dashboard(barra lateral) <br>
<img width="254" height="479" alt="image" src="https://github.com/user-attachments/assets/0720c346-48b5-42da-ae32-2cc69fe5ffe8" />
<img width="247" height="476" alt="image" src="https://github.com/user-attachments/assets/7d6a7895-e645-43a6-b80f-f787ab96b073" />
<br><br>
El usuario rentador puede contactar con el rentero / dashboard(barra lateral) <br>
<img width="253" height="479" alt="image" src="https://github.com/user-attachments/assets/25202ff6-3637-4c5d-9b53-78734aecd5e2" />
<img width="248" height="477" alt="image" src="https://github.com/user-attachments/assets/65e85312-744c-4aa6-8803-13e2f2422486" />
<br><br>
El administrador puede administrar cualquier informacion / dashboard(barra lateral) <br>
<img width="252" height="473" alt="image" src="https://github.com/user-attachments/assets/79adf315-87db-4bc0-92a9-3430f65bb873" />
<img width="248" height="479" alt="image" src="https://github.com/user-attachments/assets/f098dc8c-274d-4a43-accd-578182883480" />
<br><br>

Listas <br>
Informacion del departamento <br>
<img width="257" height="473" alt="image" src="https://github.com/user-attachments/assets/1505b364-e554-4d94-998d-963dfbb9827a" />
<br><br>
Agregar departamento <br>
<img width="250" height="473" alt="image" src="https://github.com/user-attachments/assets/00a22f21-f3ed-467d-8085-6cf82b090a38" />
<br><br>

Formularios<br>
Administrador puede administrar toda la informacion <br>
<img width="248" height="478" alt="image" src="https://github.com/user-attachments/assets/86512073-6b7e-43d6-8596-200d3138e416" />
<img width="249" height="476" alt="image" src="https://github.com/user-attachments/assets/e42c02ed-cd61-4ab9-8247-c3541ef3e718" />
<br><br>
Rentador agrega departamento<br>
<img width="250" height="473" alt="image" src="https://github.com/user-attachments/assets/00a22f21-f3ed-467d-8085-6cf82b090a38" />
<img width="240" height="473" alt="image" src="https://github.com/user-attachments/assets/dac747b6-0c09-4aab-b55d-bd9e5b4f1c26" />
<br><br>
Rentero contacta con rentador<br>
<img width="248" height="479" alt="image" src="https://github.com/user-attachments/assets/0531bff4-5ae5-4f38-b6f7-40f31fbefffd" />
<img width="247" height="473" alt="image" src="https://github.com/user-attachments/assets/d37d15e1-f8ca-46d4-a51f-ba86faeb7f8d" />
<br><br>



Evidencia Funcional <br>
https://drive.google.com/file/d/1meZTUAdQK4rOS467MtMD-JTdi_fRk9Rs/view?usp=sharing


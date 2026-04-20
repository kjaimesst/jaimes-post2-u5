# Catálogo Web de Productos

Aplicación web desarrollada en Java utilizando Servlets, JSP y Apache Tomcat. Permite gestionar un catálogo de productos con funcionalidades básicas como agregar, visualizar y filtrar.



## Tecnologías utilizadas

* Java (JDK 17)
* Jakarta Servlet
* JSP (Java Server Pages)
* Apache Tomcat 10
* Maven
* HTML + CSS


## Funcionalidades

* ✔️ Visualización del catálogo de productos
* ✔️ Agregar nuevos productos
* ✔️ Filtrar productos por categoría
* ✔️ Búsqueda por nombre
* ✔️ Interfaz sencilla y estilizada 


## Estructura del proyecto

```
src/
 └── main/
     ├── java/
     │   └── com.ejemplo.servlet/
     │       └── CatalogoServlet.java
     │
     ├── webapp/
     │   ├── css/
     │   │   └── estilos.css
     │   ├── index.jsp
     │   └── WEB-INF/
     │       └── views/
     │           └── catalogo.jsp
```



## Cómo ejecutar el proyecto

1. Clonar el repositorio:

```
git clone <tu-repo>
```

2. Entrar al proyecto:

```
cd catalogo-web
```

3. Compilar el proyecto:

```
mvn clean package
```

4. Copiar el archivo `.war` generado en:

```
target/catalogo-web-1.0-SNAPSHOT.war
```

a la carpeta:

```
apache-tomcat-10.1.x/webapps/
```

5. Iniciar Tomcat:

```
bin/catalina.bat run
```

6. Abrir en el navegador:

```
http://localhost:8081/catalogo-web/catalogo
```



## Capturas del sistema

### Vista principal

![Vista principal](img/vista-principal.png)

### Filtro por categorías

![Vista principal](img/filtro-categoria.png)

### Carrito

![Vista principal](img/carrito.png)

---

## Autor
Oriana Jaimes 

Estudiante de Ingeniería de Sistemas

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Formulario Carrera</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"/>
</head>
<body class="p-4">
<h2>${carrera != null ? 'Editar' : 'Nueva'} Carrera</h2>
<form method="post" action="carreras">
    <input type="hidden" name="id" value="${carrera.id}"/>
    <div class="mb-3">
        <label>Nombre:</label>
        <input type="text" class="form-control" name="nombre" value="${carrera.nombre}" required/>
    </div>
    <div class="mb-3">
        <label>Código:</label>
        <input type="text" class="form-control" name="codigo" value="${carrera.codigo}" required/>
    </div>
    <div class="mb-3">
        <label>Facultad:</label>
        <input type="text" class="form-control" name="facultad" value="${carrera.facultad}" required/>
    </div>
    <div class="mb-3">
        <label>Nivel:</label>
        <select class="form-select" name="nivel">
            <option ${carrera.nivel == 'Técnico' ? 'selected' : ''}>Técnico</option>
            <option ${carrera.nivel == 'Licenciatura' ? 'selected' : ''}>Licenciatura</option>
            <option ${carrera.nivel == 'Maestría' ? 'selected' : ''}>Maestría</option>
        </select>
    </div>
    <div class="mb-3">
        <label>Modalidades:</label><br>
        <input type="checkbox" name="modalidades" value="Presencial" ${carrera.modalidades.contains('Presencial') ? 'checked' : ''}/> Presencial
        <input type="checkbox" name="modalidades" value="Virtual" ${carrera.modalidades.contains('Virtual') ? 'checked' : ''}/> Virtual
        <input type="checkbox" name="modalidades" value="Semipresencial" ${carrera.modalidades.contains('Semipresencial') ? 'checked' : ''}/> Semipresencial
    </div>
    <div class="mb-3">
        <label>Estado Activa:</label>
        <input type="checkbox" name="estadoActiva" ${carrera.estadoActiva ? 'checked' : ''}/>
    </div>
    <div class="mb-3">
        <label>Descripción:</label>
        <textarea class="form-control" name="descripcion">${carrera.descripcion}</textarea>
    </div>
    <button type="submit" class="btn btn-primary">Guardar</button>
    <a href="carreras?action=list" class="btn btn-secondary">Cancelar</a>
</form>
</body>
</html>

<form action="<%= request.getContextPath() %>/ReglamentacionServlet" method="post">
    <input type="text" name="titulo" placeholder="Título" required><br>

    <select name="categoria">
        <option value="1">Seguridad</option>
        <option value="2">Redes</option>
        <option value="3">Base de Datos</option>
        <option value="4">Hardware</option>
        <option value="5">Usuarios</option>
    </select><br>

    <textarea name="descripcion" placeholder="Descripción"></textarea><br>
    <textarea name="riesgo" placeholder="Riesgo"></textarea><br>
    <textarea name="recomendacion" placeholder="Recomendación"></textarea><br>

    <input type="date" name="fecha"><br>

    <button type="submit">Guardar</button>
</form>
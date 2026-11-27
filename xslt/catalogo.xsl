<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
  version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/catalogo">
    <table class="tabla-productos">
      <caption>Selección de cafés de Café Cibao</caption>

      <thead>
        <tr>
          <th scope="col">Producto</th>
          <th scope="col">Origen</th>
          <th scope="col">Proceso</th>
          <th scope="col">Tueste</th>
          <th scope="col">Presentación</th>
          <th scope="col">Precio</th>
          <th scope="col">Descripción</th>
        </tr>
      </thead>

      <tbody>
        <xsl:for-each select="producto">
          <tr>
            <td><xsl:value-of select="nombre"/></td>
            <td><xsl:value-of select="origen"/></td>
            <td><xsl:value-of select="proceso"/></td>
            <td><xsl:value-of select="tueste"/></td>
            <td><xsl:value-of select="presentacion"/></td>
            <td>
              RD$ <xsl:value-of select="format-number(precio, '#,##0.00')"/>
            </td>
            <td><xsl:value-of select="descripcion"/></td>
          </tr>
        </xsl:for-each>
      </tbody>
    </table>
  </xsl:template>

</xsl:stylesheet>
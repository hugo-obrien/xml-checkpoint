<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:key name="cities" match="item" use="@city"/>
    <xsl:key name="org-city" match="item" use="concat(@city, '|', @org)" />

    <xsl:template match="/">
        <html lang="">
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
                <title>Города</title>
            </head>
            <body>
                <h1>Города и компании</h1>
                <xsl:for-each select="org/item[generate-id() = generate-id(key('cities', @city)[1])]">
                    <xsl:value-of select="@city" />
                </xsl:for-each>
                <!--<table>
                    <xsl:for-each select="orgs/item">
                        <tr>
                            <td>
                                <xsl:value-of select="@city"/>
                            </td>
                            <td>
                                <xsl:value-of select="@org"/>
                            </td>
                            <td>
                                <xsl:value-of select="@title"/>
                            </td>
                            <td>
                                <xsl:value-of select="@value"/>
                            </td>
                        </tr>
                    </xsl:for-each>
                </table>-->
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
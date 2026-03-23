<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:key name="cities" match="item" use="@city"/>
    <xsl:key name="orgs" match="item" use="concat(@city,'|', @org)"/>

    <xsl:template match="/">
        <html lang="">
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
                <title>Города</title>
            </head>
            <body>
                <h1>Города и компании</h1>
                <xsl:for-each select="orgs/item[generate-id() = generate-id(key('cities', @city)[1])]">
                    <xsl:variable name="current-city" select="@city"/>
                    <h2>
                        <xsl:value-of select="$current-city"/>
                    </h2>
                    Всего товаров:
                    <xsl:value-of select="sum(key('cities', $current-city)/@value)"/>

                    <ul>
                        <xsl:for-each
                                select="key('cities', $current-city)[generate-id() = generate-id(key('orgs', concat($current-city, '|', @org))[1])]">
                            <xsl:variable name="current-org" select="@org"/>
                            <li>
                                <h3>
                                    <xsl:value-of select="@org"/>
                                </h3>
                            </li>
                            Всего товаров:
                            <xsl:value-of select="sum(key('orgs', concat($current-city, '|', $current-org))/@value)"/>

                            <ul>
                                <xsl:for-each select="key('orgs', concat($current-city, '|', $current-org))">
                                    <xsl:sort select="@title"/>
                                    <li>
                                        <xsl:value-of select="@title"/>
                                    </li>
                                </xsl:for-each>
                            </ul>
                        </xsl:for-each>
                    </ul>
                </xsl:for-each>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
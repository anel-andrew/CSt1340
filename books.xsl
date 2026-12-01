<?xml version="1.0" encoding="UTF-8"?>

<!-- This stylesheet turns the catalogue XML into a bookshop page. -->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns="http://www.w3.org/1999/xhtml">

    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

    <!-- Start with the catalogue, which contains all the books. -->
    <xsl:template match="/catalogue">
        <html lang="en">
            <head>
                <title>Book Catalogue | Cottage Bookshop</title>
                <meta name="viewport" content="width=device-width, initial-scale=1"/>
                <!-- Use the same colours and fonts as the homepage. -->
                <link rel="stylesheet" href="style.css"/>
            </head>

            <body>
                <main>
                    <h1>Cottage Bookshop</h1>
                    <!-- Change index.html here if the homepage has a different name. -->
                    <p><a href="page1.html">Back to bookshop</a></p>

                    <table>
                        <caption>Book catalogue</caption>
                        <thead>
                            <tr>
                                <th scope="col">Title</th>
                                <th scope="col">Author</th>
                                <th scope="col">Genre</th>
                                <th scope="col">Price</th>
                                <th scope="col">Availability</th>
                            </tr>
                        </thead>

                        <tbody>
                            <!-- Repeat this row for every book in the XML file. -->
                            <xsl:for-each select="book">
                                <tr>
                                    <td><xsl:value-of select="title"/></td>
                                    <td><xsl:value-of select="author"/></td>
                                    <td><xsl:value-of select="genre"/></td>

                                    <td>
                                        <!-- Read the currency, add a space, then show the price. -->
                                        <xsl:value-of select="price/@currency"/>
                                        <xsl:text> </xsl:text>
                                        <xsl:value-of select="price"/>
                                    </td>

                                    <td>
                                        <!-- The status is inside the opening availability tag. -->
                                        <xsl:choose>
                                            <xsl:when test="availability/@status = 'in-stock'">
                                                <span class="in-stock">In stock</span>
                                            </xsl:when>
                                            <xsl:when test="availability/@status = 'out-of-stock'">
                                                <span class="out-of-stock">Out of stock</span>
                                            </xsl:when>
                                            <xsl:otherwise>Status unavailable</xsl:otherwise>
                                        </xsl:choose>
                                    </td>
                                </tr>
                            </xsl:for-each>
                        </tbody>
                    </table>
                </main>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
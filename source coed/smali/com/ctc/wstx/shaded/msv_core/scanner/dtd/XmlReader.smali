###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;
.super Ljava/io/Reader;


# static fields
.field private static final MAXPUSHBACK:I = 0x200

.field private static final charsets:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private assignedEncoding:Ljava/lang/String;

.field private closed:Z

.field private in:Ljava/io/Reader;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->charsets:Ljava/util/HashMap;

    const-string v1, "UTF-16"

    const-string v2, "Unicode"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "ISO-10646-UCS-2"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-US"

    const-string v2, "cp037"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-CA"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-NL"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-WT"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-DK"

    const-string v2, "cp277"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-NO"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-FI"

    const-string v2, "cp278"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-SE"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-IT"

    const-string v2, "cp280"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-ES"

    const-string v2, "cp284"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-GB"

    const-string v2, "cp285"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-FR"

    const-string v2, "cp297"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-AR1"

    const-string v2, "cp420"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-HE"

    const-string v2, "cp424"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-BE"

    const-string v2, "cp500"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-CH"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-ROECE"

    const-string v2, "cp870"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-YU"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-IS"

    const-string v2, "cp871"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "EBCDIC-CP-AR2"

    const-string v2, "cp918"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Ljava/io/InputStream;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Ljava/io/Reader;-><init>(Ljava/lang/Object;)V

    instance-of v0, p1, Ljava/io/PushbackInputStream;

    if-eqz v0, :cond_a

    check-cast p1, Ljava/io/PushbackInputStream;

    goto :goto_12

    :cond_a
    new-instance v0, Ljava/io/PushbackInputStream;

    const/16 v1, 0x200

    invoke-direct {v0, p1, v1}, Ljava/io/PushbackInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object p1, v0

    :goto_12
    const/4 v0, 0x4

    new-array v1, v0, [B

    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_1f

    invoke-virtual {p1, v1, v3, v2}, Ljava/io/PushbackInputStream;->unread([BII)V

    :cond_1f
    if-ne v2, v0, :cond_a8

    aget-byte v0, v1, v3

    const/16 v2, 0xff

    and-int/2addr v0, v2

    const/16 v3, 0x3c

    const/16 v4, 0x3f

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v0, :cond_96

    if-eq v0, v3, :cond_6d

    const/16 v3, 0x4c

    if-eq v0, v3, :cond_53

    const-string v3, "UTF-16"

    const/16 v4, 0xfe

    if-eq v0, v4, :cond_49

    if-eq v0, v2, :cond_3f

    goto/16 :goto_a8

    :cond_3f
    aget-byte v0, v1, v7

    and-int/2addr v0, v2

    if-eq v0, v4, :cond_45

    goto :goto_a8

    :cond_45
    invoke-direct {p0, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_49
    aget-byte v0, v1, v7

    and-int/2addr v0, v2

    if-eq v0, v2, :cond_4f

    goto :goto_a8

    :cond_4f
    invoke-direct {p0, p1, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_53
    aget-byte v0, v1, v7

    const/16 v3, 0x6f

    if-ne v0, v3, :cond_a8

    aget-byte v0, v1, v6

    and-int/2addr v0, v2

    const/16 v3, 0xa7

    if-ne v0, v3, :cond_a8

    aget-byte v0, v1, v5

    and-int/2addr v0, v2

    const/16 v1, 0x94

    if-ne v0, v1, :cond_a8

    const-string v0, "CP037"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->useEncodingDecl(Ljava/io/PushbackInputStream;Ljava/lang/String;)V

    return-void

    :cond_6d
    aget-byte v0, v1, v7

    and-int/2addr v0, v2

    if-eqz v0, :cond_88

    if-eq v0, v4, :cond_75

    goto :goto_a8

    :cond_75
    aget-byte v0, v1, v6

    const/16 v2, 0x78

    if-ne v0, v2, :cond_a8

    aget-byte v0, v1, v5

    const/16 v1, 0x6d

    if-eq v0, v1, :cond_82

    goto :goto_a8

    :cond_82
    const-string v0, "UTF8"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->useEncodingDecl(Ljava/io/PushbackInputStream;Ljava/lang/String;)V

    return-void

    :cond_88
    aget-byte v0, v1, v6

    if-ne v0, v4, :cond_a8

    aget-byte v0, v1, v5

    if-nez v0, :cond_a8

    const-string v0, "UnicodeLittle"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_96
    aget-byte v0, v1, v7

    if-ne v0, v3, :cond_a8

    aget-byte v0, v1, v6

    if-nez v0, :cond_a8

    aget-byte v0, v1, v5

    if-ne v0, v4, :cond_a8

    const-string v0, "UnicodeBig"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_a8
    :goto_a8
    const-string v0, "UTF-8"

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void
.end method

.method public static createReader(Ljava/io/InputStream;)Ljava/io/Reader;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;-><init>(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static createReader(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/Reader;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_8

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;-><init>(Ljava/io/InputStream;)V

    return-object p1

    :cond_8
    const-string v0, "UTF-8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    const-string v0, "UTF8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_48

    :cond_19
    const-string v0, "US-ASCII"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const-string v0, "ASCII"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_42

    :cond_2a
    const-string v0, "ISO-8859-1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_38

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Iso8859_1Reader;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Iso8859_1Reader;-><init>(Ljava/io/InputStream;)V

    return-object p1

    :cond_38
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->std2java(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    return-object v0

    :cond_42
    :goto_42
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$AsciiReader;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$AsciiReader;-><init>(Ljava/io/InputStream;)V

    return-object p1

    :cond_48
    :goto_48
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;

    invoke-direct {p1, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;-><init>(Ljava/io/InputStream;)V

    return-object p1
.end method

.method private setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/Reader;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    return-void
.end method

.method private static std2java(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->charsets:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_f

    return-object v0

    :cond_f
    return-object p0
.end method

.method private useEncodingDecl(Ljava/io/PushbackInputStream;Ljava/lang/String;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x200

    new-array v3, v2, [B

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v2}, Ljava/io/PushbackInputStream;->read([BII)I

    move-result v2

    invoke-virtual {v1, v3, v4, v2}, Ljava/io/PushbackInputStream;->unread([BII)V

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v7, 0x4

    invoke-direct {v6, v3, v7, v2}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    move-object/from16 v2, p2

    invoke-direct {v5, v6, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/Reader;->read()I

    move-result v2

    const/16 v3, 0x6c

    const-string v6, "UTF-8"

    if-eq v2, v3, :cond_2b

    invoke-direct {v0, v1, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_2b
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_36
    const/16 v13, 0x1fb

    if-ge v7, v13, :cond_113

    invoke-virtual {v5}, Ljava/io/Reader;->read()I

    move-result v13

    const/4 v14, -0x1

    if-ne v13, v14, :cond_43

    goto/16 :goto_113

    :cond_43
    const/16 v14, 0x20

    if-eq v13, v14, :cond_10f

    const/16 v14, 0x9

    if-eq v13, v14, :cond_10f

    const/16 v14, 0xa

    if-eq v13, v14, :cond_10f

    const/16 v14, 0xd

    if-ne v13, v14, :cond_55

    goto/16 :goto_10f

    :cond_55
    if-nez v7, :cond_59

    goto/16 :goto_113

    :cond_59
    const/16 v14, 0x3f

    const/4 v15, 0x1

    if-ne v13, v14, :cond_60

    const/4 v8, 0x1

    goto :goto_69

    :cond_60
    if-eqz v8, :cond_69

    const/16 v8, 0x3e

    if-ne v13, v8, :cond_68

    goto/16 :goto_113

    :cond_68
    const/4 v8, 0x0

    :cond_69
    :goto_69
    if-eqz v9, :cond_df

    if-nez v10, :cond_6f

    goto/16 :goto_df

    :cond_6f
    int-to-char v14, v13

    invoke-static {v14}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v15

    if-eqz v15, :cond_78

    goto/16 :goto_10f

    :cond_78
    const/16 v15, 0x22

    if-eq v13, v15, :cond_80

    const/16 v15, 0x27

    if-ne v13, v15, :cond_db

    :cond_80
    if-nez v12, :cond_88

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    move v12, v14

    goto/16 :goto_10f

    :cond_88
    if-ne v13, v12, :cond_db

    const-string v13, "encoding"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_d9

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    :goto_98
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v4, v2, :cond_d3

    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x41

    if-lt v2, v3, :cond_ae

    const/16 v3, 0x5a

    if-le v2, v3, :cond_d0

    :cond_ae
    const/16 v3, 0x61

    if-lt v2, v3, :cond_b7

    const/16 v3, 0x7a

    if-gt v2, v3, :cond_b7

    goto :goto_d0

    :cond_b7
    if-nez v4, :cond_ba

    goto :goto_113

    :cond_ba
    if-lez v4, :cond_113

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_d0

    const/16 v3, 0x30

    if-lt v2, v3, :cond_c8

    const/16 v3, 0x39

    if-le v2, v3, :cond_d0

    :cond_c8
    const/16 v3, 0x2e

    if-eq v2, v3, :cond_d0

    const/16 v3, 0x5f

    if-ne v2, v3, :cond_113

    :cond_d0
    :goto_d0
    add-int/lit8 v4, v4, 0x1

    goto :goto_98

    :cond_d3
    iget-object v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void

    :cond_d9
    const/4 v9, 0x0

    goto :goto_10f

    :cond_db
    invoke-virtual {v2, v14}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_10f

    :cond_df
    :goto_df
    if-nez v11, :cond_f2

    int-to-char v13, v13

    invoke-static {v13}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v14

    if-eqz v14, :cond_e9

    goto :goto_10f

    :cond_e9
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->setLength(I)V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    move-object v11, v2

    const/4 v10, 0x0

    goto :goto_10f

    :cond_f2
    int-to-char v14, v13

    invoke-static {v14}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v16

    if-eqz v16, :cond_fe

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_10f

    :cond_fe
    const/16 v3, 0x3d

    if-ne v13, v3, :cond_10c

    if-nez v9, :cond_108

    invoke-virtual {v11}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_108
    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    goto :goto_10f

    :cond_10c
    invoke-virtual {v11, v14}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_10f
    :goto_10f
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_36

    :cond_113
    :goto_113
    invoke-direct {v0, v1, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->setEncoding(Ljava/io/InputStream;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->closed:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->closed:Z

    return-void
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->assignedEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public mark(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Ljava/io/Reader;->mark(I)V

    :cond_7
    return-void
.end method

.method public markSupported()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/io/Reader;->markSupported()Z

    move-result v0

    return v0
.end method

.method public read()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->closed:Z

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_10

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->close()V

    :cond_10
    return v0

    :cond_11
    new-instance v0, Ljava/io/IOException;

    const-string v1, "closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public read([CII)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result p1

    if-ne p1, v1, :cond_11

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->close()V

    :cond_11
    return p1
.end method

.method public ready()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    return v0
.end method

.method public reset()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/io/Reader;->reset()V

    :cond_7
    return-void
.end method

.method public skip(J)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->in:Ljava/io/Reader;

    if-nez v0, :cond_7

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_7
    invoke-virtual {v0, p1, p2}, Ljava/io/Reader;->skip(J)J

    move-result-wide p1

    return-wide p1
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader.AsciiReader (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader$AsciiReader)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$AsciiReader;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AsciiReader"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public read([CII)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, p3, :cond_55

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-lt v3, v4, :cond_25

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    array-length v5, v4

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-gtz v3, :cond_25

    if-gtz v3, :cond_55

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->close()V

    goto :goto_55

    :cond_25
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    aget-byte v3, v3, v4

    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_3b

    add-int v4, p2, v2

    int-to-char v3, v3

    aput-char v3, p1, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_3b
    new-instance p1, Ljava/io/CharConversionException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Illegal ASCII character, 0x"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    and-int/lit16 p3, v3, 0xff

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_55
    :goto_55
    if-nez v2, :cond_5c

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-gtz p1, :cond_5c

    return v1

    :cond_5c
    return v2
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader.BaseReader (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader$BaseReader)
.class abstract Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;
.super Ljava/io/Reader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "BaseReader"
.end annotation


# instance fields
.field protected buffer:[B

.field protected finish:I

.field protected instream:Ljava/io/InputStream;

.field protected start:I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0, p1}, Ljava/io/Reader;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    const/16 p1, 0x2000

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    :cond_11
    return-void
.end method

.method public ready()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    if-eqz v0, :cond_14

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    sub-int/2addr v1, v2

    if-gtz v1, :cond_14

    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    return v0

    :cond_14
    :goto_14
    const/4 v0, 0x1

    return v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader.Iso8859_1Reader (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader$Iso8859_1Reader)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Iso8859_1Reader;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Iso8859_1Reader"
.end annotation


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public read([CII)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, p3, :cond_39

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-lt v3, v4, :cond_25

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    array-length v5, v4

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-gtz v3, :cond_25

    if-gtz v3, :cond_39

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->close()V

    goto :goto_39

    :cond_25
    add-int v3, p2, v2

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    aget-byte v4, v4, v5

    and-int/lit16 v4, v4, 0xff

    int-to-char v4, v4

    aput-char v4, p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_39
    :goto_39
    if-nez v2, :cond_40

    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-gtz p1, :cond_40

    return v1

    :cond_40
    return v2
.end method

###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader.Utf8Reader (com.ctc.wstx.shaded.msv_core.scanner.dtd.XmlReader$Utf8Reader)
.class final Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Utf8Reader"
.end annotation


# instance fields
.field private nextChar:C


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;-><init>(Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public read([CII)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-gtz p3, :cond_4

    return v0

    :cond_4
    iget-char v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;->nextChar:C

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    aput-char v1, p1, p2

    iput-char v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;->nextChar:C

    const/4 v1, 0x1

    :goto_e
    const/4 v3, 0x0

    goto :goto_12

    :cond_10
    const/4 v1, 0x0

    goto :goto_e

    :goto_12
    const/4 v4, -0x1

    if-ge v1, p3, :cond_172

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    if-gt v3, v5, :cond_33

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    if-nez v3, :cond_22

    :goto_1f
    const/4 v3, -0x1

    goto/16 :goto_172

    :cond_22
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    array-length v6, v5

    invoke-virtual {v3, v5, v0, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    iput v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-gtz v3, :cond_33

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->close()V

    goto :goto_1f

    :cond_33
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    aget-byte v5, v3, v4

    and-int/lit16 v6, v5, 0xff

    and-int/lit16 v7, v5, 0x80

    if-nez v7, :cond_4c

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    add-int/lit8 v3, v1, 0x1

    add-int/2addr v1, p2

    int-to-char v4, v6

    aput-char v4, p1, v1

    move v1, v3

    move v3, v6

    goto :goto_12

    :cond_4c
    and-int/lit16 v6, v5, 0xe0

    const/16 v7, 0xc0

    if-ne v6, v7, :cond_63

    add-int/lit8 v6, v4, 0x1

    and-int/lit8 v5, v5, 0x1f

    shl-int/lit8 v5, v5, 0x6

    add-int/lit8 v4, v4, 0x2

    :try_start_5a
    aget-byte v3, v3, v6
    :try_end_5c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_5a .. :try_end_5c} :catch_60

    :goto_5c
    and-int/lit8 v3, v3, 0x3f

    add-int/2addr v5, v3

    goto :goto_bd

    :catch_60
    nop

    goto/16 :goto_105

    :cond_63
    and-int/lit16 v6, v5, 0xf0

    const/16 v8, 0xe0

    if-ne v6, v8, :cond_81

    add-int/lit8 v6, v4, 0x1

    and-int/lit8 v5, v5, 0xf

    shl-int/lit8 v5, v5, 0xc

    add-int/lit8 v8, v4, 0x2

    :try_start_71
    aget-byte v6, v3, v6
    :try_end_73
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_71 .. :try_end_73} :catch_7d

    and-int/lit8 v6, v6, 0x3f

    shl-int/lit8 v6, v6, 0x6

    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x3

    :try_start_7a
    aget-byte v3, v3, v8
    :try_end_7c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_7a .. :try_end_7c} :catch_60

    goto :goto_5c

    :catch_7d
    nop

    move v4, v8

    goto/16 :goto_105

    :cond_81
    and-int/lit16 v6, v5, 0xf8

    const/16 v8, 0xf0

    if-ne v6, v8, :cond_e2

    add-int/lit8 v6, v4, 0x1

    and-int/lit8 v5, v5, 0x7

    shl-int/lit8 v5, v5, 0x12

    add-int/lit8 v8, v4, 0x2

    :try_start_8f
    aget-byte v6, v3, v6
    :try_end_91
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_8f .. :try_end_91} :catch_7d

    and-int/lit8 v6, v6, 0x3f

    shl-int/lit8 v6, v6, 0xc

    add-int/2addr v5, v6

    add-int/lit8 v6, v4, 0x3

    :try_start_98
    aget-byte v8, v3, v8
    :try_end_9a
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_98 .. :try_end_9a} :catch_df

    and-int/lit8 v8, v8, 0x3f

    shl-int/lit8 v8, v8, 0x6

    add-int/2addr v5, v8

    add-int/lit8 v4, v4, 0x4

    :try_start_a1
    aget-byte v3, v3, v6

    and-int/lit8 v3, v3, 0x3f

    add-int/2addr v5, v3

    const v3, 0x10ffff

    if-gt v5, v3, :cond_bf

    const/high16 v3, 0x10000

    sub-int/2addr v5, v3

    and-int/lit16 v3, v5, 0x3ff

    const v6, 0xdc00

    add-int/2addr v3, v6

    int-to-char v3, v3

    iput-char v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;->nextChar:C

    shr-int/lit8 v3, v5, 0xa

    const v5, 0xd800

    add-int/2addr v5, v3

    :goto_bd
    move v3, v5

    goto :goto_106

    :cond_bf
    new-instance v3, Ljava/io/CharConversionException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "UTF-8 encoding of character 0x00"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " can\'t be converted to Unicode."

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v3

    :catch_df
    nop

    move v4, v6

    goto :goto_105

    :cond_e2
    new-instance v3, Ljava/io/CharConversionException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unconvertible UTF-8 character beginning with 0x"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iget v8, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    aget-byte v6, v6, v8

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_105
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_a1 .. :try_end_105} :catch_60

    :goto_105
    const/4 v3, 0x0

    :goto_106
    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    if-le v4, v5, :cond_139

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    iget v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    sub-int/2addr v5, v6

    invoke-static {v4, v6, v4, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    sub-int/2addr v4, v5

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->instream:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    array-length v7, v6

    sub-int/2addr v7, v4

    invoke-virtual {v5, v6, v4, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    if-ltz v4, :cond_12e

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    add-int/2addr v5, v4

    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->finish:I

    goto/16 :goto_12

    :cond_12e
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->close()V

    new-instance p1, Ljava/io/CharConversionException;

    const-string p2, "Partial UTF-8 char"

    invoke-direct {p1, p2}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_139
    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    add-int/2addr v5, v2

    :goto_13c
    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->start:I

    if-ge v5, v4, :cond_159

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->buffer:[B

    aget-byte v6, v6, v5

    and-int/2addr v6, v7

    const/16 v8, 0x80

    if-ne v6, v8, :cond_14e

    add-int/lit8 v5, v5, 0x1

    goto :goto_13c

    :cond_14e
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$BaseReader;->close()V

    new-instance p1, Ljava/io/CharConversionException;

    const-string p2, "Malformed UTF-8 char -- is an XML encoding declaration missing?"

    invoke-direct {p1, p2}, Ljava/io/CharConversionException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_159
    add-int/lit8 v4, v1, 0x1

    add-int v5, p2, v1

    int-to-char v6, v3

    aput-char v6, p1, v5

    iget-char v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;->nextChar:C

    if-eqz v5, :cond_16f

    if-ge v4, p3, :cond_16f

    add-int/lit8 v1, v1, 0x2

    add-int/2addr v4, p2

    aput-char v5, p1, v4

    iput-char v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader$Utf8Reader;->nextChar:C

    goto/16 :goto_12

    :cond_16f
    move v1, v4

    goto/16 :goto_12

    :cond_172
    :goto_172
    if-lez v1, :cond_175

    return v1

    :cond_175
    if-ne v3, v4, :cond_178

    const/4 v0, -0x1

    :cond_178
    return v0
.end method

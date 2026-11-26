###### Class com.ctc.wstx.io.TextEscaper (com.ctc.wstx.io.TextEscaper)
.class public final Lcom/ctc/wstx/io/TextEscaper;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static outputDTDText(Ljava/io/Writer;[CII)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :cond_1
    const/4 v0, 0x0

    move v1, p2

    :goto_3
    const/16 v2, 0x22

    const/16 v3, 0x25

    const/16 v4, 0x26

    if-ge v1, p3, :cond_17

    aget-char v0, p1, v1

    if-eq v0, v4, :cond_17

    if-eq v0, v3, :cond_17

    if-ne v0, v2, :cond_14

    goto :goto_17

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_17
    :goto_17
    sub-int v5, v1, p2

    if-lez v5, :cond_1e

    invoke-virtual {p0, p1, p2, v5}, Ljava/io/Writer;->write([CII)V

    :cond_1e
    if-ge v1, p3, :cond_37

    if-ne v0, v4, :cond_28

    const-string p2, "&amp;"

    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_37

    :cond_28
    if-ne v0, v3, :cond_30

    const-string p2, "&#37;"

    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_37

    :cond_30
    if-ne v0, v2, :cond_37

    const-string p2, "&#34;"

    invoke-virtual {p0, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_37
    :goto_37
    add-int/lit8 p2, v1, 0x1

    if-lt p2, p3, :cond_1

    return-void
.end method

.method public static writeEscapedAttrValue(Ljava/io/Writer;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_6
    move v3, v2

    const/4 v4, 0x0

    :goto_8
    const/16 v5, 0x22

    const/16 v6, 0x26

    const/16 v7, 0x3c

    if-ge v3, v0, :cond_1e

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v7, :cond_1e

    if-eq v4, v6, :cond_1e

    if-ne v4, v5, :cond_1b

    goto :goto_1e

    :cond_1b
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_1e
    :goto_1e
    sub-int v8, v3, v2

    if-lez v8, :cond_25

    invoke-virtual {p0, p1, v2, v8}, Ljava/io/Writer;->write(Ljava/lang/String;II)V

    :cond_25
    if-ge v3, v0, :cond_3e

    if-ne v4, v7, :cond_2f

    const-string v2, "&lt;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_3e

    :cond_2f
    if-ne v4, v6, :cond_37

    const-string v2, "&amp;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_3e

    :cond_37
    if-ne v4, v5, :cond_3e

    const-string v2, "&quot;"

    invoke-virtual {p0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_3e
    :goto_3e
    add-int/lit8 v2, v3, 0x1

    if-lt v2, v0, :cond_6

    return-void
.end method

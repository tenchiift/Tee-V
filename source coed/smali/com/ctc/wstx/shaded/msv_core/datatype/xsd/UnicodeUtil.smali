###### Class com.ctc.wstx.shaded.msv_core.datatype.xsd.UnicodeUtil (com.ctc.wstx.shaded.msv_core.datatype.xsd.UnicodeUtil)
.class public Lcom/ctc/wstx/shaded/msv_core/datatype/xsd/UnicodeUtil;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static countLength(Ljava/lang/String;)I
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v1, v0, :cond_1c

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const v4, 0xd800

    if-gt v4, v3, :cond_17

    const v4, 0xdc00

    if-ge v3, v4, :cond_17

    goto :goto_19

    :cond_17
    add-int/lit8 v2, v2, 0x1

    :goto_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    return v2
.end method

###### Class com.ctc.wstx.shaded.msv_core.datatype.regexp.RangeToken (com.ctc.wstx.shaded.msv_core.datatype.regexp.RangeToken)
.class final Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
.super Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final MAPSIZE:I = 0x100


# instance fields
.field compacted:Z

.field icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

.field map:[I

.field nonMapIndex:I

.field ranges:[I

.field sorted:Z


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;-><init>(I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setSorted(Z)V

    return-void
.end method

.method public static complementRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;
    .registers 12

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1f

    const/4 v1, 0x5

    if-ne v0, v1, :cond_9

    goto :goto_1f

    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Token#complementRanges(): must be RANGE: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    :goto_1f
    check-cast p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v0

    add-int/lit8 v2, v1, 0x2

    const/4 v3, 0x0

    aget v4, v0, v3

    if-nez v4, :cond_32

    goto :goto_33

    :cond_32
    move v1, v2

    :goto_33
    array-length v2, v0

    const/4 v4, 0x1

    sub-int/2addr v2, v4

    aget v0, v0, v2

    const v2, 0x10ffff

    if-ne v0, v2, :cond_3f

    add-int/lit8 v1, v1, -0x2

    :cond_3f
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v5

    new-array v1, v1, [I

    iput-object v1, v5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v7, v6, v3

    const/4 v8, 0x2

    if-lez v7, :cond_56

    aput v3, v1, v3

    aget v3, v6, v3

    sub-int/2addr v3, v4

    aput v3, v1, v4

    const/4 v3, 0x2

    :cond_56
    const/4 v1, 0x1

    :goto_57
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v7, v6

    sub-int/2addr v7, v8

    if-ge v1, v7, :cond_72

    iget-object v7, v5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v9, v3, 0x1

    aget v10, v6, v1

    add-int/2addr v10, v4

    aput v10, v7, v3

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v10, v1, 0x1

    aget v6, v6, v10

    sub-int/2addr v6, v4

    aput v6, v7, v9

    add-int/lit8 v1, v1, 0x2

    goto :goto_57

    :cond_72
    if-eq v0, v2, :cond_7d

    iget-object p0, v5, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v1, v3, 0x1

    add-int/2addr v0, v4

    aput v0, p0, v3

    aput v2, p0, v1

    :cond_7d
    invoke-direct {v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setCompacted()V

    return-object v5
.end method

.method private createMap()V
    .registers 10

    const/16 v0, 0x8

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->nonMapIndex:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v0, :cond_16

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    aput v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_16
    :goto_16
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v2, v0

    if-ge v1, v2, :cond_44

    aget v2, v0, v1

    add-int/lit8 v3, v1, 0x1

    aget v0, v0, v3

    const/16 v3, 0x100

    if-ge v2, v3, :cond_42

    :goto_25
    if-gt v2, v0, :cond_3a

    if-ge v2, v3, :cond_3a

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    div-int/lit8 v5, v2, 0x20

    aget v6, v4, v5

    and-int/lit8 v7, v2, 0x1f

    const/4 v8, 0x1

    shl-int v7, v8, v7

    or-int/2addr v6, v7

    aput v6, v4, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_3a
    if-lt v0, v3, :cond_3f

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->nonMapIndex:I

    return-void

    :cond_3f
    add-int/lit8 v1, v1, 0x2

    goto :goto_16

    :cond_42
    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->nonMapIndex:I

    :cond_44
    return-void
.end method

.method private static escapeCharInCharClass(I)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x9

    if-eq p0, v0, :cond_af

    const/16 v0, 0xa

    if-eq p0, v0, :cond_ac

    const/16 v0, 0xc

    if-eq p0, v0, :cond_a9

    const/16 v0, 0xd

    if-eq p0, v0, :cond_a6

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_a3

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_93

    const/16 v0, 0x2d

    if-eq p0, v0, :cond_93

    packed-switch p0, :pswitch_data_b2

    const/16 v0, 0x20

    const-string v1, "0"

    if-ge p0, v0, :cond_52

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_52
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_83

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\v"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_93
    :pswitch_93
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\\"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a3
    const-string p0, "\\e"

    return-object p0

    :cond_a6
    const-string p0, "\\r"

    return-object p0

    :cond_a9
    const-string p0, "\\f"

    return-object p0

    :cond_ac
    const-string p0, "\\n"

    return-object p0

    :cond_af
    const-string p0, "\\t"

    return-object p0

    :pswitch_data_b2
    .packed-switch 0x5b
        :pswitch_93
        :pswitch_93
        :pswitch_93
        :pswitch_93
    .end packed-switch
.end method

.method private final isCompacted()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compacted:Z

    return v0
.end method

.method private final isSorted()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sorted:Z

    return v0
.end method

.method private final setCompacted()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compacted:Z

    return-void
.end method

.method private final setSorted(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sorted:Z

    if-nez p1, :cond_7

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compacted:Z

    :cond_7
    return-void
.end method


# virtual methods
.method public addRange(II)V
    .registers 10

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    if-gt p1, p2, :cond_6

    goto :goto_9

    :cond_6
    move v6, p2

    move p2, p1

    move p1, v6

    :goto_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1c

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aput p1, v0, v1

    aput p2, v0, v2

    invoke-direct {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setSorted(Z)V

    return-void

    :cond_1c
    array-length v3, v0

    add-int/lit8 v4, v3, -0x1

    aget v5, v0, v4

    add-int/2addr v5, v2

    if-ne v5, p1, :cond_27

    aput p2, v0, v4

    return-void

    :cond_27
    add-int/lit8 v2, v3, 0x2

    new-array v2, v2, [I

    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v0, v2, v4

    if-lt v0, p1, :cond_37

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setSorted(Z)V

    :cond_37
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v1, v3, 0x1

    aput p1, v0, v3

    aput p2, v0, v1

    iget-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sorted:Z

    if-nez p1, :cond_46

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    :cond_46
    return-void
.end method

.method public compactRanges()V
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-eqz v0, :cond_a0

    array-length v0, v0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_a

    goto/16 :goto_a0

    :cond_a
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->isCompacted()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_a0

    :cond_12
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_15
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v4, v3

    if-ge v1, v4, :cond_93

    if-eq v2, v1, :cond_2b

    add-int/lit8 v4, v1, 0x1

    aget v5, v3, v1

    aput v5, v3, v2

    add-int/lit8 v5, v2, 0x1

    add-int/lit8 v1, v1, 0x2

    aget v4, v3, v4

    aput v4, v3, v5

    goto :goto_2d

    :cond_2b
    add-int/lit8 v1, v1, 0x2

    :goto_2d
    add-int/lit8 v4, v2, 0x1

    aget v3, v3, v4

    :goto_31
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v6, v5

    if-ge v1, v6, :cond_90

    add-int/lit8 v6, v3, 0x1

    aget v7, v5, v1

    if-ge v6, v7, :cond_3d

    goto :goto_90

    :cond_3d
    if-ne v6, v7, :cond_48

    add-int/lit8 v3, v1, 0x1

    aget v3, v5, v3

    aput v3, v5, v4

    :goto_45
    add-int/lit8 v1, v1, 0x2

    goto :goto_31

    :cond_48
    add-int/lit8 v6, v1, 0x1

    aget v7, v5, v6

    if-lt v3, v7, :cond_4f

    goto :goto_45

    :cond_4f
    if-ge v3, v7, :cond_57

    aput v7, v5, v4

    add-int/lit8 v1, v1, 0x2

    move v3, v7

    goto :goto_31

    :cond_57
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Token#compactRanges(): Internel Error: ["

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v2, v5, v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v4, v5, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v1, v4, v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v1, v1, v6

    const-string v2, "]"

    invoke-static {v3, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_90
    :goto_90
    add-int/lit8 v2, v2, 0x2

    goto :goto_15

    :cond_93
    array-length v1, v3

    if-eq v2, v1, :cond_9d

    new-array v1, v2, [I

    invoke-static {v3, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    :cond_9d
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setCompacted()V

    :cond_a0
    :goto_a0
    return-void
.end method

.method public dumpRanges()V
    .registers 6

    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "RANGE: "

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-eqz v0, :cond_3e

    const/4 v0, 0x0

    :goto_c
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    if-ge v0, v1, :cond_45

    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v4, v0, 0x1

    aget v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x2

    goto :goto_c

    :cond_3e
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, " NULL"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_45
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized getCaseInsensitiveToken()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    .registers 9

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_11

    if-eqz v0, :cond_7

    monitor-exit p0

    return-object v0

    :cond_7
    :try_start_7
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_14

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    goto :goto_18

    :catchall_11
    move-exception v0

    goto/16 :goto_7d

    :cond_14
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v0

    :goto_18
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1a
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v5, v4

    const v6, 0xffff

    if-ge v3, v5, :cond_40

    aget v4, v4, v3

    :goto_24
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v7, v3, 0x1

    aget v5, v5, v7

    if-gt v4, v5, :cond_3d

    if-le v4, v6, :cond_32

    invoke-virtual {v0, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    goto :goto_3a

    :cond_32
    int-to-char v5, v4

    invoke-static {v5}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v5

    invoke-virtual {v0, v5, v5}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :goto_3a
    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_3d
    add-int/lit8 v3, v3, 0x2

    goto :goto_1a

    :cond_40
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    if-ne v3, v1, :cond_49

    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    goto :goto_4d

    :cond_49
    invoke-static {}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->createNRange()Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    move-result-object v1

    :goto_4d
    iget-object v3, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v4, v3

    if-ge v2, v4, :cond_70

    aget v3, v3, v2

    :goto_54
    iget-object v4, v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v5, v2, 0x1

    aget v4, v4, v5

    if-gt v3, v4, :cond_6d

    if-le v3, v6, :cond_62

    invoke-virtual {v1, v3, v3}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    goto :goto_6a

    :cond_62
    int-to-char v4, v3

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v1, v4, v4}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->addRange(II)V

    :goto_6a
    add-int/lit8 v3, v3, 0x1

    goto :goto_54

    :cond_6d
    add-int/lit8 v2, v2, 0x2

    goto :goto_4d

    :cond_70
    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-virtual {v1, p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;
    :try_end_7b
    .catchall {:try_start_7 .. :try_end_7b} :catchall_11

    monitor-exit p0

    return-object v1

    :goto_7d
    :try_start_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_11

    throw v0
.end method

.method public intersectRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 14

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-eqz v0, :cond_d6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-nez v0, :cond_c

    goto/16 :goto_d6

    :cond_c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v0, v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    add-int/2addr v0, v1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_28
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v6, v5

    if-ge v2, v6, :cond_b9

    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v7, v6

    if-ge v3, v7, :cond_b9

    aget v7, v5, v2

    add-int/lit8 v8, v2, 0x1

    aget v9, v5, v8

    aget v10, v6, v3

    add-int/lit8 v11, v3, 0x1

    aget v6, v6, v11

    if-ge v9, v10, :cond_43

    :goto_40
    add-int/lit8 v2, v2, 0x2

    goto :goto_28

    :cond_43
    if-lt v9, v10, :cond_7d

    if-gt v7, v6, :cond_7d

    if-gt v10, v7, :cond_54

    if-gt v9, v6, :cond_54

    add-int/lit8 v5, v4, 0x1

    aput v7, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput v9, v0, v5

    goto :goto_40

    :cond_54
    if-gt v10, v7, :cond_65

    add-int/lit8 v8, v4, 0x1

    aput v7, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput v6, v0, v8

    add-int/lit8 v6, v6, 0x1

    aput v6, v5, v2

    :goto_62
    add-int/lit8 v3, v3, 0x2

    goto :goto_28

    :cond_65
    if-gt v9, v6, :cond_70

    add-int/lit8 v5, v4, 0x1

    aput v10, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput v9, v0, v5

    goto :goto_40

    :cond_70
    add-int/lit8 v7, v4, 0x1

    aput v10, v0, v4

    add-int/lit8 v4, v4, 0x2

    aput v6, v0, v7

    add-int/lit8 v6, v6, 0x1

    aput v6, v5, v2

    goto :goto_28

    :cond_7d
    if-ge v6, v7, :cond_80

    goto :goto_62

    :cond_80
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Token#intersectRanges(): Internal Error: ["

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v2, v4, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v4, v4, v8

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] & ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v3, v4, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget p1, p1, v11

    const-string v2, "]"

    invoke-static {v1, p1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b9
    :goto_b9
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v3, p1

    if-ge v2, v3, :cond_cf

    add-int/lit8 v3, v4, 0x1

    add-int/lit8 v5, v2, 0x1

    aget v6, p1, v2

    aput v6, v0, v4

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v2, v2, 0x2

    aget p1, p1, v5

    aput p1, v0, v3

    goto :goto_b9

    :cond_cf
    new-array p1, v4, [I

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    invoke-static {v0, v1, p1, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_d6
    :goto_d6
    return-void
.end method

.method public match(I)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    if-nez v0, :cond_7

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->createMap()V

    :cond_7
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x4

    const/16 v2, 0x100

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v1, :cond_37

    if-ge p1, v2, :cond_21

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    div-int/lit8 v1, p1, 0x20

    aget v0, v0, v1

    and-int/lit8 p1, p1, 0x1f

    shl-int p1, v4, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_20

    return v4

    :cond_20
    return v3

    :cond_21
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->nonMapIndex:I

    :goto_23
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v2, v1

    if-ge v0, v2, :cond_36

    aget v2, v1, v0

    if-gt v2, p1, :cond_33

    add-int/lit8 v2, v0, 0x1

    aget v1, v1, v2

    if-gt p1, v1, :cond_33

    return v4

    :cond_33
    add-int/lit8 v0, v0, 0x2

    goto :goto_23

    :cond_36
    return v3

    :cond_37
    if-ge p1, v2, :cond_48

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->map:[I

    div-int/lit8 v1, p1, 0x20

    aget v0, v0, v1

    and-int/lit8 p1, p1, 0x1f

    shl-int p1, v4, p1

    and-int/2addr p1, v0

    if-nez p1, :cond_47

    return v4

    :cond_47
    return v3

    :cond_48
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->nonMapIndex:I

    :goto_4a
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v2, v1

    if-ge v0, v2, :cond_5d

    aget v2, v1, v0

    if-gt v2, p1, :cond_5a

    add-int/lit8 v2, v0, 0x1

    aget v1, v1, v2

    if-gt p1, v1, :cond_5a

    return v3

    :cond_5a
    add-int/lit8 v0, v0, 0x2

    goto :goto_4a

    :cond_5d
    return v4
.end method

.method public mergeRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 12

    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-nez v0, :cond_d

    return-void

    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setSorted(Z)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    const/4 v1, 0x0

    if-nez v0, :cond_27

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v2, p1

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_27
    array-length v0, v0

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v2, v2

    add-int/2addr v0, v2

    new-array v0, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_30
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v5, v4

    if-lt v1, v5, :cond_3e

    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v5, v5

    if-ge v2, v5, :cond_3b

    goto :goto_3e

    :cond_3b
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    return-void

    :cond_3e
    :goto_3e
    array-length v5, v4

    if-lt v1, v5, :cond_54

    add-int/lit8 v4, v3, 0x1

    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    add-int/lit8 v6, v2, 0x1

    aget v7, v5, v2

    aput v7, v0, v3

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v2, v2, 0x2

    aget v5, v5, v6

    aput v5, v0, v4

    goto :goto_30

    :cond_54
    iget-object v5, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v6, v5

    if-lt v2, v6, :cond_6a

    add-int/lit8 v5, v3, 0x1

    add-int/lit8 v6, v1, 0x1

    aget v7, v4, v1

    aput v7, v0, v3

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v1, v1, 0x2

    aget v4, v4, v6

    aput v4, v0, v5

    goto :goto_30

    :cond_6a
    aget v6, v5, v2

    aget v7, v4, v1

    if-lt v6, v7, :cond_8c

    if-ne v6, v7, :cond_7d

    add-int/lit8 v8, v2, 0x1

    aget v8, v5, v8

    add-int/lit8 v9, v1, 0x1

    aget v9, v4, v9

    if-ge v8, v9, :cond_7d

    goto :goto_8c

    :cond_7d
    add-int/lit8 v5, v3, 0x1

    add-int/lit8 v6, v1, 0x1

    aput v7, v0, v3

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v1, v1, 0x2

    aget v4, v4, v6

    aput v4, v0, v5

    goto :goto_30

    :cond_8c
    :goto_8c
    add-int/lit8 v4, v3, 0x1

    add-int/lit8 v7, v2, 0x1

    aput v6, v0, v3

    add-int/lit8 v3, v3, 0x2

    add-int/lit8 v2, v2, 0x2

    aget v5, v5, v7

    aput v5, v0, v4

    goto :goto_30
.end method

.method public sortRanges()V
    .registers 9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->isSorted()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_b

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-nez v0, :cond_c

    :goto_b
    return-void

    :cond_c
    array-length v0, v0

    add-int/lit8 v0, v0, -0x4

    :goto_f
    if-ltz v0, :cond_3f

    const/4 v1, 0x0

    :goto_12
    if-gt v1, v0, :cond_3c

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v3, v2, v1

    add-int/lit8 v4, v1, 0x2

    aget v5, v2, v4

    if-gt v3, v5, :cond_2a

    if-ne v3, v5, :cond_3a

    add-int/lit8 v6, v1, 0x1

    aget v6, v2, v6

    add-int/lit8 v7, v1, 0x3

    aget v7, v2, v7

    if-le v6, v7, :cond_3a

    :cond_2a
    aput v3, v2, v4

    aput v5, v2, v1

    add-int/lit8 v3, v1, 0x3

    aget v5, v2, v3

    add-int/lit8 v1, v1, 0x1

    aget v6, v2, v1

    aput v6, v2, v3

    aput v5, v2, v1

    :cond_3a
    move v1, v4

    goto :goto_12

    :cond_3c
    add-int/lit8 v0, v0, -0x2

    goto :goto_f

    :cond_3f
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->setSorted(Z)V

    return-void
.end method

.method public subtractRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V
    .registers 14

    iget v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_9

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->intersectRanges(Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;)V

    return-void

    :cond_9
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-eqz v0, :cond_df

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    if-nez v0, :cond_15

    goto/16 :goto_df

    :cond_15
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->icaseCache:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->sortRanges()V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->compactRanges()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v0, v0

    iget-object v1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    add-int/2addr v0, v1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_31
    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v6, v5

    if-ge v2, v6, :cond_c2

    iget-object v6, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v7, v6

    if-ge v3, v7, :cond_c2

    aget v7, v5, v2

    add-int/lit8 v8, v2, 0x1

    aget v9, v5, v8

    aget v10, v6, v3

    add-int/lit8 v11, v3, 0x1

    aget v6, v6, v11

    if-ge v9, v10, :cond_56

    add-int/lit8 v6, v4, 0x1

    aput v7, v0, v4

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v2, v2, 0x2

    aget v5, v5, v8

    aput v5, v0, v6

    goto :goto_31

    :cond_56
    if-lt v9, v10, :cond_86

    if-gt v7, v6, :cond_86

    if-gt v10, v7, :cond_61

    if-gt v9, v6, :cond_61

    :goto_5e
    add-int/lit8 v2, v2, 0x2

    goto :goto_31

    :cond_61
    if-gt v10, v7, :cond_6a

    add-int/lit8 v6, v6, 0x1

    aput v6, v5, v2

    :goto_67
    add-int/lit8 v3, v3, 0x2

    goto :goto_31

    :cond_6a
    if-gt v9, v6, :cond_77

    add-int/lit8 v5, v4, 0x1

    aput v7, v0, v4

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v10, v10, -0x1

    aput v10, v0, v5

    goto :goto_5e

    :cond_77
    add-int/lit8 v8, v4, 0x1

    aput v7, v0, v4

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v10, v10, -0x1

    aput v10, v0, v8

    add-int/lit8 v6, v6, 0x1

    aput v6, v5, v2

    goto :goto_67

    :cond_86
    if-ge v6, v7, :cond_89

    goto :goto_67

    :cond_89
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Token#subtractRanges(): Internal Error: ["

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v2, v4, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v4, v4, v8

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] - ["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v3, v4, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget p1, p1, v11

    const-string v2, "]"

    invoke-static {v1, p1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c2
    :goto_c2
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v3, p1

    if-ge v2, v3, :cond_d8

    add-int/lit8 v3, v4, 0x1

    add-int/lit8 v5, v2, 0x1

    aget v6, p1, v2

    aput v6, v0, v4

    add-int/lit8 v4, v4, 0x2

    add-int/lit8 v2, v2, 0x2

    aget p1, p1, v5

    aput p1, v0, v3

    goto :goto_c2

    :cond_d8
    new-array p1, v4, [I

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    invoke-static {v0, v1, p1, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_df
    :goto_df
    return-void
.end method

.method public toString(I)Ljava/lang/String;
    .registers 10

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->type:I

    const/4 v1, 0x4

    const-string v2, "]"

    const/16 v3, 0x2d

    const-string v4, ","

    const/4 v5, 0x0

    if-ne v0, v1, :cond_6f

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_dot:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_13

    const-string p1, "."

    return-object p1

    :cond_13
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_1a

    const-string p1, "\\d"

    return-object p1

    :cond_1a
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_21

    const-string p1, "\\w"

    return-object p1

    :cond_21
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_28

    const-string p1, "\\s"

    return-object p1

    :cond_28
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    :goto_2f
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    if-ge v5, v1, :cond_67

    and-int/lit16 v1, p1, 0x400

    if-eqz v1, :cond_3d

    if-lez v5, :cond_3d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3d
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v6, v1, v5

    add-int/lit8 v7, v5, 0x1

    aget v1, v1, v7

    if-ne v6, v1, :cond_4f

    invoke-static {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_64

    :cond_4f
    invoke-static {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v1, v1, v7

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_64
    add-int/lit8 v5, v5, 0x2

    goto :goto_2f

    :cond_67
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_6f
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_0to9:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_76

    const-string p1, "\\D"

    return-object p1

    :cond_76
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_wordchars:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_7d

    const-string p1, "\\W"

    return-object p1

    :cond_7d
    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;->token_not_spaces:Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/Token;

    if-ne p0, v0, :cond_84

    const-string p1, "\\S"

    return-object p1

    :cond_84
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "[^"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    :goto_8b
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    array-length v1, v1

    if-ge v5, v1, :cond_c3

    and-int/lit16 v1, p1, 0x400

    if-eqz v1, :cond_99

    if-lez v5, :cond_99

    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_99
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v6, v1, v5

    add-int/lit8 v7, v5, 0x1

    aget v1, v1, v7

    if-ne v6, v1, :cond_ab

    invoke-static {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_c0

    :cond_ab
    invoke-static {v6}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->ranges:[I

    aget v1, v1, v7

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/datatype/regexp/RangeToken;->escapeCharInCharClass(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_c0
    add-int/lit8 v5, v5, 0x2

    goto :goto_8b

    :cond_c3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

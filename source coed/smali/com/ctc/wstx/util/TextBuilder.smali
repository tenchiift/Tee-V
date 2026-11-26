###### Class com.ctc.wstx.util.TextBuilder (com.ctc.wstx.util.TextBuilder)
.class public final Lcom/ctc/wstx/util/TextBuilder;
.super Ljava/lang/Object;


# static fields
.field private static final MAX_LEN:I = 0x78

.field private static final MIN_LEN:I = 0x3c


# instance fields
.field private mBuffer:[C

.field private mBufferLen:I

.field private mResultString:Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    shl-int/lit8 p1, p1, 0x4

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_c

    const/16 p1, 0x3c

    goto :goto_12

    :cond_c
    const/16 v0, 0x78

    if-le p1, v0, :cond_12

    const/16 p1, 0x78

    :cond_12
    :goto_12
    new-array p1, p1, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    return-void
.end method

.method private resize(I)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    array-length v1, v0

    shr-int/lit8 v2, v1, 0x1

    iget v3, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    sub-int v4, v1, v3

    sub-int/2addr p1, v4

    if-ge v2, p1, :cond_d

    move v2, p1

    :cond_d
    add-int/2addr v1, v2

    new-array p1, v1, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    const/4 v1, 0x0

    invoke-static {v0, v1, p1, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method


# virtual methods
.method public append(C)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/TextBuilder;->resize(I)V

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    aput-char p1, v0, v1

    return-void
.end method

.method public append([CII)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    array-length v0, v0

    iget v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    sub-int/2addr v0, v1

    if-le p3, v0, :cond_b

    invoke-direct {p0, p3}, Lcom/ctc/wstx/util/TextBuilder;->resize(I)V

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    iget v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    return-void
.end method

.method public bufferFull(I)[C
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    array-length v0, v0

    iput v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    invoke-direct {p0, p1}, Lcom/ctc/wstx/util/TextBuilder;->resize(I)V

    iget-object p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    return-object p1
.end method

.method public getAllValues()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mResultString:Ljava/lang/String;

    if-nez v0, :cond_10

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mResultString:Ljava/lang/String;

    :cond_10
    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mResultString:Ljava/lang/String;

    return-object v0
.end method

.method public getCharBuffer()[C
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    return-object v0
.end method

.method public getCharSize()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    return v0
.end method

.method public isEmpty()Z
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/util/TextBuilder;->mResultString:Ljava/lang/String;

    return-void
.end method

.method public setBufferSize(I)V
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/util/TextBuilder;->mBuffer:[C

    const/4 v2, 0x0

    iget v3, p0, Lcom/ctc/wstx/util/TextBuilder;->mBufferLen:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

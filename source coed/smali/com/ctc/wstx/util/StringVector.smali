###### Class com.ctc.wstx.util.StringVector (com.ctc.wstx.util.StringVector)
.class public final Lcom/ctc/wstx/util/StringVector;
.super Ljava/lang/Object;


# instance fields
.field private mSize:I

.field private mStrings:[Ljava/lang/String;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addString(Ljava/lang/String;)V
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    iget-object v1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    array-length v2, v1

    if-ne v0, v2, :cond_13

    array-length v0, v1

    shl-int/lit8 v2, v0, 0x1

    add-int/2addr v2, v0

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    aput-object p1, v0, v1

    return-void
.end method

.method public addStrings(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    array-length v2, v1

    if-le v0, v2, :cond_15

    array-length v0, v1

    shl-int/lit8 v2, v0, 0x1

    add-int/2addr v2, v0

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v3, v2, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_15
    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    aput-object p1, v0, v1

    add-int/lit8 p1, v1, 0x1

    aput-object p2, v0, p1

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    return-void
.end method

.method public asArray()[Ljava/lang/String;
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    new-array v1, v0, [Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

.method public clear(Z)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_10

    iget p1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p1, :cond_10

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_10
    iput v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    return-void
.end method

.method public containsInterned(Ljava/lang/String;)Z
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_11

    aget-object v4, v0, v3

    if-ne v4, p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_11
    return v2
.end method

.method public findLastByValueNonInterned(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-lez v0, :cond_1f

    iget-object v1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v1, v1, v0

    if-eq v1, p1, :cond_18

    if-eqz v1, :cond_15

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_18

    :cond_15
    add-int/lit8 v0, v0, -0x2

    goto :goto_4

    :cond_18
    :goto_18
    iget-object p1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    return-object p1

    :cond_1f
    const/4 p1, 0x0

    return-object p1
.end method

.method public findLastFromMap(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    :goto_2
    add-int/lit8 v1, v0, -0x2

    if-ltz v1, :cond_13

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v3, v2, v1

    if-ne v3, p1, :cond_11

    add-int/lit8 v0, v0, -0x1

    aget-object p1, v2, v0

    return-object p1

    :cond_11
    move v0, v1

    goto :goto_2

    :cond_13
    const/4 p1, 0x0

    return-object p1
.end method

.method public findLastIndexByValueNonInterned(Ljava/lang/String;)I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-lez v0, :cond_1b

    iget-object v1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v1, v1, v0

    if-eq v1, p1, :cond_18

    if-eqz v1, :cond_15

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_18

    :cond_15
    add-int/lit8 v0, v0, -0x2

    goto :goto_4

    :cond_18
    :goto_18
    add-int/lit8 v0, v0, -0x1

    return v0

    :cond_1b
    const/4 p1, -0x1

    return p1
.end method

.method public findLastIndexNonInterned(Ljava/lang/String;)I
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    :cond_2
    add-int/lit8 v0, v0, -0x2

    if-ltz v0, :cond_15

    iget-object v1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v1, v1, v0

    if-eq v1, p1, :cond_14

    if-eqz v1, :cond_2

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_14
    return v0

    :cond_15
    const/4 p1, -0x1

    return p1
.end method

.method public findLastNonInterned(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    :goto_2
    add-int/lit8 v1, v0, -0x2

    if-ltz v1, :cond_1e

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v2, v2, v1

    if-eq v2, p1, :cond_17

    if-eqz v2, :cond_15

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_17

    :cond_15
    move v0, v1

    goto :goto_2

    :cond_17
    :goto_17
    iget-object p1, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    add-int/lit8 v0, v0, -0x1

    aget-object p1, p1, v0

    return-object p1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public getInternalArray()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    return-object v0
.end method

.method public getLastString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_b

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    sub-int/2addr v0, v1

    aget-object v0, v2, v0

    return-object v0

    :cond_b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "getLastString() called on empty StringVector."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getString(I)Ljava/lang/String;
    .registers 5

    if-ltz p1, :cond_b

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Index "

    const-string v2, " out of valid range; current size: "

    invoke-static {p1, v1, v2}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    const-string v2, "."

    invoke-static {p1, v1, v2}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isEmpty()Z
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public removeLast()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    aget-object v2, v0, v1

    const/4 v3, 0x0

    aput-object v3, v0, v1

    return-object v2
.end method

.method public removeLast(I)V
    .registers 5

    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_10

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    const/4 v2, 0x0

    aput-object v2, v0, v1

    goto :goto_0

    :cond_10
    return-void
.end method

.method public setString(ILjava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aput-object p2, v0, p1

    return-void
.end method

.method public size()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    mul-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "[(size = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ) "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_19
    iget v2, p0, Lcom/ctc/wstx/util/StringVector;->mSize:I

    if-ge v1, v2, :cond_47

    if-lez v1, :cond_24

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_24
    const/16 v2, 0x22

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\" == "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ctc/wstx/util/StringVector;->mStrings:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_47
    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

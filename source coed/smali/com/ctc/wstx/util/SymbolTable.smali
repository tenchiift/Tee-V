###### Class com.ctc.wstx.util.SymbolTable (com.ctc.wstx.util.SymbolTable)
.class public Lcom/ctc/wstx/util/SymbolTable;
.super Ljava/lang/Object;


# static fields
.field protected static final DEFAULT_FILL_FACTOR:F = 0.75f

.field protected static final DEFAULT_TABLE_SIZE:I = 0x80

.field protected static final EMPTY_STRING:Ljava/lang/String; = ""


# instance fields
.field protected mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

.field protected mDirty:Z

.field protected mIndexMask:I

.field protected mInternStrings:Z

.field protected mSize:I

.field protected mSizeThreshold:I

.field protected mSymbols:[Ljava/lang/String;

.field protected mThisVersion:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/SymbolTable;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    const/16 v0, 0x80

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/util/SymbolTable;-><init>(ZI)V

    return-void
.end method

.method public constructor <init>(ZI)V
    .registers 4

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-direct {p0, p1, p2, v0}, Lcom/ctc/wstx/util/SymbolTable;-><init>(ZIF)V

    return-void
.end method

.method public constructor <init>(ZIF)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    const/4 p1, 0x1

    iput p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    iput-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    if-lt p2, p1, :cond_4a

    const/4 p1, 0x4

    :goto_d
    if-ge p1, p2, :cond_11

    add-int/2addr p1, p1

    goto :goto_d

    :cond_11
    new-array p2, p1, [Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    shr-int/lit8 p2, p1, 0x1

    new-array p2, p2, [Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iput-object p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    add-int/lit8 p2, p1, -0x1

    iput p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    const p2, 0x3c23d70a    # 0.01f

    cmpg-float p2, p3, p2

    if-ltz p2, :cond_42

    const/high16 p2, 0x41200000    # 10.0f

    cmpl-float p2, p3, p2

    if-gtz p2, :cond_3a

    int-to-float p1, p1

    mul-float p1, p1, p3

    float-to-double p1, p1

    const-wide/high16 v0, 0x3fe0000000000000L    # 0.5

    add-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    return-void

    :cond_3a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Fill factor can not be higher than 10.0."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_42
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Fill factor can not be lower than 0.01."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p3, "Can not use negative/zero initial size: "

    invoke-static {p2, p3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Z[Ljava/lang/String;[Lcom/ctc/wstx/util/SymbolTable$Bucket;IIII)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    iput-object p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iput p4, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iput p5, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    iput p6, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    iput p7, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    return-void
.end method

.method public static calcHash(Ljava/lang/String;)I
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    :goto_a
    if-ge v2, v1, :cond_16

    mul-int/lit8 v0, v0, 0x1f

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_16
    return v0
.end method

.method public static calcHash([CII)I
    .registers 6

    aget-char v0, p0, p1

    const/4 v1, 0x1

    :goto_3
    if-ge v1, p2, :cond_f

    mul-int/lit8 v0, v0, 0x1f

    add-int v2, p1, v1

    aget-char v2, p0, v2

    add-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_f
    return v0
.end method

.method private copyArrays()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    array-length v1, v0

    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    array-length v1, v0

    new-array v2, v1, [Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iput-object v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private rehash()V
    .registers 12

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    array-length v1, v0

    add-int v2, v1, v1

    iget-object v3, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    new-array v4, v2, [Ljava/lang/String;

    iput-object v4, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    shr-int/lit8 v4, v2, 0x1

    new-array v4, v4, [Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iput-object v4, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    iget v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    add-int/2addr v2, v2

    iput v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1d
    if-ge v4, v1, :cond_45

    aget-object v6, v0, v4

    if-eqz v6, :cond_42

    add-int/lit8 v5, v5, 0x1

    invoke-static {v6}, Lcom/ctc/wstx/util/SymbolTable;->calcHash(Ljava/lang/String;)I

    move-result v7

    iget v8, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr v7, v8

    iget-object v8, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v9, v8, v7

    if-nez v9, :cond_35

    aput-object v6, v8, v7

    goto :goto_42

    :cond_35
    shr-int/lit8 v7, v7, 0x1

    iget-object v8, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    new-instance v9, Lcom/ctc/wstx/util/SymbolTable$Bucket;

    aget-object v10, v8, v7

    invoke-direct {v9, v6, v10}, Lcom/ctc/wstx/util/SymbolTable$Bucket;-><init>(Ljava/lang/String;Lcom/ctc/wstx/util/SymbolTable$Bucket;)V

    aput-object v9, v8, v7

    :cond_42
    :goto_42
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    :cond_45
    shr-int/lit8 v0, v1, 0x1

    :goto_47
    if-ge v2, v0, :cond_74

    aget-object v1, v3, v2

    :goto_4b
    if-eqz v1, :cond_71

    add-int/lit8 v5, v5, 0x1

    iget-object v4, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    invoke-static {v4}, Lcom/ctc/wstx/util/SymbolTable;->calcHash(Ljava/lang/String;)I

    move-result v6

    iget v7, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr v6, v7

    iget-object v7, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v8, v7, v6

    if-nez v8, :cond_61

    aput-object v4, v7, v6

    goto :goto_6e

    :cond_61
    shr-int/lit8 v6, v6, 0x1

    iget-object v7, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    new-instance v8, Lcom/ctc/wstx/util/SymbolTable$Bucket;

    aget-object v9, v7, v6

    invoke-direct {v8, v4, v9}, Lcom/ctc/wstx/util/SymbolTable$Bucket;-><init>(Ljava/lang/String;Lcom/ctc/wstx/util/SymbolTable$Bucket;)V

    aput-object v8, v7, v6

    :goto_6e
    iget-object v1, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    goto :goto_4b

    :cond_71
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    :cond_74
    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    if-ne v5, v0, :cond_79

    return-void

    :cond_79
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Internal error on SymbolTable.rehash(): had "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " entries; now have "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public calcAvgSeek()D
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v2, v0, :cond_13

    iget-object v4, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v4, v4, v2

    if-eqz v4, :cond_10

    add-int/lit8 v3, v3, 0x1

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_13
    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    array-length v0, v0

    :goto_16
    if-ge v1, v0, :cond_28

    iget-object v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    aget-object v2, v2, v1

    const/4 v4, 0x2

    :goto_1d
    if-eqz v2, :cond_25

    add-int/2addr v3, v4

    add-int/lit8 v4, v4, 0x1

    iget-object v2, v2, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    goto :goto_1d

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_28
    int-to-double v0, v3

    iget v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public findSymbol(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    const-string p1, ""

    return-object p1

    :cond_a
    invoke-static {p1}, Lcom/ctc/wstx/util/SymbolTable;->calcHash(Ljava/lang/String;)I

    move-result v2

    iget v3, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr v2, v3

    iget-object v3, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-eqz v3, :cond_40

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v0, :cond_31

    const/4 v4, 0x0

    :goto_1e
    if-ge v4, v0, :cond_2e

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-eq v5, v6, :cond_2b

    goto :goto_2e

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_2e
    :goto_2e
    if-ne v4, v0, :cond_31

    return-object v3

    :cond_31
    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    shr-int/lit8 v3, v2, 0x1

    aget-object v0, v0, v3

    if-eqz v0, :cond_40

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/SymbolTable$Bucket;->find(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_40

    return-object v0

    :cond_40
    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iget v3, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    if-lt v0, v3, :cond_51

    invoke-direct {p0}, Lcom/ctc/wstx/util/SymbolTable;->rehash()V

    invoke-static {p1}, Lcom/ctc/wstx/util/SymbolTable;->calcHash(Ljava/lang/String;)I

    move-result v0

    iget v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr v2, v0

    goto :goto_5a

    :cond_51
    iget-boolean v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    if-nez v0, :cond_5a

    invoke-direct {p0}, Lcom/ctc/wstx/util/SymbolTable;->copyArrays()V

    iput-boolean v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    :cond_5a
    :goto_5a
    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iget-boolean v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    if-eqz v0, :cond_67

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    :cond_67
    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v3, v0, v2

    if-nez v3, :cond_70

    aput-object p1, v0, v2

    return-object p1

    :cond_70
    shr-int/lit8 v0, v2, 0x1

    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    new-instance v2, Lcom/ctc/wstx/util/SymbolTable$Bucket;

    aget-object v3, v1, v0

    invoke-direct {v2, p1, v3}, Lcom/ctc/wstx/util/SymbolTable$Bucket;-><init>(Ljava/lang/String;Lcom/ctc/wstx/util/SymbolTable$Bucket;)V

    aput-object v2, v1, v0

    return-object p1
.end method

.method public findSymbol([CIII)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x1

    if-ge p3, v0, :cond_6

    const-string p1, ""

    return-object p1

    :cond_6
    iget v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr p4, v1

    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v1, v1, p4

    if-eqz v1, :cond_37

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, p3, :cond_28

    const/4 v2, 0x0

    :cond_16
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int v4, p2, v2

    aget-char v4, p1, v4

    if-eq v3, v4, :cond_21

    goto :goto_25

    :cond_21
    add-int/lit8 v2, v2, 0x1

    if-lt v2, p3, :cond_16

    :goto_25
    if-ne v2, p3, :cond_28

    return-object v1

    :cond_28
    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    shr-int/lit8 v2, p4, 0x1

    aget-object v1, v1, v2

    if-eqz v1, :cond_37

    invoke-virtual {v1, p1, p2, p3}, Lcom/ctc/wstx/util/SymbolTable$Bucket;->find([CII)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_37

    return-object v1

    :cond_37
    iget v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iget v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    if-lt v1, v2, :cond_48

    invoke-direct {p0}, Lcom/ctc/wstx/util/SymbolTable;->rehash()V

    invoke-static {p1, p2, p3}, Lcom/ctc/wstx/util/SymbolTable;->calcHash([CII)I

    move-result p4

    iget v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr p4, v1

    goto :goto_51

    :cond_48
    iget-boolean v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    if-nez v1, :cond_51

    invoke-direct {p0}, Lcom/ctc/wstx/util/SymbolTable;->copyArrays()V

    iput-boolean v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    :cond_51
    :goto_51
    iget v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    iget-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    if-eqz p1, :cond_63

    invoke-virtual {v1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v1

    :cond_63
    iget-object p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object p2, p1, p4

    if-nez p2, :cond_6c

    aput-object v1, p1, p4

    return-object v1

    :cond_6c
    shr-int/lit8 p1, p4, 0x1

    iget-object p2, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    new-instance p3, Lcom/ctc/wstx/util/SymbolTable$Bucket;

    aget-object p4, p2, p1

    invoke-direct {p3, v1, p4}, Lcom/ctc/wstx/util/SymbolTable$Bucket;-><init>(Ljava/lang/String;Lcom/ctc/wstx/util/SymbolTable$Bucket;)V

    aput-object p3, p2, p1

    return-object v1
.end method

.method public findSymbolIfExists([CIII)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x1

    if-ge p3, v0, :cond_6

    const-string p1, ""

    return-object p1

    :cond_6
    iget v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    and-int/2addr p4, v1

    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    aget-object v1, v1, p4

    if-eqz v1, :cond_36

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, p3, :cond_28

    const/4 v2, 0x0

    :cond_16
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int v4, p2, v2

    aget-char v4, p1, v4

    if-eq v3, v4, :cond_21

    goto :goto_25

    :cond_21
    add-int/lit8 v2, v2, 0x1

    if-lt v2, p3, :cond_16

    :goto_25
    if-ne v2, p3, :cond_28

    return-object v1

    :cond_28
    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    shr-int/2addr p4, v0

    aget-object p4, v1, p4

    if-eqz p4, :cond_36

    invoke-virtual {p4, p1, p2, p3}, Lcom/ctc/wstx/util/SymbolTable$Bucket;->find([CII)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_36

    return-object p1

    :cond_36
    const/4 p1, 0x0

    return-object p1
.end method

.method public isDirectChildOf(Lcom/ctc/wstx/util/SymbolTable;)Z
    .registers 4

    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    iget p1, p1, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    if-ne v0, p1, :cond_9

    return v1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public isDirty()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    return v0
.end method

.method public makeChild()Lcom/ctc/wstx/util/SymbolTable;
    .registers 9

    monitor-enter p0

    :try_start_1
    iget-boolean v1, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    iget-object v2, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iget v4, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iget v5, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    iget v6, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    add-int/lit8 v7, v0, 0x1

    monitor-exit p0
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_18

    new-instance v0, Lcom/ctc/wstx/util/SymbolTable;

    invoke-direct/range {v0 .. v7}, Lcom/ctc/wstx/util/SymbolTable;-><init>(Z[Ljava/lang/String;[Lcom/ctc/wstx/util/SymbolTable$Bucket;IIII)V

    return-object v0

    :catchall_18
    move-exception v0

    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method public declared-synchronized mergeChild(Lcom/ctc/wstx/util/SymbolTable;)V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-virtual {p1}, Lcom/ctc/wstx/util/SymbolTable;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/ctc/wstx/util/SymbolTable;->size()I

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_2e

    if-gt v0, v1, :cond_d

    monitor-exit p0

    return-void

    :cond_d
    :try_start_d
    iget-object v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSymbols:[Ljava/lang/String;

    iget-object v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iput-object v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mBuckets:[Lcom/ctc/wstx/util/SymbolTable$Bucket;

    iget v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iput v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    iget v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    iput v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSizeThreshold:I

    iget v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    iput v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mIndexMask:I

    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z

    iput-boolean v0, p1, Lcom/ctc/wstx/util/SymbolTable;->mDirty:Z
    :try_end_2c
    .catchall {:try_start_d .. :try_end_2c} :catchall_2e

    monitor-exit p0

    return-void

    :catchall_2e
    move-exception p1

    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    throw p1
.end method

.method public setInternStrings(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/util/SymbolTable;->mInternStrings:Z

    return-void
.end method

.method public size()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mSize:I

    return v0
.end method

.method public version()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/SymbolTable;->mThisVersion:I

    return v0
.end method

###### Class com.ctc.wstx.util.SymbolTable.Bucket (com.ctc.wstx.util.SymbolTable$Bucket)
.class final Lcom/ctc/wstx/util/SymbolTable$Bucket;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Bucket"
.end annotation


# instance fields
.field public final next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

.field public final symbol:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/util/SymbolTable$Bucket;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    return-void
.end method


# virtual methods
.method public find(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    :goto_4
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    return-object v0

    :cond_b
    if-nez v1, :cond_f

    const/4 p1, 0x0

    return-object p1

    :cond_f
    iget-object v0, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    iget-object v1, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    goto :goto_4
.end method

.method public find([CII)Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    :goto_4
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, p3, :cond_1d

    const/4 v2, 0x0

    :cond_b
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int v4, p2, v2

    aget-char v4, p1, v4

    if-eq v3, v4, :cond_16

    goto :goto_1a

    :cond_16
    add-int/lit8 v2, v2, 0x1

    if-lt v2, p3, :cond_b

    :goto_1a
    if-ne v2, p3, :cond_1d

    return-object v0

    :cond_1d
    if-nez v1, :cond_21

    const/4 p1, 0x0

    return-object p1

    :cond_21
    iget-object v0, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->symbol:Ljava/lang/String;

    iget-object v1, v1, Lcom/ctc/wstx/util/SymbolTable$Bucket;->next:Lcom/ctc/wstx/util/SymbolTable$Bucket;

    goto :goto_4
.end method

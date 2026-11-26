###### Class com.ctc.wstx.util.WordSet (com.ctc.wstx.util.WordSet)
.class public final Lcom/ctc/wstx/util/WordSet;
.super Ljava/lang/Object;


# static fields
.field static final CHAR_NULL:C = '\u0000'

.field static final MIN_BINARY_SEARCH:I = 0x7

.field static final NEGATIVE_OFFSET:I = 0xc000


# instance fields
.field final mData:[C


# direct methods
.method private constructor <init>([C)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/util/WordSet;->mData:[C

    return-void
.end method

.method public static constructRaw(Ljava/util/TreeSet;)[C
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;)[C"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/util/WordSet$Builder;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/util/WordSet$Builder;-><init>(Ljava/util/TreeSet;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/util/WordSet$Builder;->construct()[C

    move-result-object p0

    return-object p0
.end method

.method public static constructSet(Ljava/util/TreeSet;)Lcom/ctc/wstx/util/WordSet;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ctc/wstx/util/WordSet;"
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/util/WordSet;

    new-instance v1, Lcom/ctc/wstx/util/WordSet$Builder;

    invoke-direct {v1, p0}, Lcom/ctc/wstx/util/WordSet$Builder;-><init>(Ljava/util/TreeSet;)V

    invoke-virtual {v1}, Lcom/ctc/wstx/util/WordSet$Builder;->construct()[C

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/ctc/wstx/util/WordSet;-><init>([C)V

    return-object v0
.end method

.method public static contains([CLjava/lang/String;)Z
    .registers 13

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    sub-int v4, v0, v2

    const/4 v5, 0x1

    if-nez v4, :cond_13

    add-int/2addr v3, v5

    aget-char p0, p0, v3

    if-nez p0, :cond_12

    return v5

    :cond_12
    return v1

    :cond_13
    add-int/lit8 v6, v3, 0x1

    aget-char v7, p0, v3

    const v8, 0xc000

    if-lt v7, v8, :cond_31

    sub-int/2addr v7, v8

    if-eq v4, v7, :cond_20

    return v1

    :cond_20
    :goto_20
    if-ge v2, v0, :cond_30

    aget-char v3, p0, v6

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_2b

    return v1

    :cond_2b
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_30
    return v5

    :cond_31
    add-int/lit8 v4, v2, 0x1

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v8, 0x7

    if-ge v7, v8, :cond_63

    aget-char v8, p0, v6

    if-ne v8, v2, :cond_44

    add-int/lit8 v3, v3, 0x2

    aget-char v2, p0, v3

    :goto_42
    move v3, v2

    goto :goto_81

    :cond_44
    add-int/lit8 v8, v3, 0x3

    aget-char v8, p0, v8

    if-ne v8, v2, :cond_4f

    add-int/lit8 v3, v3, 0x4

    aget-char v2, p0, v3

    goto :goto_42

    :cond_4f
    shl-int/lit8 v7, v7, 0x1

    add-int/2addr v6, v7

    add-int/lit8 v3, v3, 0x5

    :goto_54
    if-ge v3, v6, :cond_62

    aget-char v7, p0, v3

    if-ne v7, v2, :cond_5f

    add-int/lit8 v3, v3, 0x1

    aget-char v2, p0, v3

    goto :goto_42

    :cond_5f
    add-int/lit8 v3, v3, 0x2

    goto :goto_54

    :cond_62
    return v1

    :cond_63
    add-int/lit8 v7, v7, -0x1

    const/4 v3, 0x0

    :goto_66
    if-gt v3, v7, :cond_8a

    add-int v8, v3, v7

    shr-int/2addr v8, v5

    shl-int/lit8 v9, v8, 0x1

    add-int/2addr v9, v6

    aget-char v10, p0, v9

    sub-int/2addr v10, v2

    if-lez v10, :cond_77

    add-int/lit8 v8, v8, -0x1

    move v7, v8

    goto :goto_66

    :cond_77
    if-gez v10, :cond_7c

    add-int/lit8 v3, v8, 0x1

    goto :goto_66

    :cond_7c
    add-int/lit8 v9, v9, 0x1

    aget-char v2, p0, v9

    goto :goto_42

    :goto_81
    if-nez v3, :cond_87

    if-ne v4, v0, :cond_86

    return v5

    :cond_86
    return v1

    :cond_87
    move v2, v4

    goto/16 :goto_7

    :cond_8a
    return v1
.end method

.method public static contains([C[CII)Z
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    sub-int v2, p3, p2

    const/4 v3, 0x1

    if-nez v2, :cond_e

    add-int/2addr v1, v3

    aget-char p0, p0, v1

    if-nez p0, :cond_d

    return v3

    :cond_d
    return v0

    :cond_e
    add-int/lit8 v4, v1, 0x1

    aget-char v5, p0, v1

    const v6, 0xc000

    if-lt v5, v6, :cond_2a

    sub-int/2addr v5, v6

    if-eq v2, v5, :cond_1b

    return v0

    :cond_1b
    :goto_1b
    if-ge p2, p3, :cond_29

    aget-char v1, p0, v4

    aget-char v2, p1, p2

    if-eq v1, v2, :cond_24

    return v0

    :cond_24
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    :cond_29
    return v3

    :cond_2a
    add-int/lit8 v2, p2, 0x1

    aget-char p2, p1, p2

    const/4 v6, 0x7

    if-ge v5, v6, :cond_5a

    aget-char v6, p0, v4

    if-ne v6, p2, :cond_3b

    add-int/lit8 v1, v1, 0x2

    aget-char p2, p0, v1

    :goto_39
    move v1, p2

    goto :goto_78

    :cond_3b
    add-int/lit8 v6, v1, 0x3

    aget-char v6, p0, v6

    if-ne v6, p2, :cond_46

    add-int/lit8 v1, v1, 0x4

    aget-char p2, p0, v1

    goto :goto_39

    :cond_46
    shl-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    add-int/lit8 v1, v1, 0x5

    :goto_4b
    if-ge v1, v4, :cond_59

    aget-char v5, p0, v1

    if-ne v5, p2, :cond_56

    add-int/lit8 v1, v1, 0x1

    aget-char p2, p0, v1

    goto :goto_39

    :cond_56
    add-int/lit8 v1, v1, 0x2

    goto :goto_4b

    :cond_59
    return v0

    :cond_5a
    add-int/lit8 v5, v5, -0x1

    const/4 v1, 0x0

    :goto_5d
    if-gt v1, v5, :cond_80

    add-int v6, v1, v5

    shr-int/2addr v6, v3

    shl-int/lit8 v7, v6, 0x1

    add-int/2addr v7, v4

    aget-char v8, p0, v7

    sub-int/2addr v8, p2

    if-lez v8, :cond_6e

    add-int/lit8 v6, v6, -0x1

    move v5, v6

    goto :goto_5d

    :cond_6e
    if-gez v8, :cond_73

    add-int/lit8 v1, v6, 0x1

    goto :goto_5d

    :cond_73
    add-int/lit8 v7, v7, 0x1

    aget-char p2, p0, v7

    goto :goto_39

    :goto_78
    if-nez v1, :cond_7e

    if-ne v2, p3, :cond_7d

    return v3

    :cond_7d
    return v0

    :cond_7e
    move p2, v2

    goto :goto_2

    :cond_80
    return v0
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/util/WordSet;->mData:[C

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/WordSet;->contains([CLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public contains([CII)Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/WordSet;->mData:[C

    invoke-static {v0, p1, p2, p3}, Lcom/ctc/wstx/util/WordSet;->contains([C[CII)Z

    move-result p1

    return p1
.end method

###### Class com.ctc.wstx.util.WordSet.Builder (com.ctc.wstx.util.WordSet$Builder)
.class final Lcom/ctc/wstx/util/WordSet$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field mData:[C

.field mSize:I

.field final mWords:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/TreeSet;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Ljava/util/TreeSet;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mWords:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/AbstractCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    mul-int/lit8 v0, v0, 0xc

    const/16 p1, 0x100

    if-ge v0, p1, :cond_16

    const/16 v0, 0x100

    :cond_16
    new-array p1, v0, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    return-void
.end method

.method private constructBranch(III)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    iget v3, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    iget-object v4, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    array-length v4, v4

    const/4 v5, 0x1

    if-lt v3, v4, :cond_11

    invoke-direct {v0, v5}, Lcom/ctc/wstx/util/WordSet$Builder;->expand(I)[C

    :cond_11
    iget-object v3, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    iget v4, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/lit8 v6, v4, 0x1

    iput v6, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    const/4 v6, 0x0

    aput-char v6, v3, v4

    add-int/lit8 v3, v4, 0x2

    iget-object v7, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mWords:[Ljava/lang/String;

    aget-object v8, v7, p2

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v1, :cond_47

    iget v8, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/2addr v8, v9

    iget-object v10, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    array-length v10, v10

    if-le v8, v10, :cond_34

    invoke-direct {v0, v9}, Lcom/ctc/wstx/util/WordSet$Builder;->expand(I)[C

    :cond_34
    iget-object v8, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    iget v10, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/lit8 v11, v10, 0x1

    iput v11, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    aput-char v6, v8, v10

    add-int/2addr v10, v9

    iput v10, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    aput-char v6, v8, v11

    add-int/lit8 v8, p2, 0x1

    const/4 v10, 0x1

    goto :goto_4a

    :cond_47
    move/from16 v8, p2

    const/4 v10, 0x0

    :goto_4a
    if-ge v8, v2, :cond_82

    aget-object v11, v7, v8

    invoke-virtual {v11, v1}, Ljava/lang/String;->charAt(I)C

    move-result v11

    add-int/lit8 v12, v8, 0x1

    :goto_54
    if-ge v12, v2, :cond_61

    aget-object v13, v7, v12

    invoke-virtual {v13, v1}, Ljava/lang/String;->charAt(I)C

    move-result v13

    if-ne v13, v11, :cond_61

    add-int/lit8 v12, v12, 0x1

    goto :goto_54

    :cond_61
    iget v13, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/2addr v13, v9

    iget-object v14, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    array-length v14, v14

    if-le v13, v14, :cond_6c

    invoke-direct {v0, v9}, Lcom/ctc/wstx/util/WordSet$Builder;->expand(I)[C

    :cond_6c
    iget-object v13, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    iget v14, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/lit8 v15, v14, 0x1

    iput v15, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    aput-char v11, v13, v14

    add-int/2addr v14, v9

    iput v14, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    sub-int v8, v12, v8

    int-to-char v8, v8

    aput-char v8, v13, v15

    add-int/lit8 v10, v10, 0x1

    move v8, v12

    goto :goto_4a

    :cond_82
    iget-object v2, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    int-to-char v8, v10

    aput-char v8, v2, v4

    aget-char v2, v2, v3

    if-nez v2, :cond_90

    add-int/lit8 v3, v4, 0x4

    add-int/lit8 v2, p2, 0x1

    goto :goto_92

    :cond_90
    move/from16 v2, p2

    :goto_92
    iget v4, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/2addr v1, v5

    :goto_95
    if-ge v3, v4, :cond_bc

    iget-object v8, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    aget-char v9, v8, v3

    iget v10, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    int-to-char v10, v10

    aput-char v10, v8, v3

    if-ne v9, v5, :cond_b3

    aget-object v8, v7, v2

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-ne v8, v1, :cond_af

    iget-object v8, v0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    aput-char v6, v8, v3

    goto :goto_b8

    :cond_af
    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/util/WordSet$Builder;->constructLeaf(II)V

    goto :goto_b8

    :cond_b3
    add-int v8, v2, v9

    invoke-direct {v0, v1, v2, v8}, Lcom/ctc/wstx/util/WordSet$Builder;->constructBranch(III)V

    :goto_b8
    add-int/2addr v2, v9

    add-int/lit8 v3, v3, 0x2

    goto :goto_95

    :cond_bc
    return-void
.end method

.method private constructLeaf(II)V
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mWords:[Ljava/lang/String;

    aget-object p2, v0, p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    iget v2, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/2addr v2, v0

    add-int/lit8 v2, v2, 0x1

    array-length v3, v1

    if-lt v2, v3, :cond_18

    add-int/lit8 v1, v0, 0x1

    invoke-direct {p0, v1}, Lcom/ctc/wstx/util/WordSet$Builder;->expand(I)[C

    move-result-object v1

    :cond_18
    iget v2, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    const v3, 0xc000

    sub-int v4, v0, p1

    add-int/2addr v4, v3

    int-to-char v3, v4

    aput-char v3, v1, v2

    :goto_27
    if-ge p1, v0, :cond_38

    iget v2, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    aput-char v3, v1, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    :cond_38
    return-void
.end method

.method private expand(I)[C
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    array-length v1, v0

    const/16 v2, 0x1000

    if-ge v1, v2, :cond_9

    move v2, v1

    goto :goto_b

    :cond_9
    shr-int/lit8 v2, v1, 0x1

    :goto_b
    add-int/2addr v2, v1

    iget v3, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    add-int v4, v3, p1

    if-ge v2, v4, :cond_15

    add-int/2addr v3, p1

    add-int/lit8 v2, v3, 0x40

    :cond_15
    new-array p1, v2, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    return-object p1
.end method


# virtual methods
.method public construct()[C
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mWords:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_b

    invoke-direct {p0, v3, v3}, Lcom/ctc/wstx/util/WordSet$Builder;->constructLeaf(II)V

    goto :goto_f

    :cond_b
    array-length v0, v0

    invoke-direct {p0, v3, v3, v0}, Lcom/ctc/wstx/util/WordSet$Builder;->constructBranch(III)V

    :goto_f
    iget v0, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mSize:I

    new-array v1, v0, [C

    iget-object v2, p0, Lcom/ctc/wstx/util/WordSet$Builder;->mData:[C

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1
.end method

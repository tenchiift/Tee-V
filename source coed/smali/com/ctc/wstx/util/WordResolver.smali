###### Class com.ctc.wstx.util.WordResolver (com.ctc.wstx.util.WordResolver)
.class public final Lcom/ctc/wstx/util/WordResolver;
.super Ljava/lang/Object;


# static fields
.field static final CHAR_NULL:C = '\u0000'

.field public static final MAX_WORDS:I = 0x2000

.field static final MIN_BINARY_SEARCH:I = 0x7

.field static final NEGATIVE_OFFSET:I = 0xe000


# instance fields
.field final mData:[C

.field final mWords:[Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;[C)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/util/WordResolver;->mData:[C

    return-void
.end method

.method public static constructInstance(Ljava/util/TreeSet;)Lcom/ctc/wstx/util/WordResolver;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/TreeSet<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/ctc/wstx/util/WordResolver;"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/TreeSet;->size()I

    move-result v0

    const/16 v1, 0x2000

    if-le v0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    :cond_a
    new-instance v0, Lcom/ctc/wstx/util/WordResolver$Builder;

    invoke-direct {v0, p0}, Lcom/ctc/wstx/util/WordResolver$Builder;-><init>(Ljava/util/TreeSet;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/util/WordResolver$Builder;->construct()Lcom/ctc/wstx/util/WordResolver;

    move-result-object p0

    return-object p0
.end method

.method private findFromOne([CII)Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    sub-int/2addr p3, p2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    if-eq v2, p3, :cond_e

    return-object v3

    :cond_e
    :goto_e
    if-ge v1, p3, :cond_1e

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int v4, p2, v1

    aget-char v4, p1, v4

    if-eq v2, v4, :cond_1b

    return-object v3

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_1e
    return-object v0
.end method


# virtual methods
.method public find(Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mData:[C

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    return-object v0

    :cond_11
    return-object v2

    :cond_12
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_18
    const v6, 0xe000

    if-ne v4, v3, :cond_2e

    add-int/lit8 p1, v5, 0x1

    aget-char p1, v0, p1

    if-nez p1, :cond_2d

    iget-object p1, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    add-int/lit8 v5, v5, 0x2

    aget-char v0, v0, v5

    sub-int/2addr v0, v6

    aget-object p1, p1, v0

    return-object p1

    :cond_2d
    return-object v2

    :cond_2e
    add-int/lit8 v7, v5, 0x1

    aget-char v8, v0, v5

    add-int/lit8 v9, v4, 0x1

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/4 v10, 0x7

    if-ge v8, v10, :cond_64

    aget-char v10, v0, v7

    if-ne v10, v4, :cond_45

    add-int/lit8 v5, v5, 0x2

    aget-char v4, v0, v5

    :goto_43
    move v5, v4

    goto :goto_83

    :cond_45
    add-int/lit8 v10, v5, 0x3

    aget-char v10, v0, v10

    if-ne v10, v4, :cond_50

    add-int/lit8 v5, v5, 0x4

    aget-char v4, v0, v5

    goto :goto_43

    :cond_50
    shl-int/lit8 v8, v8, 0x1

    add-int/2addr v7, v8

    add-int/lit8 v5, v5, 0x5

    :goto_55
    if-ge v5, v7, :cond_63

    aget-char v8, v0, v5

    if-ne v8, v4, :cond_60

    add-int/lit8 v5, v5, 0x1

    aget-char v4, v0, v5

    goto :goto_43

    :cond_60
    add-int/lit8 v5, v5, 0x2

    goto :goto_55

    :cond_63
    return-object v2

    :cond_64
    add-int/lit8 v8, v8, -0x1

    const/4 v5, 0x0

    :goto_67
    if-gt v5, v8, :cond_a9

    add-int v10, v5, v8

    shr-int/lit8 v10, v10, 0x1

    shl-int/lit8 v11, v10, 0x1

    add-int/2addr v11, v7

    aget-char v12, v0, v11

    sub-int/2addr v12, v4

    if-lez v12, :cond_79

    add-int/lit8 v10, v10, -0x1

    move v8, v10

    goto :goto_67

    :cond_79
    if-gez v12, :cond_7e

    add-int/lit8 v5, v10, 0x1

    goto :goto_67

    :cond_7e
    add-int/lit8 v11, v11, 0x1

    aget-char v4, v0, v11

    goto :goto_43

    :goto_83
    if-lt v5, v6, :cond_a6

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    sub-int/2addr v5, v6

    aget-object v0, v0, v5

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-eq v1, v4, :cond_95

    return-object v2

    :cond_95
    :goto_95
    if-ge v9, v3, :cond_a5

    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v1, v4, :cond_a2

    return-object v2

    :cond_a2
    add-int/lit8 v9, v9, 0x1

    goto :goto_95

    :cond_a5
    return-object v0

    :cond_a6
    move v4, v9

    goto/16 :goto_18

    :cond_a9
    return-object v2
.end method

.method public find([CII)Ljava/lang/String;
    .registers 16

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mData:[C

    if-nez v0, :cond_9

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/util/WordResolver;->findFromOne([CII)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const/4 v1, 0x0

    move v2, p2

    const/4 v3, 0x0

    :goto_c
    const v4, 0xe000

    const/4 v5, 0x0

    if-ne v2, p3, :cond_23

    add-int/lit8 p1, v3, 0x1

    aget-char p1, v0, p1

    if-nez p1, :cond_22

    iget-object p1, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    add-int/lit8 v3, v3, 0x2

    aget-char p2, v0, v3

    sub-int/2addr p2, v4

    aget-object p1, p1, p2

    return-object p1

    :cond_22
    return-object v5

    :cond_23
    add-int/lit8 v6, v3, 0x1

    aget-char v7, v0, v3

    add-int/lit8 v8, v2, 0x1

    aget-char v2, p1, v2

    const/4 v9, 0x7

    if-ge v7, v9, :cond_57

    aget-char v9, v0, v6

    if-ne v9, v2, :cond_38

    add-int/lit8 v3, v3, 0x2

    aget-char v2, v0, v3

    :goto_36
    move v3, v2

    goto :goto_76

    :cond_38
    add-int/lit8 v9, v3, 0x3

    aget-char v9, v0, v9

    if-ne v9, v2, :cond_43

    add-int/lit8 v3, v3, 0x4

    aget-char v2, v0, v3

    goto :goto_36

    :cond_43
    shl-int/lit8 v7, v7, 0x1

    add-int/2addr v6, v7

    add-int/lit8 v3, v3, 0x5

    :goto_48
    if-ge v3, v6, :cond_56

    aget-char v7, v0, v3

    if-ne v7, v2, :cond_53

    add-int/lit8 v3, v3, 0x1

    aget-char v2, v0, v3

    goto :goto_36

    :cond_53
    add-int/lit8 v3, v3, 0x2

    goto :goto_48

    :cond_56
    return-object v5

    :cond_57
    add-int/lit8 v7, v7, -0x1

    const/4 v3, 0x0

    :goto_5a
    if-gt v3, v7, :cond_9c

    add-int v9, v3, v7

    shr-int/lit8 v9, v9, 0x1

    shl-int/lit8 v10, v9, 0x1

    add-int/2addr v10, v6

    aget-char v11, v0, v10

    sub-int/2addr v11, v2

    if-lez v11, :cond_6c

    add-int/lit8 v9, v9, -0x1

    move v7, v9

    goto :goto_5a

    :cond_6c
    if-gez v11, :cond_71

    add-int/lit8 v3, v9, 0x1

    goto :goto_5a

    :cond_71
    add-int/lit8 v10, v10, 0x1

    aget-char v2, v0, v10

    goto :goto_36

    :goto_76
    if-lt v3, v4, :cond_99

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    sub-int/2addr v3, v4

    aget-object v0, v0, v3

    sub-int v1, p3, p2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eq v2, v1, :cond_86

    return-object v5

    :cond_86
    sub-int p2, v8, p2

    :goto_88
    if-ge v8, p3, :cond_98

    invoke-virtual {v0, p2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    aget-char v2, p1, v8

    if-eq v1, v2, :cond_93

    return-object v5

    :cond_93
    add-int/lit8 p2, p2, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_88

    :cond_98
    return-object v0

    :cond_99
    move v2, v8

    goto/16 :goto_c

    :cond_9c
    return-object v5
.end method

.method public size()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    array-length v1, v1

    shl-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0x10

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    array-length v1, v1

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_23

    if-lez v2, :cond_19

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_19
    iget-object v3, p0, Lcom/ctc/wstx/util/WordResolver;->mWords:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.ctc.wstx.util.WordResolver.Builder (com.ctc.wstx.util.WordResolver$Builder)
.class final Lcom/ctc/wstx/util/WordResolver$Builder;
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

    iput-object v1, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mWords:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/AbstractCollection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    const/4 p1, 0x2

    if-ge v0, p1, :cond_1d

    if-eqz v0, :cond_17

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    return-void

    :cond_17
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_1d
    mul-int/lit8 v0, v0, 0x6

    const/16 p1, 0x100

    if-ge v0, p1, :cond_25

    const/16 v0, 0x100

    :cond_25
    new-array p1, v0, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    return-void
.end method

.method private constructBranch(III)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    iget v3, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    iget-object v4, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    array-length v4, v4

    const/4 v5, 0x1

    if-lt v3, v4, :cond_11

    invoke-direct {v0, v5}, Lcom/ctc/wstx/util/WordResolver$Builder;->expand(I)[C

    :cond_11
    iget-object v3, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    iget v4, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int/lit8 v6, v4, 0x1

    iput v6, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    const/4 v6, 0x0

    aput-char v6, v3, v4

    add-int/lit8 v3, v4, 0x2

    iget-object v7, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mWords:[Ljava/lang/String;

    aget-object v8, v7, p2

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const v9, 0xe000

    const/4 v10, 0x2

    if-ne v8, v1, :cond_4e

    iget v8, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int/2addr v8, v10

    iget-object v11, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    array-length v11, v11

    if-le v8, v11, :cond_37

    invoke-direct {v0, v10}, Lcom/ctc/wstx/util/WordResolver$Builder;->expand(I)[C

    :cond_37
    iget-object v8, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    iget v11, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int/lit8 v12, v11, 0x1

    iput v12, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    aput-char v6, v8, v11

    add-int/2addr v11, v10

    iput v11, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int v6, p2, v9

    int-to-char v6, v6

    aput-char v6, v8, v12

    add-int/lit8 v6, p2, 0x1

    const/4 v8, 0x1

    const/4 v11, 0x1

    goto :goto_52

    :cond_4e
    move/from16 v6, p2

    const/4 v8, 0x0

    const/4 v11, 0x0

    :goto_52
    if-ge v6, v2, :cond_90

    aget-object v12, v7, v6

    invoke-virtual {v12, v1}, Ljava/lang/String;->charAt(I)C

    move-result v12

    add-int/lit8 v13, v6, 0x1

    :goto_5c
    if-ge v13, v2, :cond_69

    aget-object v14, v7, v13

    invoke-virtual {v14, v1}, Ljava/lang/String;->charAt(I)C

    move-result v14

    if-ne v14, v12, :cond_69

    add-int/lit8 v13, v13, 0x1

    goto :goto_5c

    :cond_69
    iget v14, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int/2addr v14, v10

    iget-object v15, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    array-length v15, v15

    if-le v14, v15, :cond_74

    invoke-direct {v0, v10}, Lcom/ctc/wstx/util/WordResolver$Builder;->expand(I)[C

    :cond_74
    iget-object v14, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    iget v15, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    const v16, 0xe000

    add-int/lit8 v9, v15, 0x1

    iput v9, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    aput-char v12, v14, v15

    add-int/2addr v15, v10

    iput v15, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    sub-int v6, v13, v6

    int-to-char v6, v6

    aput-char v6, v14, v9

    add-int/lit8 v8, v8, 0x1

    move v6, v13

    const v9, 0xe000

    goto :goto_52

    :cond_90
    const v16, 0xe000

    iget-object v2, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    int-to-char v6, v8

    aput-char v6, v2, v4

    if-eqz v11, :cond_9f

    add-int/lit8 v3, v4, 0x4

    add-int/lit8 v2, p2, 0x1

    goto :goto_a1

    :cond_9f
    move/from16 v2, p2

    :goto_a1
    iget v4, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int/2addr v1, v5

    :goto_a4
    if-ge v3, v4, :cond_c0

    iget-object v6, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    aget-char v7, v6, v3

    if-ne v7, v5, :cond_b2

    add-int v9, v2, v16

    int-to-char v8, v9

    aput-char v8, v6, v3

    goto :goto_bc

    :cond_b2
    iget v8, v0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    int-to-char v8, v8

    aput-char v8, v6, v3

    add-int v6, v2, v7

    invoke-direct {v0, v1, v2, v6}, Lcom/ctc/wstx/util/WordResolver$Builder;->constructBranch(III)V

    :goto_bc
    add-int/2addr v2, v7

    add-int/lit8 v3, v3, 0x2

    goto :goto_a4

    :cond_c0
    return-void
.end method

.method private expand(I)[C
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    array-length v1, v0

    const/16 v2, 0x1000

    if-ge v1, v2, :cond_9

    move v2, v1

    goto :goto_b

    :cond_9
    shr-int/lit8 v2, v1, 0x1

    :goto_b
    add-int/2addr v2, v1

    iget v3, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    add-int v4, v3, p1

    if-ge v2, v4, :cond_15

    add-int/2addr v3, p1

    add-int/lit8 v2, v3, 0x40

    :cond_15
    new-array p1, v2, [C

    iput-object p1, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    return-object p1
.end method


# virtual methods
.method public construct()Lcom/ctc/wstx/util/WordResolver;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_1c

    :cond_6
    iget-object v0, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mWords:[Ljava/lang/String;

    array-length v0, v0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v0}, Lcom/ctc/wstx/util/WordResolver$Builder;->constructBranch(III)V

    iget v0, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mSize:I

    const v3, 0xe000

    if-le v0, v3, :cond_15

    return-object v1

    :cond_15
    new-array v1, v0, [C

    iget-object v3, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mData:[C

    invoke-static {v3, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_1c
    new-instance v0, Lcom/ctc/wstx/util/WordResolver;

    iget-object v2, p0, Lcom/ctc/wstx/util/WordResolver$Builder;->mWords:[Ljava/lang/String;

    invoke-direct {v0, v2, v1}, Lcom/ctc/wstx/util/WordResolver;-><init>([Ljava/lang/String;[C)V

    return-object v0
.end method

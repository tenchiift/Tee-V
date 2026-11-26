###### Class com.ctc.wstx.dtd.SmallPrefixedNameSet (com.ctc.wstx.dtd.SmallPrefixedNameSet)
.class public final Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;
.super Lcom/ctc/wstx/dtd/PrefixedNameSet;


# instance fields
.field final mNsAware:Z

.field final mStrings:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Z[Lcom/ctc/wstx/util/PrefixedName;)V
    .registers 10

    invoke-direct {p0}, Lcom/ctc/wstx/dtd/PrefixedNameSet;-><init>()V

    iput-boolean p1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mNsAware:Z

    array-length v0, p2

    if-eqz v0, :cond_34

    if-eqz p1, :cond_d

    add-int v1, v0, v0

    goto :goto_e

    :cond_d
    move v1, v0

    :goto_e
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_14
    if-ge v1, v0, :cond_33

    aget-object v3, p2, v1

    if-eqz p1, :cond_25

    iget-object v4, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v3}, Lcom/ctc/wstx/util/PrefixedName;->getPrefix()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v2

    move v2, v5

    :cond_25
    iget-object v4, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v3}, Lcom/ctc/wstx/util/PrefixedName;->getLocalName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v2

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_14

    :cond_33
    return-void

    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Trying to construct empty PrefixedNameSet"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public appendNames(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_2b

    if-lez v0, :cond_b

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mNsAware:Z

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    aget-object v0, v1, v0

    if-eqz v0, :cond_1f

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1f
    move v0, v2

    :cond_20
    iget-object v1, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    add-int/lit8 v2, v0, 0x1

    aget-object v0, v1, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v2

    goto :goto_1

    :cond_2b
    return-void
.end method

.method public contains(Lcom/ctc/wstx/util/PrefixedName;)Z
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    array-length v0, v0

    invoke-virtual {p1}, Lcom/ctc/wstx/util/PrefixedName;->getLocalName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mNsAware:Z

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2d

    invoke-virtual {p1}, Lcom/ctc/wstx/util/PrefixedName;->getPrefix()Ljava/lang/String;

    move-result-object p1

    aget-object v3, v2, v5

    if-ne v3, v1, :cond_1c

    aget-object v3, v2, v4

    if-ne v3, p1, :cond_1c

    return v5

    :cond_1c
    const/4 v3, 0x2

    :goto_1d
    if-ge v3, v0, :cond_3d

    add-int/lit8 v6, v3, 0x1

    aget-object v6, v2, v6

    if-ne v6, v1, :cond_2a

    aget-object v6, v2, v3

    if-ne v6, p1, :cond_2a

    return v5

    :cond_2a
    add-int/lit8 v3, v3, 0x2

    goto :goto_1d

    :cond_2d
    aget-object p1, v2, v4

    if-ne p1, v1, :cond_32

    return v5

    :cond_32
    const/4 p1, 0x1

    :goto_33
    if-ge p1, v0, :cond_3d

    aget-object v3, v2, p1

    if-ne v3, v1, :cond_3a

    return v5

    :cond_3a
    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    :cond_3d
    return v4
.end method

.method public hasMultiple()Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/dtd/SmallPrefixedNameSet;->mStrings:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_7

    return v1

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

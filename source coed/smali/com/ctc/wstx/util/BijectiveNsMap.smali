###### Class com.ctc.wstx.util.BijectiveNsMap (com.ctc.wstx.util.BijectiveNsMap)
.class public final Lcom/ctc/wstx/util/BijectiveNsMap;
.super Ljava/lang/Object;


# static fields
.field static final DEFAULT_ARRAY_SIZE:I = 0x20

.field private static final MAX_LOOP_FOR_NEW_PREFIX:I = 0xf423f


# instance fields
.field mNsStrings:[Ljava/lang/String;

.field mScopeEnd:I

.field final mScopeStart:I


# direct methods
.method private constructor <init>(I[Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    iput p1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeStart:I

    iput-object p2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    return-void
.end method

.method public static createEmpty()Lcom/ctc/wstx/util/BijectiveNsMap;
    .registers 3

    const/16 v0, 0x20

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "xml"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "http://www.w3.org/XML/1998/namespace"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "xmlns"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "http://www.w3.org/2000/xmlns/"

    aput-object v2, v0, v1

    new-instance v1, Lcom/ctc/wstx/util/BijectiveNsMap;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v0}, Lcom/ctc/wstx/util/BijectiveNsMap;-><init>(I[Ljava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public addGeneratedMapping(Ljava/lang/String;Ljavax/xml/namespace/NamespaceContext;Ljava/lang/String;[I)Ljava/lang/String;
    .registers 14

    iget-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    const/4 v1, 0x0

    aget v2, p4, v1

    const/4 v3, 0x0

    :cond_6
    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    iget v6, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 v6, v6, -0x2

    :goto_23
    if-ltz v6, :cond_39

    aget-object v7, v0, v6

    if-eq v7, v4, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    if-ne v8, v5, :cond_36

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    goto :goto_6

    :cond_36
    add-int/lit8 v6, v6, -0x2

    goto :goto_23

    :cond_39
    if-eqz p2, :cond_5d

    invoke-interface {p2, v4}, Ljavax/xml/namespace/NamespaceContext;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5d

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5d

    add-int/lit8 v3, v3, 0x1

    const v4, 0xf423f

    if-gt v3, v4, :cond_4f

    goto :goto_6

    :cond_4f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Internal error: failed to find a mapping prefix for URI \'"

    const-string p4, " in 999999 attempts"

    invoke-static {p2, p3, p4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5d
    aput v2, p4, v1

    iget p1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    array-length p2, v0

    if-lt p1, p2, :cond_6b

    array-length p1, v0

    invoke-static {v0, p1}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    :cond_6b
    iget p1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    aput-object v4, v0, p1

    add-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    aput-object p3, v0, p2

    return-object v4
.end method

.method public addMapping(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeStart:I

    iget v3, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    :goto_a
    if-ge v2, v3, :cond_27

    aget-object v4, v0, v2

    if-eq v4, p1, :cond_20

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    if-ne v5, v1, :cond_1d

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    goto :goto_20

    :cond_1d
    add-int/lit8 v2, v2, 0x2

    goto :goto_a

    :cond_20
    :goto_20
    add-int/lit8 v2, v2, 0x1

    aget-object p1, v0, v2

    aput-object p2, v0, v2

    return-object p1

    :cond_27
    iget v1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    array-length v2, v0

    if-lt v1, v2, :cond_33

    array-length v1, v0

    invoke-static {v0, v1}, Lcom/ctc/wstx/util/DataUtil;->growArrayBy([Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    :cond_33
    iget v1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    aput-object p2, v0, v2

    const/4 p1, 0x0

    return-object p1
.end method

.method public createChild()Lcom/ctc/wstx/util/BijectiveNsMap;
    .registers 4

    new-instance v0, Lcom/ctc/wstx/util/BijectiveNsMap;

    iget v1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    iget-object v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/util/BijectiveNsMap;-><init>(I[Ljava/lang/String;)V

    return-object v0
.end method

.method public findPrefixByUri(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 v2, v2, -0x1

    :goto_a
    if-lez v2, :cond_46

    aget-object v3, v0, v2

    if-eq v3, p1, :cond_1c

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    if-ne v4, v1, :cond_42

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    :cond_1c
    add-int/lit8 v3, v2, -0x1

    aget-object v3, v0, v3

    iget v4, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeStart:I

    if-ge v2, v4, :cond_45

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    add-int/lit8 v5, v2, 0x1

    iget v6, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    :goto_2c
    if-ge v5, v6, :cond_45

    aget-object v7, v0, v5

    if-eq v7, v3, :cond_42

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    if-ne v8, v4, :cond_3f

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3f

    goto :goto_42

    :cond_3f
    add-int/lit8 v5, v5, 0x2

    goto :goto_2c

    :cond_42
    :goto_42
    add-int/lit8 v2, v2, -0x2

    goto :goto_a

    :cond_45
    return-object v3

    :cond_46
    const/4 p1, 0x0

    return-object p1
.end method

.method public findUriByPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 v2, v2, -0x2

    :goto_a
    if-ltz v2, :cond_25

    aget-object v3, v0, v2

    if-eq v3, p1, :cond_20

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    if-ne v4, v1, :cond_1d

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_20

    :cond_1d
    add-int/lit8 v2, v2, -0x2

    goto :goto_a

    :cond_20
    :goto_20
    add-int/lit8 v2, v2, 0x1

    aget-object p1, v0, v2

    return-object p1

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrefixesBoundToUri(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mNsStrings:[Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    add-int/lit8 v2, v2, -0x1

    :goto_a
    if-lez v2, :cond_4f

    aget-object v3, v0, v2

    if-eq v3, p1, :cond_1c

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    if-ne v4, v1, :cond_4c

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    :cond_1c
    add-int/lit8 v3, v2, -0x1

    aget-object v3, v0, v3

    iget v4, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeStart:I

    if-ge v2, v4, :cond_42

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    add-int/lit8 v5, v2, 0x1

    iget v6, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    :goto_2c
    if-ge v5, v6, :cond_42

    aget-object v7, v0, v5

    if-eq v7, v3, :cond_4c

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    if-ne v8, v4, :cond_3f

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3f

    goto :goto_4c

    :cond_3f
    add-int/lit8 v5, v5, 0x2

    goto :goto_2c

    :cond_42
    if-nez p2, :cond_49

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_49
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4c
    :goto_4c
    add-int/lit8 v2, v2, -0x2

    goto :goto_a

    :cond_4f
    return-object p2
.end method

.method public localSize()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    iget v1, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeStart:I

    sub-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public size()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/util/BijectiveNsMap;->mScopeEnd:I

    shr-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lcom/ctc/wstx/util/BijectiveNsMap;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/util/BijectiveNsMap;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " entries; of which "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/util/BijectiveNsMap;->localSize()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " local]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

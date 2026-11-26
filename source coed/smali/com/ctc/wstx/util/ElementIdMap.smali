###### Class com.ctc.wstx.util.ElementIdMap (com.ctc.wstx.util.ElementIdMap)
.class public final Lcom/ctc/wstx/util/ElementIdMap;
.super Ljava/lang/Object;


# static fields
.field protected static final DEFAULT_SIZE:I = 0x80

.field protected static final FILL_PCT:I = 0x50

.field protected static final MIN_SIZE:I = 0x10


# instance fields
.field protected mHead:Lcom/ctc/wstx/util/ElementId;

.field protected mIndexMask:I

.field protected mSize:I

.field protected mSizeThreshold:I

.field protected mTable:[Lcom/ctc/wstx/util/ElementId;

.field protected mTail:Lcom/ctc/wstx/util/ElementId;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/16 v0, 0x80

    invoke-direct {p0, v0}, Lcom/ctc/wstx/util/ElementIdMap;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    :goto_5
    if-ge v0, p1, :cond_9

    add-int/2addr v0, v0

    goto :goto_5

    :cond_9
    new-array p1, v0, [Lcom/ctc/wstx/util/ElementId;

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    add-int/lit8 p1, v0, -0x1

    iput p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    mul-int/lit8 v0, v0, 0x50

    div-int/lit8 v0, v0, 0x64

    iput v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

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

.method private rehash()V
    .registers 9

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    array-length v1, v0

    shl-int/lit8 v2, v1, 0x2

    new-array v3, v2, [Lcom/ctc/wstx/util/ElementId;

    iput-object v3, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    iget v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    shl-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_15
    if-ge v2, v1, :cond_3c

    aget-object v4, v0, v2

    :goto_19
    if-eqz v4, :cond_39

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4}, Lcom/ctc/wstx/util/ElementId;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/ctc/wstx/util/ElementIdMap;->calcHash(Ljava/lang/String;)I

    move-result v5

    iget v6, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v5, v6

    invoke-virtual {v4}, Lcom/ctc/wstx/util/ElementId;->nextColliding()Lcom/ctc/wstx/util/ElementId;

    move-result-object v6

    iget-object v7, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object v7, v7, v5

    invoke-virtual {v4, v7}, Lcom/ctc/wstx/util/ElementId;->setNextColliding(Lcom/ctc/wstx/util/ElementId;)V

    iget-object v7, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aput-object v4, v7, v5

    move-object v4, v6

    goto :goto_19

    :cond_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_3c
    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    if-eq v3, v0, :cond_60

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "on rehash(): had "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " entries; now have "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/util/ExceptionUtil;->throwInternal(Ljava/lang/String;)V

    :cond_60
    return-void
.end method


# virtual methods
.method public addDefined(Ljava/lang/String;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;
    .registers 13

    invoke-static {p1}, Lcom/ctc/wstx/util/ElementIdMap;->calcHash(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v1, v0

    iget-object v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object v2, v2, v1

    :goto_b
    if-eqz v2, :cond_19

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/util/ElementId;->idMatches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    goto :goto_19

    :cond_14
    invoke-virtual {v2}, Lcom/ctc/wstx/util/ElementId;->nextColliding()Lcom/ctc/wstx/util/ElementId;

    move-result-object v2

    goto :goto_b

    :cond_19
    :goto_19
    if-nez v2, :cond_43

    iget v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    iget v3, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    if-lt v2, v3, :cond_27

    invoke-direct {p0}, Lcom/ctc/wstx/util/ElementIdMap;->rehash()V

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v1, v0

    :cond_27
    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    new-instance v2, Lcom/ctc/wstx/util/ElementId;

    const/4 v5, 0x1

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/util/ElementId;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;ZLcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/util/ElementId;->setNextColliding(Lcom/ctc/wstx/util/ElementId;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aput-object v2, p1, v1

    return-object v2

    :cond_43
    move-object v4, p2

    invoke-virtual {v2}, Lcom/ctc/wstx/util/ElementId;->isDefined()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_69

    :cond_4b
    invoke-virtual {v2, v4}, Lcom/ctc/wstx/util/ElementId;->markDefined(Ljavax/xml/stream/Location;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-ne v2, p1, :cond_69

    :cond_52
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->nextUndefined()Lcom/ctc/wstx/util/ElementId;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-eqz p1, :cond_62

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->isDefined()Z

    move-result p1

    if-nez p1, :cond_52

    :cond_62
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-nez p1, :cond_69

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    :cond_69
    :goto_69
    return-object v2
.end method

.method public addDefined([CIIILjavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;
    .registers 15

    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v0, p4

    iget-object v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object v1, v1, v0

    :goto_7
    if-eqz v1, :cond_15

    invoke-virtual {v1, p1, p2, p3}, Lcom/ctc/wstx/util/ElementId;->idMatches([CII)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_15

    :cond_10
    invoke-virtual {v1}, Lcom/ctc/wstx/util/ElementId;->nextColliding()Lcom/ctc/wstx/util/ElementId;

    move-result-object v1

    goto :goto_7

    :cond_15
    :goto_15
    if-nez v1, :cond_43

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    iget v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    if-lt v1, v2, :cond_23

    invoke-direct {p0}, Lcom/ctc/wstx/util/ElementIdMap;->rehash()V

    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v0, p4

    :cond_23
    iget p4, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    add-int/lit8 p4, p4, 0x1

    iput p4, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    new-instance v1, Lcom/ctc/wstx/util/ElementId;

    const/4 v4, 0x1

    move-object v3, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/util/ElementId;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;ZLcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/util/ElementId;->setNextColliding(Lcom/ctc/wstx/util/ElementId;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aput-object v1, p1, v0

    return-object v1

    :cond_43
    move-object v3, p5

    invoke-virtual {v1}, Lcom/ctc/wstx/util/ElementId;->isDefined()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_69

    :cond_4b
    invoke-virtual {v1, v3}, Lcom/ctc/wstx/util/ElementId;->markDefined(Ljavax/xml/stream/Location;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-ne v1, p1, :cond_69

    :cond_52
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->nextUndefined()Lcom/ctc/wstx/util/ElementId;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-eqz p1, :cond_62

    invoke-virtual {p1}, Lcom/ctc/wstx/util/ElementId;->isDefined()Z

    move-result p1

    if-nez p1, :cond_52

    :cond_62
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-nez p1, :cond_69

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    :cond_69
    :goto_69
    return-object v1
.end method

.method public addReferenced(Ljava/lang/String;Ljavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;
    .registers 13

    invoke-static {p1}, Lcom/ctc/wstx/util/ElementIdMap;->calcHash(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v1, v0

    iget-object v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object v2, v2, v1

    :goto_b
    if-eqz v2, :cond_19

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/util/ElementId;->idMatches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    return-object v2

    :cond_14
    invoke-virtual {v2}, Lcom/ctc/wstx/util/ElementId;->nextColliding()Lcom/ctc/wstx/util/ElementId;

    move-result-object v2

    goto :goto_b

    :cond_19
    iget v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    iget v3, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    if-lt v2, v3, :cond_25

    invoke-direct {p0}, Lcom/ctc/wstx/util/ElementIdMap;->rehash()V

    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v1, v0

    :cond_25
    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    new-instance v2, Lcom/ctc/wstx/util/ElementId;

    const/4 v5, 0x0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/ctc/wstx/util/ElementId;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;ZLcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object p1, p1, v1

    invoke-virtual {v2, p1}, Lcom/ctc/wstx/util/ElementId;->setNextColliding(Lcom/ctc/wstx/util/ElementId;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aput-object v2, p1, v1

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-nez p1, :cond_49

    iput-object v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    iput-object v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    return-object v2

    :cond_49
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    invoke-virtual {p1, v2}, Lcom/ctc/wstx/util/ElementId;->linkUndefined(Lcom/ctc/wstx/util/ElementId;)V

    iput-object v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    return-object v2
.end method

.method public addReferenced([CIIILjavax/xml/stream/Location;Lcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)Lcom/ctc/wstx/util/ElementId;
    .registers 15

    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v0, p4

    iget-object v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object v1, v1, v0

    :goto_7
    if-eqz v1, :cond_15

    invoke-virtual {v1, p1, p2, p3}, Lcom/ctc/wstx/util/ElementId;->idMatches([CII)Z

    move-result v2

    if-eqz v2, :cond_10

    return-object v1

    :cond_10
    invoke-virtual {v1}, Lcom/ctc/wstx/util/ElementId;->nextColliding()Lcom/ctc/wstx/util/ElementId;

    move-result-object v1

    goto :goto_7

    :cond_15
    iget v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    iget v2, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSizeThreshold:I

    if-lt v1, v2, :cond_21

    invoke-direct {p0}, Lcom/ctc/wstx/util/ElementIdMap;->rehash()V

    iget v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mIndexMask:I

    and-int/2addr v0, p4

    :cond_21
    iget p4, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    add-int/lit8 p4, p4, 0x1

    iput p4, p0, Lcom/ctc/wstx/util/ElementIdMap;->mSize:I

    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    new-instance v1, Lcom/ctc/wstx/util/ElementId;

    const/4 v4, 0x0

    move-object v3, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/ctc/wstx/util/ElementId;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;ZLcom/ctc/wstx/util/PrefixedName;Lcom/ctc/wstx/util/PrefixedName;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aget-object p1, p1, v0

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/util/ElementId;->setNextColliding(Lcom/ctc/wstx/util/ElementId;)V

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTable:[Lcom/ctc/wstx/util/ElementId;

    aput-object v1, p1, v0

    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    if-nez p1, :cond_49

    iput-object v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    iput-object v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    return-object v1

    :cond_49
    iget-object p1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/util/ElementId;->linkUndefined(Lcom/ctc/wstx/util/ElementId;)V

    iput-object v1, p0, Lcom/ctc/wstx/util/ElementIdMap;->mTail:Lcom/ctc/wstx/util/ElementId;

    return-object v1
.end method

.method public getFirstUndefined()Lcom/ctc/wstx/util/ElementId;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/ElementIdMap;->mHead:Lcom/ctc/wstx/util/ElementId;

    return-object v0
.end method

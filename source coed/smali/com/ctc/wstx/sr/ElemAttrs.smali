###### Class com.ctc.wstx.sr.ElemAttrs (com.ctc.wstx.sr.ElemAttrs)
.class public final Lcom/ctc/wstx/sr/ElemAttrs;
.super Ljava/lang/Object;


# static fields
.field private static final OFFSET_NS_URI:I = 0x1


# instance fields
.field private final mAttrHashSize:I

.field private final mAttrMap:[I

.field private final mAttrSpillEnd:I

.field private final mDefaultOffset:I

.field private final mRawAttrs:[Ljava/lang/String;


# direct methods
.method public constructor <init>([Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mRawAttrs:[Ljava/lang/String;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrMap:[I

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrHashSize:I

    iput p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrSpillEnd:I

    shl-int/lit8 p1, p2, 0x2

    iput p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mDefaultOffset:I

    return-void
.end method

.method public constructor <init>([Ljava/lang/String;I[III)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mRawAttrs:[Ljava/lang/String;

    shl-int/lit8 p1, p2, 0x2

    iput p1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mDefaultOffset:I

    iput-object p3, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrMap:[I

    iput p4, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrHashSize:I

    iput p5, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrSpillEnd:I

    return-void
.end method

.method private final findMapIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    if-nez p1, :cond_9

    const-string p1, ""

    goto :goto_14

    :cond_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_14
    :goto_14
    iget-object v1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrMap:[I

    iget v2, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrHashSize:I

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, v0

    aget v1, v1, v2

    const/4 v2, -0x1

    if-nez v1, :cond_21

    return v2

    :cond_21
    add-int/lit8 v1, v1, -0x1

    shl-int/lit8 v1, v1, 0x2

    iget-object v3, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mRawAttrs:[Ljava/lang/String;

    aget-object v4, v3, v1

    if-eq v4, p2, :cond_31

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_48

    :cond_31
    add-int/lit8 v4, v1, 0x1

    aget-object v4, v3, v4

    if-ne v4, p1, :cond_38

    goto :goto_47

    :cond_38
    if-nez v4, :cond_41

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_48

    goto :goto_47

    :cond_41
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_48

    :goto_47
    return v1

    :cond_48
    iget v1, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrHashSize:I

    iget v4, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrSpillEnd:I

    :goto_4c
    if-ge v1, v4, :cond_7f

    iget-object v5, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrMap:[I

    aget v6, v5, v1

    if-eq v6, v0, :cond_55

    goto :goto_7c

    :cond_55
    add-int/lit8 v6, v1, 0x1

    aget v5, v5, v6

    shl-int/lit8 v5, v5, 0x2

    aget-object v6, v3, v5

    if-eq v6, p2, :cond_65

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7c

    :cond_65
    add-int/lit8 v6, v5, 0x1

    aget-object v6, v3, v6

    if-ne v6, p1, :cond_6c

    goto :goto_7b

    :cond_6c
    if-nez v6, :cond_75

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_7c

    goto :goto_7b

    :cond_75
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7c

    :goto_7b
    return v5

    :cond_7c
    :goto_7c
    add-int/lit8 v1, v1, 0x2

    goto :goto_4c

    :cond_7f
    return v2
.end method


# virtual methods
.method public findIndex(Ljavax/xml/namespace/QName;)I
    .registers 8

    iget-object v0, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mAttrMap:[I

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/ctc/wstx/sr/ElemAttrs;->findMapIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_11
    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljavax/xml/namespace/QName;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_23

    goto :goto_25

    :cond_23
    const/4 v2, 0x0

    goto :goto_26

    :cond_25
    :goto_25
    const/4 v2, 0x1

    :goto_26
    iget-object v3, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mRawAttrs:[Ljava/lang/String;

    array-length v4, v3

    :goto_29
    if-ge v1, v4, :cond_51

    aget-object v5, v3, v1

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_34

    goto :goto_4e

    :cond_34
    add-int/lit8 v5, v1, 0x1

    aget-object v5, v3, v5

    if-eqz v2, :cond_43

    if-eqz v5, :cond_4d

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_4e

    goto :goto_4d

    :cond_43
    if-eqz v5, :cond_4e

    if-eq v5, p1, :cond_4d

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4e

    :cond_4d
    :goto_4d
    return v1

    :cond_4e
    :goto_4e
    add-int/lit8 v1, v1, 0x4

    goto :goto_29

    :cond_51
    const/4 p1, -0x1

    return p1
.end method

.method public getFirstDefaultOffset()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mDefaultOffset:I

    return v0
.end method

.method public getRawAttrs()[Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mRawAttrs:[Ljava/lang/String;

    return-object v0
.end method

.method public isDefault(I)Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/sr/ElemAttrs;->mDefaultOffset:I

    if-lt p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

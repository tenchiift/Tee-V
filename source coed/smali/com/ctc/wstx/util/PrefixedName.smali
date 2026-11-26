###### Class com.ctc.wstx.util.PrefixedName (com.ctc.wstx.util.PrefixedName)
.class public final Lcom/ctc/wstx/util/PrefixedName;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field volatile mHash:I

.field private mLocalName:Ljava/lang/String;

.field private mPrefix:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mHash:I

    iput-object p2, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_11

    const/4 p1, 0x0

    :cond_11
    iput-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljavax/xml/namespace/QName;)Lcom/ctc/wstx/util/PrefixedName;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p0}, Ljavax/xml/namespace/QName;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljavax/xml/namespace/QName;->getLocalPart()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/ctc/wstx/util/PrefixedName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/ctc/wstx/util/PrefixedName;)I
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_21

    :cond_b
    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_16

    goto :goto_1f

    :cond_16
    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2d

    return v0

    :cond_1f
    :goto_1f
    const/4 p1, -0x1

    return p1

    :cond_21
    :goto_21
    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2d

    const/4 p1, 0x1

    return p1

    :cond_2d
    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lcom/ctc/wstx/util/PrefixedName;

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/util/PrefixedName;->compareTo(Lcom/ctc/wstx/util/PrefixedName;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/ctc/wstx/util/PrefixedName;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/ctc/wstx/util/PrefixedName;

    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    iget-object v3, p1, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    iget-object p1, p1, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-ne v1, p1, :cond_1a

    return v0

    :cond_1a
    return v2
.end method

.method public getLocalName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mHash:I

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    xor-int/2addr v0, v1

    :cond_13
    iput v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mHash:I

    :cond_15
    return v0
.end method

.method public isXmlReservedAttr(ZLjava/lang/String;)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_10

    const-string p1, "xml"

    iget-object v2, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-ne p1, v2, :cond_31

    iget-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    if-ne p1, p2, :cond_f

    return v0

    :cond_f
    return v1

    :cond_10
    iget-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x4

    if-ne p1, v2, :cond_31

    iget-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    const-string v2, "xml:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_31

    iget-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_31

    return v0

    :cond_31
    return v1
.end method

.method public isaNsDeclaration()Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "xmlns"

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    if-ne v0, v3, :cond_d

    return v2

    :cond_d
    return v1

    :cond_e
    if-ne v0, v3, :cond_11

    return v2

    :cond_11
    return v1
.end method

.method public reset(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/util/PrefixedName;
    .registers 3

    iput-object p2, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_b

    const/4 p1, 0x0

    :cond_b
    iput-object p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/util/PrefixedName;->mHash:I

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_33

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_33
    :goto_33
    iget-object v0, p0, Lcom/ctc/wstx/util/PrefixedName;->mLocalName:Ljava/lang/String;

    return-object v0
.end method

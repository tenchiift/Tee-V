###### Class com.ctc.wstx.msv.AttributeProxy (com.ctc.wstx.msv.AttributeProxy)
.class final Lcom/ctc/wstx/msv/AttributeProxy;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/Attributes;


# instance fields
.field private final mContext:Lorg/codehaus/stax2/validation/ValidationContext;


# direct methods
.method public constructor <init>(Lorg/codehaus/stax2/validation/ValidationContext;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    return-void
.end method


# virtual methods
.method public getIndex(Ljava/lang/String;)I
    .registers 6

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeCount()I

    move-result v1

    const/4 v2, 0x0

    if-gez v0, :cond_2f

    :goto_f
    if-ge v2, v1, :cond_59

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, v2}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeLocalName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, v2}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2c

    :cond_2b
    return v2

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_2f
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_39
    if-ge v2, v1, :cond_59

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, v2}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeLocalName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, v2}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_56

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    return v2

    :cond_56
    add-int/lit8 v2, v2, 0x1

    goto :goto_39

    :cond_59
    const/4 p1, -0x1

    return p1
.end method

.method public getIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1, p2}, Lorg/codehaus/stax2/validation/ValidationContext;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getLength()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeCount()I

    move-result v0

    return v0
.end method

.method public getLocalName(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeLocalName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getQName(I)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributePrefix(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v1, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeLocalName(I)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    goto :goto_34

    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v2

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x3a

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_34
    :goto_34
    return-object p1
.end method

.method public getType(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/AttributeProxy;->getIndex(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/AttributeProxy;->getType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/msv/AttributeProxy;->getIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/AttributeProxy;->getType(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getURI(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeNamespace(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(I)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/AttributeProxy;->getIndex(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/msv/AttributeProxy;->getValue(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/msv/AttributeProxy;->mContext:Lorg/codehaus/stax2/validation/ValidationContext;

    invoke-interface {v0, p1, p2}, Lorg/codehaus/stax2/validation/ValidationContext;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

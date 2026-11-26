###### Class com.ctc.wstx.sr.Attribute (com.ctc.wstx.sr.Attribute)
.class final Lcom/ctc/wstx/sr/Attribute;
.super Ljava/lang/Object;


# instance fields
.field protected mLocalName:Ljava/lang/String;

.field protected mNamespaceURI:Ljava/lang/String;

.field protected mPrefix:Ljava/lang/String;

.field protected mReusableValue:Ljava/lang/String;

.field protected mValueStartOffset:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    iput p3, p0, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    return-void
.end method


# virtual methods
.method public getQName()Ljavax/xml/namespace/QName;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    if-nez v0, :cond_10

    new-instance v0, Ljavax/xml/namespace/QName;

    iget-object v1, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;)V

    return-object v0

    :cond_10
    new-instance v0, Ljavax/xml/namespace/QName;

    iget-object v1, p0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1a
    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    if-nez v0, :cond_20

    const-string v0, ""

    :cond_20
    new-instance v1, Ljavax/xml/namespace/QName;

    iget-object v2, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    iget-object v3, p0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    invoke-direct {v1, v0, v2, v3}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    if-nez v0, :cond_f

    iget v0, p0, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    if-nez v0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_d
    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    :cond_f
    iget-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    return-object p1
.end method

.method public getValue(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    if-nez v0, :cond_c

    iget v0, p0, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    :cond_c
    iget-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    return-object p1
.end method

.method public hasLocalName(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    if-eq p1, v0, :cond_d

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_d

    :cond_b
    const/4 p1, 0x0

    return p1

    :cond_d
    :goto_d
    const/4 p1, 0x1

    return p1
.end method

.method public hasQName(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    const/4 v1, 0x0

    if-eq p2, v0, :cond_c

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_c

    return v1

    :cond_c
    iget-object p2, p0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    const/4 v0, 0x1

    if-ne p2, p1, :cond_12

    return v0

    :cond_12
    if-nez p1, :cond_1f

    if-eqz p2, :cond_1e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_1e

    :cond_1d
    return v1

    :cond_1e
    :goto_1e
    return v0

    :cond_1f
    if-eqz p2, :cond_28

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    return v0

    :cond_28
    return v1
.end method

.method public reset(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    iput-object p2, p0, Lcom/ctc/wstx/sr/Attribute;->mLocalName:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mPrefix:Ljava/lang/String;

    iput p3, p0, Lcom/ctc/wstx/sr/Attribute;->mValueStartOffset:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mNamespaceURI:Ljava/lang/String;

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/sr/Attribute;->mReusableValue:Ljava/lang/String;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.xmlschema.DOMLSInputImpl (com.ctc.wstx.shaded.msv_core.reader.xmlschema.DOMLSInputImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/w3c/dom/ls/LSInput;
.implements Lcom/ctc/wstx/shaded/msv_core/reader/DOMLSInput;


# instance fields
.field private baseURI:Ljava/lang/String;

.field private element:Lorg/w3c/dom/Element;

.field private systemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/w3c/dom/Element;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->baseURI:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->element:Lorg/w3c/dom/Element;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->systemId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBaseURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->baseURI:Ljava/lang/String;

    return-object v0
.end method

.method public getByteStream()Ljava/io/InputStream;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCertifiedText()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public getCharacterStream()Ljava/io/Reader;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getElement()Lorg/w3c/dom/Element;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->element:Lorg/w3c/dom/Element;

    return-object v0
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getStringData()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->systemId:Ljava/lang/String;

    return-object v0
.end method

.method public setBaseURI(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->baseURI:Ljava/lang/String;

    return-void
.end method

.method public setByteStream(Ljava/io/InputStream;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setCertifiedText(Z)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setCharacterStream(Ljava/io/Reader;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setPublicId(Ljava/lang/String;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setStringData(Ljava/lang/String;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public setSystemId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/xmlschema/DOMLSInputImpl;->systemId:Ljava/lang/String;

    return-void
.end method

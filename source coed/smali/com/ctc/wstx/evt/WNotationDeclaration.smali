###### Class com.ctc.wstx.evt.WNotationDeclaration (com.ctc.wstx.evt.WNotationDeclaration)
.class public Lcom/ctc/wstx/evt/WNotationDeclaration;
.super Lorg/codehaus/stax2/ri/evt/NotationDeclarationEventImpl;


# instance fields
.field final _baseURL:Ljava/net/URL;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/net/URL;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/codehaus/stax2/ri/evt/NotationDeclarationEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p5, p0, Lcom/ctc/wstx/evt/WNotationDeclaration;->_baseURL:Ljava/net/URL;

    return-void
.end method


# virtual methods
.method public getBaseURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/evt/WNotationDeclaration;->_baseURL:Ljava/net/URL;

    if-nez v0, :cond_9

    invoke-super {p0}, Lorg/codehaus/stax2/ri/evt/NotationDeclarationEventImpl;->getBaseURI()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

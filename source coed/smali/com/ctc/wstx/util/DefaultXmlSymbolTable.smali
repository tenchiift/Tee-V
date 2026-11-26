###### Class com.ctc.wstx.util.DefaultXmlSymbolTable (com.ctc.wstx.util.DefaultXmlSymbolTable)
.class public final Lcom/ctc/wstx/util/DefaultXmlSymbolTable;
.super Ljava/lang/Object;


# static fields
.field static final mNsPrefixXml:Ljava/lang/String;

.field static final mNsPrefixXmlns:Ljava/lang/String;

.field static final sInstance:Lcom/ctc/wstx/util/SymbolTable;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/ctc/wstx/util/SymbolTable;

    const/4 v1, 0x1

    const/16 v2, 0x80

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/util/SymbolTable;-><init>(ZI)V

    sput-object v0, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->sInstance:Lcom/ctc/wstx/util/SymbolTable;

    const-string v1, "xml"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->mNsPrefixXml:Ljava/lang/String;

    const-string v1, "xmlns"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->mNsPrefixXmlns:Ljava/lang/String;

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "xsd"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "xsi"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "type"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "soap"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "SOAP-ENC"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "SOAP-ENV"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "Body"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "Envelope"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/util/SymbolTable;->findSymbol(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/ctc/wstx/util/SymbolTable;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->sInstance:Lcom/ctc/wstx/util/SymbolTable;

    invoke-virtual {v0}, Lcom/ctc/wstx/util/SymbolTable;->makeChild()Lcom/ctc/wstx/util/SymbolTable;

    move-result-object v0

    return-object v0
.end method

.method public static getXmlSymbol()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->mNsPrefixXml:Ljava/lang/String;

    return-object v0
.end method

.method public static getXmlnsSymbol()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/ctc/wstx/util/DefaultXmlSymbolTable;->mNsPrefixXmlns:Ljava/lang/String;

    return-object v0
.end method

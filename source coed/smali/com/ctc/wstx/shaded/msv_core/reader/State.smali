###### Class com.ctc.wstx.shaded.msv_core.reader.State (com.ctc.wstx.shaded.msv_core.reader.State)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/State;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ContentHandler;


# instance fields
.field protected baseURI:Ljava/lang/String;

.field protected location:Lorg/xml/sax/Locator;

.field protected parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

.field public reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

.field protected startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static _assert(Z)V
    .registers 1

    if-eqz p0, :cond_3

    return-void

    :cond_3
    new-instance p0, Ljava/lang/InternalError;

    invoke-direct {p0}, Ljava/lang/InternalError;-><init>()V

    throw p0
.end method


# virtual methods
.method public final callInterceptExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->interceptExpression(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public characters([CII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    move v0, p2

    :goto_1
    if-ge v0, p3, :cond_29

    aget-char v1, p1, v0

    const/16 v2, 0x9

    if-eq v1, v2, :cond_26

    const/16 v2, 0xa

    if-eq v1, v2, :cond_26

    const/16 v2, 0xd

    if-eq v1, v2, :cond_26

    const/16 v2, 0x20

    if-eq v1, v2, :cond_26

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, "GrammarReader.Characters"

    invoke-virtual {v0, p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    return-void

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public getBaseURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    return-object v0
.end method

.method public getLocation()Lorg/xml/sax/Locator;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    return-object v0
.end method

.method public final getParentState()Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    return-object v0
.end method

.method public getStartTag()Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    return-object v0
.end method

.method public ignorableWhitespace([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public final init(Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V
    .registers 7

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v0

    if-eqz v0, :cond_17

    new-instance v0, Lorg/xml/sax/helpers/LocatorImpl;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/helpers/LocatorImpl;-><init>(Lorg/xml/sax/Locator;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    :cond_17
    const/4 v0, 0x0

    if-eqz p3, :cond_23

    const-string v1, "http://www.w3.org/XML/1998/namespace"

    const-string v2, "base"

    invoke-virtual {p3, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    goto :goto_24

    :cond_23
    move-object p3, v0

    :goto_24
    if-nez p2, :cond_29

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    goto :goto_39

    :cond_29
    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    if-nez p2, :cond_39

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p2

    invoke-interface {p2}, Lorg/xml/sax/Locator;->getSystemId()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    :cond_39
    :goto_39
    if-eqz p3, :cond_43

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->combineURI(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->baseURI:Ljava/lang/String;

    :cond_43
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    return-void
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public final startDocument()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public startSelf()V
    .registers 1

    return-void
.end method

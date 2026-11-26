###### Class com.ctc.wstx.shaded.msv_core.reader.SimpleState (com.ctc.wstx.shaded.msv_core.reader.SimpleState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/State;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
.end method

.method public final endDocument()V
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popState()V

    return-void
.end method

.method public final endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->getLocator()Lorg/xml/sax/Locator;

    move-result-object p1

    :try_start_6
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->location:Lorg/xml/sax/Locator;

    invoke-virtual {p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_1b

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p2, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->popState()V

    return-void

    :catchall_1b
    move-exception p2

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p3, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->setLocator(Lorg/xml/sax/Locator;)V

    throw p2
.end method

.method public endSelf()V
    .registers 1

    return-void
.end method

.method public isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z

    move-result p1

    return p1
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 7

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    new-instance v1, Lorg/xml/sax/helpers/AttributesImpl;

    invoke-direct {v1, p4}, Lorg/xml/sax/helpers/AttributesImpl;-><init>(Lorg/xml/sax/Attributes;)V

    invoke-direct {v0, p1, p2, p3, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->isGrammarElement(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Z

    move-result p1

    const-string p2, "GrammarReader.MalplacedElement"

    if-eqz p1, :cond_26

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    if-eqz p1, :cond_1e

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {p2, p1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void

    :cond_1e
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object p3, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_3a

    :cond_26
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    if-nez p1, :cond_3a

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object p3, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->qName:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string p2, "GrammarReader.Warning.MaybeWrongNamespace"

    iget-object p3, v0, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_3a
    :goto_3a
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance p2, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;

    invoke-direct {p2}, Lcom/ctc/wstx/shaded/msv_core/reader/IgnoreState;-><init>()V

    invoke-virtual {p1, p2, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pushState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)V

    return-void
.end method

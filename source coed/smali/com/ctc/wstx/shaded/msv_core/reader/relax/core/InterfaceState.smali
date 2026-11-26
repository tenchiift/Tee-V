###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.InterfaceState (com.ctc.wstx.shaded.msv_core.reader.relax.core.InterfaceState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 6

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->namespaceURI:Ljava/lang/String;

    const-string v1, "http://www.xml.gr.jp/xmlns/relaxCore"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v2, "div"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;-><init>()V

    return-object p1

    :cond_1c
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/InterfaceState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v3, "export"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    const-string v1, "label"

    invoke-virtual {p1, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3e

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;->elementRules:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule$ElementRulesContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;->exported:Z

    goto :goto_45

    :cond_3e
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v0, "GrammarReader.MissingAttribute"

    invoke-virtual {p1, v0, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_45
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;-><init>()V

    return-object p1

    :cond_4b
    return-object v1
.end method

.method public getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    return-object v0
.end method

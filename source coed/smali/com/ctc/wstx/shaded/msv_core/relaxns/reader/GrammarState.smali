###### Class com.ctc.wstx.shaded.msv_core.relaxns.reader.GrammarState (com.ctc.wstx.shaded.msv_core.relaxns.reader.GrammarState)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/GrammarState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 4

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "namespace"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/NamespaceState;-><init>()V

    return-object p1

    :cond_10
    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v1, "topLevel"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/TopLevelState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/TopLevelState;-><init>()V

    return-object p1

    :cond_20
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->localName:Ljava/lang/String;

    const-string v0, "include"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/IncludeGrammarState;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/IncludeGrammarState;-><init>()V

    return-object p1

    :cond_30
    const/4 p1, 0x0

    return-object p1
.end method

.method public getReader()Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/relaxns/reader/RELAXNSReader;

    return-object v0
.end method

.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "relaxNamespaceVersion"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "module"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_17
    const-string v1, "1.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "RELAXNSReader.Warning.IllegalRelaxNamespaceVersion"

    invoke-virtual {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_26
    return-void
.end method

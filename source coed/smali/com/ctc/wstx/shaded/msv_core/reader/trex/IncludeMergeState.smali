###### Class com.ctc.wstx.shaded.msv_core.reader.trex.IncludeMergeState (com.ctc.wstx.shaded.msv_core.reader.trex.IncludeMergeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludeMergeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public endSelf()V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "href"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "include"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_21

    :cond_14
    :try_start_14
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    iget-object v2, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->sfactory:Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;

    invoke-virtual {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader$StateFactory;->includedGrammar()Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object v2

    invoke-virtual {v1, p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    :try_end_21
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_14 .. :try_end_21} :catch_21

    :catch_21
    :goto_21
    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

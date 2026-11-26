###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.IncludeModuleState (com.ctc.wstx.shaded.msv_core.reader.relax.core.IncludeModuleState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/IncludeModuleState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ChildlessState;-><init>()V

    return-void
.end method


# virtual methods
.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "moduleLocation"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "include"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_17
    :try_start_17
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    new-instance v2, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleMergeState;

    invoke-direct {v2}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RootModuleMergeState;-><init>()V

    invoke-virtual {v1, p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->switchSource(Lcom/ctc/wstx/shaded/msv_core/reader/State;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/reader/State;)V
    :try_end_21
    .catch Lcom/ctc/wstx/shaded/msv_core/reader/AbortException; {:try_start_17 .. :try_end_21} :catch_21

    :catch_21
    return-void
.end method

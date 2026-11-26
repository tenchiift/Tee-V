###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.ModuleState (com.ctc.wstx.shaded.msv_core.reader.relax.core.ModuleState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->startSelf()V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/DivInModuleState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/RELAXCoreReader;->module:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/RELAXModule;

    return-void
.end method

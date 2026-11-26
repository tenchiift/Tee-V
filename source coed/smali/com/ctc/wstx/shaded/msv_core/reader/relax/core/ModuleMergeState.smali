###### Class com.ctc.wstx.shaded.msv_core.reader.relax.core.ModuleMergeState (com.ctc.wstx.shaded.msv_core.reader.relax.core.ModuleMergeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/DivInModuleState;


# instance fields
.field protected final expectedTargetNamespace:Ljava/lang/String;

.field protected targetNamespace:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/DivInModuleState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->expectedTargetNamespace:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public startSelf()V
    .registers 5

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "relaxCoreVersion"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "GrammarReader.MissingAttribute"

    const-string v3, "module"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_26

    :cond_17
    const-string v1, "1.0"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v2, "RELAXReader.Warning.IllegalRelaxCoreVersion"

    invoke-virtual {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportWarning(Ljava/lang/String;Ljava/lang/Object;)V

    :cond_26
    :goto_26
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "targetNamespace"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    if-eqz v0, :cond_4c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->expectedTargetNamespace:Ljava/lang/String;

    if-eqz v1, :cond_4b

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->expectedTargetNamespace:Ljava/lang/String;

    const-string v3, "RELAXReader.InconsistentTargetNamespace"

    invoke-virtual {v0, v3, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->expectedTargetNamespace:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    :cond_4b
    return-void

    :cond_4c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->expectedTargetNamespace:Ljava/lang/String;

    if-nez v0, :cond_5c

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    const-string v1, "RELAXReader.MissingTargetNamespace"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->reportError(Ljava/lang/String;)V

    const-string v0, ""

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    return-void

    :cond_5c
    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/relax/core/ModuleMergeState;->targetNamespace:Ljava/lang/String;

    return-void
.end method

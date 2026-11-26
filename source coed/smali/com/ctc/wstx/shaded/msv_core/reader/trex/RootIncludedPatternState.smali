###### Class com.ctc.wstx.shaded.msv_core.reader.trex.RootIncludedPatternState (com.ctc.wstx.shaded.msv_core.reader.trex.RootIncludedPatternState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootIncludedPatternState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionOwner;


# instance fields
.field private final grandParent:Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootIncludedPatternState;->grandParent:Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;

    return-void
.end method


# virtual methods
.method public createChildState(Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    invoke-virtual {v0, p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->createExpressionChildState(Lcom/ctc/wstx/shaded/msv_core/reader/State;Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;)Lcom/ctc/wstx/shaded/msv_core/reader/State;

    move-result-object p1

    return-object p1
.end method

.method public onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RootIncludedPatternState;->grandParent:Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/IncludePatternState;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    :cond_7
    return-void
.end method

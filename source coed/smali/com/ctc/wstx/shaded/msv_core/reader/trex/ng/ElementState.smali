###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.ElementState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.ElementState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ElementState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ElementState;


# instance fields
.field private previousDirectReference:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ElementState;-><init>()V

    return-void
.end method


# virtual methods
.method public endSelf()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ElementState;->previousDirectReference:Z

    iput-boolean v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->endSelf()V

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->restrictionChecker:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RestrictionChecker;->checkNameClass(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    return-void
.end method

.method public startSelf()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    move-object v1, v0

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-boolean v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    iput-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/ElementState;->previousDirectReference:Z

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    return-void
.end method

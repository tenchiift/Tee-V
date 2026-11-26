###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.GrammarState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.GrammarState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/GrammarState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;-><init>()V

    return-void
.end method


# virtual methods
.method public startSelf()V
    .registers 3

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->startSelf()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->currentNamedPattern:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    if-eqz v1, :cond_1e

    iget-boolean v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    if-eqz v0, :cond_17

    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->directRefs:Ljava/util/Vector;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void

    :cond_17
    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->indirectRefs:Ljava/util/Vector;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/GrammarState;->newGrammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_1e
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.RefState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.RefState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RefState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/RefState;


# direct methods
.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RefState;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public wrapUp(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/RefState;->wrapUp(Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->currentNamedPattern:Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;

    if-eqz v1, :cond_1a

    iget-boolean v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader;->directRefernce:Z

    if-eqz v0, :cond_15

    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->directRefs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void

    :cond_15
    iget-object v0, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/RELAXNGReader$RefExpParseInfo;->indirectRefs:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    :cond_1a
    return-void
.end method

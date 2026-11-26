###### Class com.ctc.wstx.shaded.msv_core.reader.trex.NameClassState (com.ctc.wstx.shaded.msv_core.reader.trex.NameClassState)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;-><init>()V

    return-void
.end method


# virtual methods
.method public final endSelf()V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->parentState:Lcom/ctc/wstx/shaded/msv_core/reader/State;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassOwner;

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassState;->makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassOwner;->onEndChild(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;)V

    invoke-super {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SimpleState;->endSelf()V

    return-void
.end method

.method public final getPropagatedNamespace()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->targetNamespace:Ljava/lang/String;

    return-object v0
.end method

.method public abstract makeNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
.end method

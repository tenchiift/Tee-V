###### Class com.ctc.wstx.shaded.msv_core.reader.trex.StartState (com.ctc.wstx.shaded.msv_core.reader.trex.StartState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/StartState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>()V

    return-void
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/StartState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v1

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;->namedPatterns:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;

    invoke-virtual {v1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar$RefContainer;->getOrCreate(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;

    move-result-object v0

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-object p1, v0

    :cond_19
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/StartState;->getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    move-result-object v0

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;->grammar:Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/ReferenceExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final getReader()Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/TREXBaseReader;

    return-object v0
.end method

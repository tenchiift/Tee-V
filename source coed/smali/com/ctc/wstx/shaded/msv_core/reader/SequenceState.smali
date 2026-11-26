###### Class com.ctc.wstx.shaded.msv_core.reader.SequenceState (com.ctc.wstx.shaded.msv_core.reader.SequenceState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;


# instance fields
.field protected allowEmptySequence:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithChildState;-><init>()V

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;->allowEmptySequence:Z

    return-void
.end method


# virtual methods
.method public castExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    if-nez p1, :cond_3

    return-object p2

    :cond_3
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    invoke-virtual {v0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1
.end method

.method public initialExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/SequenceState;->allowEmptySequence:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->epsilon:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

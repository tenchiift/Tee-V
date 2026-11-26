###### Class com.ctc.wstx.shaded.msv_core.reader.TerminalState (com.ctc.wstx.shaded.msv_core.reader.TerminalState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;


# instance fields
.field private final exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/ExpressionWithoutChildState;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public makeExpression()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/TerminalState;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

###### Class com.ctc.wstx.shaded.msv_core.reader.trex.typed.TypedElementState (com.ctc.wstx.shaded.msv_core.reader.trex.typed.TypedElementState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/typed/TypedElementState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ElementState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ElementState;-><init>()V

    return-void
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "http://www.sun.com/xml/msv/trex-type"

    const-string v2, "label"

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_11

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ElementState;->annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    return-object p1

    :cond_11
    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/typed/TypedElementPattern;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/reader/trex/NameClassAndExpressionState;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    invoke-direct {v1, v2, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/typed/TypedElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V

    return-object v1
.end method

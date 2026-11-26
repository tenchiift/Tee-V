###### Class com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompAttributeState (com.ctc.wstx.shaded.msv_core.reader.trex.ng.comp.CompAttributeState)
.class public Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/CompAttributeState;
.super Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/AttributeState;-><init>()V

    return-void
.end method


# virtual methods
.method public annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 5

    invoke-super {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/AttributeState;->annealExpression(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->startTag:Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;

    const-string v1, "http://relaxng.org/ns/compatibility/annotations/1.0"

    const-string v2, "defaultValue"

    invoke-virtual {v0, v1, v2}, Lcom/ctc/wstx/shaded/msv_core/util/StartTagInfo;->getAttribute(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    instance-of v1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/reader/State;->reader:Lcom/ctc/wstx/shaded/msv_core/reader/GrammarReader;

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;

    move-object v2, p1

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;

    invoke-virtual {v1, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/reader/trex/ng/comp/RELAXNGCompReader;->addDefaultValue(Lcom/ctc/wstx/shaded/msv_core/grammar/AttributeExp;Ljava/lang/String;)V

    :cond_1e
    return-object p1
.end method

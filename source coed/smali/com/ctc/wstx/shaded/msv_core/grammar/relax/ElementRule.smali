###### Class com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRule (com.ctc.wstx.shaded.msv_core.grammar.relax.ElementRule)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final attributeFreeContentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public final clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

.field protected parent:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    invoke-virtual {p1, p2, p3}, Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;->createSequence(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;->attributeFreeContentModel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public final getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;->clause:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/TagClause;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method

.method public getParent()Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRule;->parent:Lcom/ctc/wstx/shaded/msv_core/grammar/relax/ElementRules;

    return-object v0
.end method

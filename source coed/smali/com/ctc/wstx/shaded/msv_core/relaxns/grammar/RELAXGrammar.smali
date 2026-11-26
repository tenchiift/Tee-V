###### Class com.ctc.wstx.shaded.msv_core.relaxns.grammar.RELAXGrammar (com.ctc.wstx.shaded.msv_core.relaxns.grammar.RELAXGrammar)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv_core/grammar/Grammar;


# instance fields
.field public final moduleMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

.field public topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->moduleMap:Ljava/util/Map;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-void
.end method


# virtual methods
.method public getPool()Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->pool:Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;

    return-object v0
.end method

.method public getTopLevel()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/RELAXGrammar;->topLevel:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-object v0
.end method

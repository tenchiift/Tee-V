###### Class com.ctc.wstx.shaded.msv_core.grammar.relaxng.RELAXNGGrammar (com.ctc.wstx.shaded.msv_core.grammar.relaxng.RELAXNGGrammar)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public isAnnotationCompatible:Z

.field public isDefaultAttributeValueCompatible:Z

.field public isIDcompatible:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    return-void
.end method

.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ExpressionPool;Lcom/ctc/wstx/shaded/msv_core/grammar/trex/TREXGrammar;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isIDcompatible:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isDefaultAttributeValueCompatible:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/relaxng/RELAXNGGrammar;->isAnnotationCompatible:Z

    return-void
.end method

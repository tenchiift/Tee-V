###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.OptimizationTag (com.ctc.wstx.shaded.msv_core.verifier.regexp.OptimizationTag)
.class final Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;
.super Ljava/lang/Object;


# static fields
.field public static final STRING_NOTCOMPUTED:I = -0x1


# instance fields
.field attributePrunedExpression:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field final simpleElementTokenResidual:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field stringCareLevel:I

.field final transitions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/ctc/wstx/shaded/msv_core/util/StringPair;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->stringCareLevel:I

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->simpleElementTokenResidual:Ljava/util/Map;

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag;->transitions:Ljava/util/Map;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv_core.verifier.regexp.OptimizationTag.OwnerAndCont (com.ctc.wstx.shaded.msv_core.verifier.regexp.OptimizationTag$OwnerAndCont)
.class public final Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "OwnerAndCont"
.end annotation


# instance fields
.field final continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field final owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;->owner:Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/regexp/OptimizationTag$OwnerAndCont;->continuation:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method

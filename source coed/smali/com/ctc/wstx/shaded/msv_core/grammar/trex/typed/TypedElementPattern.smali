###### Class com.ctc.wstx.shaded.msv_core.grammar.trex.typed.TypedElementPattern (com.ctc.wstx.shaded.msv_core.grammar.trex.typed.TypedElementPattern)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/trex/typed/TypedElementPattern;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final label:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/typed/TypedElementPattern;->label:Ljava/lang/String;

    return-void
.end method

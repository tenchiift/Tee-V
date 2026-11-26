###### Class com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern (com.ctc.wstx.shaded.msv_core.grammar.trex.ElementPattern)
.class public Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/ElementExp;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Z)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-void
.end method


# virtual methods
.method public final getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/trex/ElementPattern;->nameClass:Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    return-object v0
.end method

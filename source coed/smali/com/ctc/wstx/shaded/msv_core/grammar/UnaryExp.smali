###### Class com.ctc.wstx.shaded.msv_core.grammar.UnaryExp (com.ctc.wstx.shaded.msv_core.grammar.UnaryExp)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public final calcHashCode()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    return v1

    :cond_10
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/UnaryExp;->exp:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_1a

    const/4 p1, 0x1

    return p1

    :cond_1a
    return v1
.end method

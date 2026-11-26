###### Class com.ctc.wstx.shaded.msv_core.grammar.BinaryExp (com.ctc.wstx.shaded.msv_core.grammar.BinaryExp)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;
.super Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field public final exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

.field public final exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 5

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    invoke-virtual {p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    invoke-direct {p0, v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;-><init>(I)V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    return-void
.end method


# virtual methods
.method public final calcHashCode()I
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public children()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->getChildren()[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    new-instance v1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;-><init>(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    return v2

    :cond_c
    check-cast p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne v0, v1, :cond_1c

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    if-ne p1, v0, :cond_1c

    const/4 p1, 0x1

    return p1

    :cond_1c
    return v2
.end method

.method public getChildren()[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 6

    const/4 v0, 0x1

    move-object v1, p0

    :goto_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-ne v2, v3, :cond_13

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    iget-object v1, v1, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_2

    :cond_13
    new-array v1, v0, [Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-object v2, p0

    :goto_16
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-ne v3, v4, :cond_2b

    add-int/lit8 v0, v0, -0x1

    check-cast v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    iget-object v3, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp2:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    aput-object v3, v1, v0

    iget-object v2, v2, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;->exp1:Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    goto :goto_16

    :cond_2b
    const/4 v0, 0x0

    aput-object v2, v1, v0

    return-object v1
.end method

###### Class com.ctc.wstx.shaded.msv_core.grammar.BinaryExp.AnonymousClass1 (com.ctc.wstx.shaded.msv_core.grammar.BinaryExp$1)
.class Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;",
        ">;"
    }
.end annotation


# instance fields
.field private idx:I

.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

.field final synthetic val$items:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->this$0:Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->val$items:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->idx:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->idx:I

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->val$items:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    array-length v1, v1

    if-eq v0, v1, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public next()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->val$items:[Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->idx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->idx:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/grammar/BinaryExp$1;->next()Lcom/ctc/wstx/shaded/msv_core/grammar/Expression;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

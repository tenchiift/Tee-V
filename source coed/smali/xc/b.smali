###### Class xc.b (xc.b)
.class public final Lxc/b;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:I

.field public final c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/Integer;",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;ILpc/p;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxc/b;->a:Ljava/lang/CharSequence;

    iput p2, p0, Lxc/b;->b:I

    iput-object p3, p0, Lxc/b;->c:Lpc/p;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Luc/f;",
            ">;"
        }
    .end annotation

    new-instance v0, Lxc/b$a;

    invoke-direct {v0, p0}, Lxc/b$a;-><init>(Lxc/b;)V

    return-object v0
.end method

###### Class xc.b.a (xc.b$a)
.class public final Lxc/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Luc/f;",
        ">;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:Luc/f;

.field public e:I

.field public final synthetic f:Lxc/b;


# direct methods
.method public constructor <init>(Lxc/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxc/b$a;->f:Lxc/b;

    const/4 v0, -0x1

    iput v0, p0, Lxc/b$a;->a:I

    iget-object p1, p1, Lxc/b;->a:Ljava/lang/CharSequence;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, v0, p1}, Luc/j;->q(III)I

    move-result p1

    iput p1, p0, Lxc/b$a;->b:I

    iput p1, p0, Lxc/b$a;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8

    iget v0, p0, Lxc/b$a;->c:I

    const/4 v1, 0x0

    if-gez v0, :cond_b

    iput v1, p0, Lxc/b$a;->a:I

    const/4 v0, 0x0

    iput-object v0, p0, Lxc/b$a;->d:Luc/f;

    return-void

    :cond_b
    iget-object v2, p0, Lxc/b$a;->f:Lxc/b;

    iget v3, v2, Lxc/b;->b:I

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-lez v3, :cond_1a

    iget v6, p0, Lxc/b$a;->e:I

    add-int/2addr v6, v5

    iput v6, p0, Lxc/b$a;->e:I

    if-ge v6, v3, :cond_22

    :cond_1a
    iget-object v3, v2, Lxc/b;->a:Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-le v0, v3, :cond_34

    :cond_22
    new-instance v0, Luc/f;

    iget v1, p0, Lxc/b$a;->b:I

    iget-object v2, v2, Lxc/b;->a:Ljava/lang/CharSequence;

    invoke-static {v2}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result v2

    invoke-direct {v0, v1, v2, v5}, Luc/d;-><init>(III)V

    iput-object v0, p0, Lxc/b$a;->d:Luc/f;

    iput v4, p0, Lxc/b$a;->c:I

    goto :goto_79

    :cond_34
    iget-object v0, v2, Lxc/b;->c:Lpc/p;

    iget-object v3, v2, Lxc/b;->a:Ljava/lang/CharSequence;

    iget v6, p0, Lxc/b$a;->c:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v3, v6}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    if-nez v0, :cond_58

    new-instance v0, Luc/f;

    iget v1, p0, Lxc/b$a;->b:I

    iget-object v2, v2, Lxc/b;->a:Ljava/lang/CharSequence;

    invoke-static {v2}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result v2

    invoke-direct {v0, v1, v2, v5}, Luc/d;-><init>(III)V

    iput-object v0, p0, Lxc/b$a;->d:Luc/f;

    iput v4, p0, Lxc/b$a;->c:I

    goto :goto_79

    :cond_58
    iget-object v2, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget v3, p0, Lxc/b$a;->b:I

    invoke-static {v3, v2}, Luc/j;->w(II)Luc/f;

    move-result-object v3

    iput-object v3, p0, Lxc/b$a;->d:Luc/f;

    add-int/2addr v2, v0

    iput v2, p0, Lxc/b$a;->b:I

    if-nez v0, :cond_76

    const/4 v1, 0x1

    :cond_76
    add-int/2addr v2, v1

    iput v2, p0, Lxc/b$a;->c:I

    :goto_79
    iput v5, p0, Lxc/b$a;->a:I

    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lxc/b$a;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lxc/b$a;->a()V

    :cond_8
    iget v0, p0, Lxc/b$a;->a:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_e

    return v1

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lxc/b$a;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_8

    invoke-virtual {p0}, Lxc/b$a;->a()V

    :cond_8
    iget v0, p0, Lxc/b$a;->a:I

    if-eqz v0, :cond_14

    iget-object v0, p0, Lxc/b$a;->d:Luc/f;

    const/4 v2, 0x0

    iput-object v2, p0, Lxc/b$a;->d:Luc/f;

    iput v1, p0, Lxc/b$a;->a:I

    return-object v0

    :cond_14
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

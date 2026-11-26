###### Class c5.l0 (c5.l0)
.class public final Lc5/l0;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/j1$a;


# instance fields
.field public final synthetic a:Lc5/m0;


# direct methods
.method public constructor <init>(Lc5/m0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/l0;->a:Lc5/m0;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lc5/l0;->a:Lc5/m0;

    iget-object v0, v0, Lc5/m0;->g:Ld7/k;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Ld7/k;->k(I)Z

    return-void
.end method

.method public final b(J)V
    .registers 6

    const-wide/16 v0, 0x7d0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_b

    iget-object p1, p0, Lc5/l0;->a:Lc5/m0;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lc5/m0;->G:Z

    :cond_b
    return-void
.end method

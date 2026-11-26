###### Class oh.e2 (oh.e2)
.class public final Loh/e2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/p1;


# direct methods
.method public constructor <init>(Loh/p1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/e2;->a:Loh/p1;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Loh/e2;->a:Loh/p1;

    iget-object v0, v0, Loh/p1;->V:Loh/p1$c;

    if-nez v0, :cond_7

    const/4 v0, 0x0

    :cond_7
    iget-object v0, v0, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v0}, Lmh/p;->k()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    sget-object v1, Lsc/d;->a:Lsc/d$a;

    invoke-static {v0, v1}, Ldc/s;->o0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    iget-object v0, v0, Ljh/j;->c:Lfg/c;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lfg/c;->g()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2f

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v2, 0x1

    xor-int/2addr v0, v2

    if-ne v0, v2, :cond_2f

    const/4 v1, 0x1

    :cond_2f
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

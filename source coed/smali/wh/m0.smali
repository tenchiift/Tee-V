###### Class wh.m0 (wh.m0)
.class public final synthetic Lwh/m0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/m0;->a:Ljava/lang/String;

    iput-object p2, p0, Lwh/m0;->b:Ljava/lang/String;

    iput-object p3, p0, Lwh/m0;->c:Lpc/a;

    iput-object p4, p0, Lwh/m0;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget-object v0, p0, Lwh/m0;->a:Ljava/lang/String;

    iget-object v1, p0, Lwh/m0;->b:Ljava/lang/String;

    iget-object v2, p0, Lwh/m0;->c:Lpc/a;

    iget-object v3, p0, Lwh/m0;->d:Lpc/a;

    check-cast p1, Lwh/t0;

    if-eqz p1, :cond_d5

    sget-object v3, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v3, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    invoke-static {}, Lwh/p0;->b()V

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lsh/s1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lsh/s1;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    iget-object p1, p1, Lwh/t0;->f:Ljava/lang/String;

    if-eqz p1, :cond_da

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    const-string v0, "type"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v4

    if-nez v4, :cond_45

    goto/16 :goto_da

    :cond_45
    const-string v0, "name"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "url"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v0, "login"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "pass"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v0, "token"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object p1, Log/a0;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_93

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_93

    goto :goto_cc

    :cond_93
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_97
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_cc

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/a0$a;

    iget-object v1, v0, Log/a0$a;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    iget-object v1, v0, Log/a0$a;->e:Ljava/lang/String;

    invoke-static {v1, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    iget-object v1, v0, Log/a0$a;->f:Ljava/lang/String;

    invoke-static {v1, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    iget-object v1, v0, Log/a0$a;->g:Ljava/lang/String;

    invoke-static {v1, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    invoke-static {v0, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_97

    goto :goto_da

    :cond_cc
    :goto_cc
    new-instance v1, Lwh/o0;

    invoke-direct/range {v1 .. v8}, Lwh/o0;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    goto :goto_da

    :cond_d5
    if-eqz v3, :cond_da

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_da
    :goto_da
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class wh.o0 (wh.o0)
.class public final synthetic Lwh/o0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Log/v;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/String;

.field public final synthetic g:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Log/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/o0;->a:Ljava/lang/String;

    iput-object p2, p0, Lwh/o0;->b:Ljava/lang/String;

    iput-object p3, p0, Lwh/o0;->c:Log/v;

    iput-object p4, p0, Lwh/o0;->d:Ljava/lang/String;

    iput-object p5, p0, Lwh/o0;->e:Ljava/lang/String;

    iput-object p6, p0, Lwh/o0;->f:Ljava/lang/String;

    iput-object p7, p0, Lwh/o0;->g:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Log/a0$a;

    iget-object v1, p0, Lwh/o0;->b:Ljava/lang/String;

    iget-object v2, p0, Lwh/o0;->c:Log/v;

    if-nez v1, :cond_c

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v1

    :cond_c
    iget-object v3, p0, Lwh/o0;->a:Ljava/lang/String;

    invoke-direct {v0, v3, v1, v2}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    iget-object v1, p0, Lwh/o0;->d:Ljava/lang/String;

    iput-object v1, v0, Log/a0$a;->e:Ljava/lang/String;

    iget-object v1, p0, Lwh/o0;->e:Ljava/lang/String;

    iput-object v1, v0, Log/a0$a;->f:Ljava/lang/String;

    iget-object v1, p0, Lwh/o0;->f:Ljava/lang/String;

    iput-object v1, v0, Log/a0$a;->g:Ljava/lang/String;

    iget-object v1, p0, Lwh/o0;->g:Ljava/lang/String;

    iput-object v1, v0, Log/a0$a;->h:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, v0, Log/a0$a;->k:Z

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {v0}, Log/a0;->m(Log/a0$a;)V

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v3, v4, v0, v5}, Lah/i0;->m(Lah/i0;Lhh/a0;Log/a0$a;I)Z

    move-result v3

    if-eqz v3, :cond_57

    sget-object v3, Lah/e2;->h:Lah/d5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljh/c;

    invoke-direct {v4, v0, v1}, Ljh/c;-><init>(Log/a0$a;Z)V

    new-instance v0, Lah/b5;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v3, v4}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_57
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

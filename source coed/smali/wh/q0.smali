###### Class wh.q0 (wh.q0)
.class public final Lwh/q0;
.super Ljava/lang/Object;

# interfaces
.implements Lah/d1$a;


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f()V
    .registers 1

    return-void
.end method

.method public final g()V
    .registers 1

    return-void
.end method

.method public final h()V
    .registers 1

    return-void
.end method

.method public final i()V
    .registers 1

    return-void
.end method

.method public final j()V
    .registers 1

    return-void
.end method

.method public final k(Lng/h;)V
    .registers 2

    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    sget-object v0, Lwh/a;->a:Lwh/t0;

    sget-object v0, Lwh/a;->a:Lwh/t0;

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Lah/m0;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    if-nez p2, :cond_11

    return-void

    :cond_11
    new-instance v1, Lwh/m0;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p2, v0, v2}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {p1, p2, v1}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    return-void
.end method

.method public final m()V
    .registers 1

    return-void
.end method

.method public final n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    return-void
.end method

.method public final o()V
    .registers 1

    return-void
.end method

.method public final p()V
    .registers 1

    return-void
.end method

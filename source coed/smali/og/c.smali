###### Class og.c (og.c)
.class public final Log/c;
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
    .registers 3

    sget-object v0, Log/e;->a:Lid/i;

    sget-object v0, Lkg/g3;->C:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_15

    sget-object v0, Lkg/g3;->D:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    return-void

    :cond_15
    :goto_15
    invoke-static {}, Log/e;->f()V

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
    .registers 11

    sget-object v0, Log/e;->a:Lid/i;

    invoke-static {}, Log/e;->d()Z

    move-result v0

    if-eqz v0, :cond_8d

    sget-object v0, Lkg/g3;->F:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_8d

    sget v0, Ljg/a;->b:I

    const/16 v1, 0x80

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_8d

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const-string v2, "135"

    invoke-static {v1, v2}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    cmp-long v9, v3, v6

    if-nez v9, :cond_31

    goto :goto_32

    :cond_31
    move-object v5, v8

    :goto_32
    if-eqz v5, :cond_60

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Log/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_60
    invoke-static {v1, v2}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    cmp-long v4, v1, v6

    if-eqz v4, :cond_6d

    move-object v8, v3

    :cond_6d
    if-eqz v8, :cond_8d

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-static {v1, v2}, Ld2/e;->a(J)Landroid/net/Uri;

    move-result-object v4

    invoke-static {v3, v4}, Log/e;->b(Lstudio/scillarium/ottnavigator/b;Landroid/net/Uri;)V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    new-instance v5, Log/b;

    invoke-direct {v5, v4, v3, v1, v2}, Log/b;-><init>(Ljava/util/HashSet;Lstudio/scillarium/ottnavigator/b;J)V

    invoke-static {v0, v5}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_8d
    return-void
.end method

.method public final g()V
    .registers 1

    return-void
.end method

.method public final h()V
    .registers 10

    sget-object v0, Log/e;->a:Lid/i;

    invoke-static {}, Log/e;->d()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const-string v1, "123"

    invoke-static {v0, v1}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    cmp-long v8, v2, v5

    if-nez v8, :cond_22

    goto :goto_23

    :cond_22
    move-object v4, v7

    :goto_23
    if-eqz v4, :cond_32

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Log/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    sget-object v1, Lkg/g3;->H:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_b4

    const-string v1, "132"

    invoke-static {v0, v1}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    cmp-long v8, v2, v5

    if-nez v8, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object v4, v7

    :goto_4b
    const-string v2, " \u2014 "

    if-eqz v4, :cond_79

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f1300be

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Log/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_79
    const-string v1, "133"

    invoke-static {v0, v1}, Lah/p2;->h(Lah/p2;Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    cmp-long v8, v3, v5

    if-nez v8, :cond_88

    move-object v7, v0

    :cond_88
    if-eqz v7, :cond_b4

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v0

    const v3, 0x7f1300ad

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Log/e;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b4
    invoke-static {}, Log/e;->f()V

    return-void
.end method

.method public final i()V
    .registers 1

    return-void
.end method

.method public final j()V
    .registers 2

    sget-object v0, Log/e;->a:Lid/i;

    invoke-static {}, Log/e;->f()V

    return-void
.end method

.method public final k(Lng/h;)V
    .registers 3

    if-nez p1, :cond_18

    sget-object p1, Log/e;->a:Lid/i;

    sget-object p1, Lkg/g3;->C:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_15

    sget-object p1, Lkg/g3;->D:Lkg/g3;

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_18

    :cond_15
    invoke-static {}, Log/e;->f()V

    :cond_18
    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public final synthetic m()V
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

###### Class og.b (og.b)
.class public final synthetic Log/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/util/HashSet;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/b;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Ljava/util/HashSet;Lstudio/scillarium/ottnavigator/b;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/b;->a:Ljava/util/HashSet;

    iput-object p2, p0, Log/b;->b:Lstudio/scillarium/ottnavigator/b;

    iput-wide p3, p0, Log/b;->c:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0}, Lah/d5;->s()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0}, Lah/d5;->t()Ljava/util/List;

    move-result-object v5

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v1, Log/d;

    iget-object v3, p0, Log/b;->a:Ljava/util/HashSet;

    iget-object v4, p0, Log/b;->b:Lstudio/scillarium/ottnavigator/b;

    iget-wide v6, p0, Log/b;->c:J

    invoke-direct/range {v1 .. v7}, Log/d;-><init>(Ljava/util/ArrayList;Ljava/util/HashSet;Lstudio/scillarium/ottnavigator/b;Ljava/util/List;J)V

    const-wide/16 v2, 0x0

    cmp-long v0, v8, v2

    if-gtz v0, :cond_37

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_42

    :cond_37
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_42
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

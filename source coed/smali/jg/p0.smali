###### Class jg.p0 (jg.p0)
.class public final synthetic Ljg/p0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Ljg/p0;->a:I

    iput-object p2, p0, Ljg/p0;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/p0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ljg/p0;->a:I

    const/4 v1, 0x2

    iget-object v2, p0, Ljg/p0;->c:Ljava/lang/Object;

    iget-object v3, p0, Ljg/p0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_128

    check-cast v3, Log/a0$a;

    check-cast v2, Lsh/g2;

    sget-object v0, Lkg/f3;->e:Lcg/z;

    iget v1, v3, Log/a0$a;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object v0, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    iget-object v0, v2, Lsh/g2;->b:Lpc/a;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_2a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2d
    check-cast v3, Llh/v;

    check-cast v2, Lsh/q1;

    new-instance v0, Lsh/x0;

    invoke-direct {v0, v2, v1}, Lsh/x0;-><init>(Lsh/q1;I)V

    invoke-virtual {v3, v0}, Llh/v;->e(Lsh/x0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3c
    check-cast v3, Loh/p1$c;

    check-cast v2, Ljh/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v4, Loh/p1$c$d;

    invoke-direct {v4, v3, v2}, Loh/p1$c$d;-><init>(Loh/p1$c;Ljh/j;)V

    const-wide/16 v2, 0x0

    cmp-long v5, v0, v2

    if-gtz v5, :cond_62

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6d

    :cond_62
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_6d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_70
    check-cast v3, Lng/e;

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v3}, Lng/e;->u()Z

    move-result v0

    if-eqz v0, :cond_86

    new-instance v0, Lah/r2;

    const/16 v4, 0x8

    invoke-direct {v0, v3, v4}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x1

    invoke-static {v2, v1, v3, v0}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_b6

    :cond_86
    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v1, v0, Lah/m1;->j:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_95

    goto :goto_b6

    :cond_95
    const-string v1, "p_k"

    invoke-virtual {v3, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a0

    iput-object v2, v0, Lah/m1;->j:Ljava/lang/Boolean;

    goto :goto_a3

    :cond_a0
    const/4 v1, 0x0

    iput-object v1, v0, Lah/m1;->j:Ljava/lang/Boolean;

    :goto_a3
    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    :goto_b6
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b9
    check-cast v3, Loh/b0;

    check-cast v2, Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v0, "/folded"

    const v1, 0x7f1300ca

    invoke-static {v1, v0}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x5

    invoke-static {v1, v4}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_df
    :goto_df
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/c;

    invoke-virtual {v6}, Lng/c;->p()Lah/r;

    move-result-object v6

    iget-object v6, v6, Lah/r;->g:Ljava/lang/String;

    if-eqz v6, :cond_df

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_df

    :cond_f8
    new-instance v1, Loh/d0;

    invoke-direct {v1, v3}, Loh/d0;-><init>(Loh/b0;)V

    invoke-static {v4, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v3, v2, v0, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_107
    check-cast v3, Lnh/a0$a;

    check-cast v2, Lnh/y;

    invoke-static {v3, v2}, Lnh/a0;->a(Lnh/a0$a;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_111
    check-cast v3, Lpc/l;

    check-cast v2, Lng/c;

    invoke-interface {v3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11b
    check-cast v3, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/StudioActivity;->v(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_128
    .packed-switch 0x0
        :pswitch_11b
        :pswitch_111
        :pswitch_107
        :pswitch_b9
        :pswitch_70
        :pswitch_3c
        :pswitch_2d
    .end packed-switch
.end method

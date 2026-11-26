###### Class jg.w (jg.w)
.class public final synthetic Ljg/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ljg/w;->a:I

    iput-object p1, p0, Ljg/w;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Ljg/w;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_1ac

    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    :pswitch_f
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/util/Map;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1a
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_29

    move-object v2, p1

    :cond_29
    invoke-virtual {v2, v1}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2f
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    check-cast p1, Ljava/util/Map;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/16 v4, 0x0

    if-nez p1, :cond_68

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Lqh/a$e;

    invoke-direct {p1, v0}, Lqh/a$e;-><init>(Lqh/a;)V

    cmp-long v0, v1, v4

    if-gtz v0, :cond_59

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_64

    :cond_59
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_64
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_173

    :cond_68
    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    const-wide v7, 0x78c100000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9d

    const-wide v8, 0x78c800000000L

    invoke-static {v8, v9, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {p1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v9, Lah/g;

    const/4 v10, 0x4

    invoke-direct {v9, v10, v7, v8}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v9}, Lah/d1;->b(Lpc/l;)V

    :cond_9d
    const-wide v7, 0x78ce00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_171

    invoke-static {v7}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v7

    if-nez v7, :cond_e2

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Lqh/a$f;

    invoke-direct {p1, v0}, Lqh/a$f;-><init>(Lqh/a;)V

    cmp-long v0, v1, v4

    if-gtz v0, :cond_d3

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_de

    :cond_d3
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_de
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_173

    :cond_e2
    new-instance v8, Log/a0$a;

    iget-object v9, v7, Log/v;->a:Ljava/lang/String;

    invoke-virtual {v7}, Log/v;->b()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10, v7}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    const/16 v9, 0xe

    invoke-static {v8, v2, v2, v9}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v8, Log/a0$a;->d:Ljava/lang/String;

    const-wide v9, 0x78d400000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v8, Log/a0$a;->e:Ljava/lang/String;

    const-wide v9, 0x78d900000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v8, Log/a0$a;->f:Ljava/lang/String;

    const-wide v9, 0x78e000000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v8, Log/a0$a;->g:Ljava/lang/String;

    const-wide v9, 0x78e600000000L

    invoke-static {v9, v10, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->h:Ljava/lang/String;

    iput-boolean v1, v8, Log/a0$a;->k:Z

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Lqh/a$g;

    invoke-direct {p1, v8, v7, v0}, Lqh/a$g;-><init>(Log/a0$a;Log/v;Lqh/a;)V

    cmp-long v0, v1, v4

    if-gtz v0, :cond_166

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_171

    :cond_166
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_171
    :goto_171
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_173
    return-object p1

    :pswitch_174
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    check-cast p1, Lsh/h$c;

    iget-boolean v0, v0, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_182
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    check-cast p1, Ljava/lang/String;

    new-instance v2, Lsh/x;

    invoke-direct {v2, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v3, Lkg/q0;

    invoke-direct {v3, v0, p1, v2, v1}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_198
    iget-object v0, p0, Ljg/w;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    const/4 v1, 0x0

    const/4 v3, 0x7

    invoke-static {v0, v1, v1, v3}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    new-instance v0, Lsh/g2;

    invoke-direct {v0, p1, v2}, Lsh/g2;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_1ac
    .packed-switch 0x0
        :pswitch_198
        :pswitch_182
        :pswitch_174
        :pswitch_2f
        :pswitch_1a
        :pswitch_f
    .end packed-switch
.end method

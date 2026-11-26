###### Class nh.k (nh.k)
.class public final synthetic Lnh/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lnh/k;->a:I

    iput-object p1, p0, Lnh/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lnh/k;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, -0x1

    packed-switch v0, :pswitch_data_ee

    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lxg/c;

    check-cast p1, Ljava/util/List;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lxg/c$c;

    invoke-direct {v3, p1, v0}, Lxg/c$c;-><init>(Ljava/util/List;Lxg/c;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v1, v4

    if-gtz p1, :cond_2f

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3a

    :cond_2f
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3d
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lah/m2;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    invoke-virtual {v0}, Lah/m2;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_52
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/io/Reader;

    new-instance v1, Lvg/a1$a;

    invoke-direct {v1}, Lvg/a1$a;-><init>()V

    iput-object v1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    sget-object v1, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object p1

    :try_start_65
    new-instance v1, Lag/j;

    const/4 v2, 0x5

    invoke-direct {v1, v2, p1, v0}, Lag/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_70
    .catchall {:try_start_65 .. :try_end_70} :catchall_76

    invoke-virtual {p1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_76
    move-exception v0

    :try_start_77
    throw v0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_78

    :catchall_78
    move-exception v1

    invoke-static {p1, v0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1

    :pswitch_7d
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x3d9c00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v4, v0, Lkotlin/jvm/internal/y;->a:I

    const/4 v5, 0x0

    if-lez v4, :cond_a7

    const-wide v6, 0x3d9e00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_a7

    iget p1, v0, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr p1, v3

    iput p1, v0, Lkotlin/jvm/internal/y;->a:I

    goto :goto_a8

    :cond_a7
    const/4 v2, 0x0

    :goto_a8
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_ad
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lth/m;

    iget-object v0, v0, Lth/m;->b:Lth/o;

    invoke-virtual {v0, p1}, Lth/o;->b(Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_bd
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    check-cast p1, Lng/e;

    sget-object v2, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v0, p1, v1}, Lvh/h0;->i(Landroid/app/Activity;Lng/e;Lng/c;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_cb
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    new-instance v1, Lxg/b;

    invoke-direct {v1, p1}, Lxg/b;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lnh/u;->x:Lxg/b;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_dd
    iget-object v0, p0, Lnh/k;->b:Ljava/lang/Object;

    check-cast v0, Lnh/l;

    check-cast p1, Lng/e;

    sget-object v2, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v0, p1, v1}, Lvh/h0;->i(Landroid/app/Activity;Lng/e;Lng/c;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_ee
    .packed-switch 0x0
        :pswitch_dd
        :pswitch_cb
        :pswitch_bd
        :pswitch_ad
        :pswitch_7d
        :pswitch_52
        :pswitch_3d
    .end packed-switch
.end method

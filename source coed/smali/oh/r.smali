###### Class oh.r (oh.r)
.class public final synthetic Loh/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lng/e;Lpc/a;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Loh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/r;->b:Ljava/lang/Object;

    iput-object p2, p0, Loh/r;->d:Ljava/lang/Object;

    iput-object p3, p0, Loh/r;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/app/Activity;Lpc/a;Lpc/a;)V
    .registers 5

    const/4 v0, 0x3

    iput v0, p0, Loh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Loh/r;->c:Ljava/lang/Object;

    iput-object p1, p0, Loh/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/r;->d:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Loh/r;->a:I

    iput-object p1, p0, Loh/r;->d:Ljava/lang/Object;

    iput-object p2, p0, Loh/r;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/r;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljh/j;Lpc/a;Landroid/app/Activity;)V
    .registers 5

    const/4 v0, 0x2

    iput v0, p0, Loh/r;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/r;->d:Ljava/lang/Object;

    iput-object p2, p0, Loh/r;->c:Ljava/lang/Object;

    iput-object p3, p0, Loh/r;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Loh/r;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-object v4, p0, Loh/r;->c:Ljava/lang/Object;

    iget-object v5, p0, Loh/r;->b:Ljava/lang/Object;

    iget-object v6, p0, Loh/r;->d:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_15e

    move-object v8, v6

    check-cast v8, Ljava/lang/String;

    move-object v9, v5

    check-cast v9, Ljava/lang/String;

    move-object v10, v4

    check-cast v10, Lpc/l;

    new-instance v7, Lkg/b0;

    const/4 v11, 0x7

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v12}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    invoke-static {v7}, Lwh/a;->c(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_24
    check-cast v6, Ljava/util/List;

    check-cast v5, Lsh/x;

    check-cast v4, Lkg/k;

    new-instance v1, Lkotlin/jvm/internal/y;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_35
    :goto_35
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/o;

    iget-object v7, v0, Lcc/o;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v0, v0, Lcc/o;->b:Ljava/lang/Object;

    check-cast v0, Landroid/net/Uri;

    :try_start_49
    iget-object v8, v4, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v8, v0, v7}, Lvh/y;->d(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_35

    iget v0, v1, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr v0, v3

    iput v0, v1, Lkotlin/jvm/internal/y;->a:I
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_56} :catch_57

    goto :goto_35

    :catch_57
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_35

    :cond_5c
    invoke-virtual {v5}, Lsh/x;->b()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v4, Lkg/k;->a:Landroid/app/Activity;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    if-eqz v0, :cond_73

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_73
    new-instance v0, Lvh/v;

    invoke-direct {v0, v2, v1, v4}, Lvh/v;-><init>(Ljava/lang/ref/WeakReference;Lkotlin/jvm/internal/y;Lkg/k;)V

    const-wide/16 v1, 0x0

    cmp-long v3, v5, v1

    if-gtz v3, :cond_8a

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_95

    :cond_8a
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_95
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_98
    check-cast v4, Lpc/a;

    check-cast v5, Landroid/app/Activity;

    check-cast v6, Lpc/a;

    if-eqz v4, :cond_a3

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_a3
    new-instance v0, Lsh/w;

    new-instance v3, Lth/b;

    new-instance v4, Lah/w0;

    const/4 v7, 0x5

    invoke-direct {v4, v7, v5, v6}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v3, v5, v4}, Lth/b;-><init>(Landroid/app/Activity;Lah/w0;)V

    new-instance v4, Llh/o;

    invoke-direct {v4, v5, v1}, Llh/o;-><init>(Ljava/lang/Object;I)V

    const/4 v1, 0x4

    invoke-direct {v0, v3, v4, v2, v1}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v5}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_bf
    check-cast v6, Ljh/j;

    check-cast v4, Lpc/a;

    move-object v2, v5

    check-cast v2, Landroid/app/Activity;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v6, v3}, Lah/d5;->x(Ljh/j;Z)V

    if-eqz v4, :cond_d5

    invoke-interface {v4}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_d5
    new-instance v1, Loh/n1;

    move-object v5, v4

    move-object v4, v6

    const/4 v6, 0x0

    const/16 v7, 0x32

    const/4 v3, 0x0

    invoke-direct/range {v1 .. v7}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e3
    check-cast v5, Landroid/app/Activity;

    check-cast v6, Lng/e;

    check-cast v4, Lpc/a;

    new-instance v0, Lkg/h0;

    invoke-direct {v0, v6, v5, v4, v3}, Lkg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v4, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v4, v3}, Lkg/g3;->l(Z)Z

    move-result v4

    if-eqz v4, :cond_123

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v4

    if-eqz v4, :cond_123

    sget-object v4, Lah/x3;->a:Lcc/n;

    invoke-static {v1}, Lah/x3;->c(I)Z

    move-result v4

    if-eqz v4, :cond_123

    sget-boolean v4, Lvh/m1;->a:Z

    const v4, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v2, Lng/a;

    invoke-direct {v2, v0, v3}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v5, v1, v3, v2}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_126

    :cond_123
    invoke-virtual {v0}, Lkg/h0;->invoke()Ljava/lang/Object;

    :goto_126
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_129
    check-cast v6, Lng/c;

    check-cast v5, Landroid/app/Activity;

    check-cast v4, Lpc/a;

    new-instance v0, Lsh/a3;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f130136

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x720000000000L

    sget-object v10, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0xe

    invoke-direct {v0, v7, v8, v2, v9}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v7, v6, Lng/c;->b:Ljava/lang/String;

    invoke-static {v0, v7, v1}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    new-instance v1, Lah/n2;

    invoke-direct {v1, v3, v6, v4}, Lah/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v5, v2, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_15e
    .packed-switch 0x0
        :pswitch_129
        :pswitch_e3
        :pswitch_bf
        :pswitch_98
        :pswitch_24
    .end packed-switch
.end method

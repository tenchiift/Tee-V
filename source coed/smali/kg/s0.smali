###### Class kg.s0 (kg.s0)
.class public final synthetic Lkg/s0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/s0;->a:I

    iput-object p1, p0, Lkg/s0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/s0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/s0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 17

    move-object/from16 v0, p0

    iget v1, v0, Lkg/s0;->a:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x3

    iget-object v8, v0, Lkg/s0;->d:Ljava/lang/Object;

    iget-object v9, v0, Lkg/s0;->c:Ljava/lang/Object;

    iget-object v10, v0, Lkg/s0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_158

    check-cast v10, Ljava/lang/String;

    check-cast v9, Ljava/lang/String;

    check-cast v8, Lpc/l;

    sget-object v1, Lvh/b0;->a:Lcc/n;

    invoke-static {}, Lvh/k;->f()Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x26200000000L

    sget-object v11, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1}, Lvh/b0;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lzf/a;

    const-wide v12, 0x27000000000L

    invoke-static {v12, v13, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v12, 0x27800000000L

    invoke-static {v12, v13, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x27e00000000L

    invoke-static {v13, v14, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcc/j;

    invoke-direct {v14, v13, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x2

    const/4 v15, 0x1

    const-wide v6, 0x28400000000L

    invoke-static {v6, v7, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v6, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x28900000000L

    invoke-static {v9, v10, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcc/j;

    invoke-direct {v9, v6, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v5, [Lcc/j;

    aput-object v14, v1, v4

    aput-object v7, v1, v15

    aput-object v9, v1, v13

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v2, v3, v12, v1, v15}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Z)V

    new-instance v1, Llh/s;

    invoke-direct {v1, v8, v13}, Llh/s;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_85
    move-object v3, v10

    check-cast v3, Lsh/k3;

    move-object v5, v9

    check-cast v5, Lng/c;

    move-object v7, v8

    check-cast v7, Lng/e;

    iget-object v1, v3, Lsh/k3;->b:Lsh/p3;

    invoke-virtual {v1}, Lsh/p3;->d()Ljava/util/ArrayList;

    move-result-object v1

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/16 v6, 0x3e

    invoke-static {v2, v5, v4, v6}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v6

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v2, Lsh/k3$g;

    move-object v4, v1

    invoke-direct/range {v2 .. v7}, Lsh/k3$g;-><init>(Lsh/k3;Ljava/util/ArrayList;Lng/c;Ljava/util/List;Lng/e;)V

    const-wide/16 v3, 0x0

    cmp-long v1, v8, v3

    if-gtz v1, :cond_c4

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_cf

    :cond_c4
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_cf
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d2
    check-cast v10, Lpc/a;

    check-cast v9, Landroid/app/Activity;

    check-cast v8, Lpc/a;

    if-eqz v10, :cond_dd

    invoke-interface {v10}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_dd
    new-instance v1, Lsh/w;

    new-instance v4, Lth/p;

    new-instance v6, Lkg/k1;

    invoke-direct {v6, v5, v9, v8}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v4, v9, v6}, Lth/p;-><init>(Landroid/app/Activity;Lpc/a;)V

    new-instance v5, Llh/k;

    const/4 v13, 0x2

    invoke-direct {v5, v9, v13}, Llh/k;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v1, v4, v5, v3, v2}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v1, v9}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_f8
    check-cast v10, Log/a0$a;

    check-cast v9, Loh/b0;

    check-cast v8, Landroid/app/Activity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget v4, v10, Log/a0$a;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lah/s4;

    invoke-direct {v5, v1, v2}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v4, v5}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1300cb

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v10, Log/a0$a;->d:Ljava/lang/String;

    const-string v4, "/"

    invoke-static {v2, v4, v3}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lgh/m;

    const/4 v15, 0x1

    invoke-direct {v3, v15}, Lgh/m;-><init>(I)V

    invoke-static {v1, v3}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v9, v8, v2, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_13d
    check-cast v10, Lng/c;

    check-cast v9, Landroid/app/Activity;

    check-cast v8, Lpc/a;

    invoke-static {v10, v9, v8}, Loh/u;->e(Lng/c;Landroid/app/Activity;Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_149
    check-cast v10, Lkg/k;

    check-cast v9, Lkg/z0;

    check-cast v8, Lkg/z0;

    const/16 v1, 0x8

    invoke-static {v10, v9, v8, v3, v1}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_158
    .packed-switch 0x0
        :pswitch_149
        :pswitch_13d
        :pswitch_f8
        :pswitch_d2
        :pswitch_85
    .end packed-switch
.end method

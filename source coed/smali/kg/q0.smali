###### Class kg.q0 (kg.q0)
.class public final synthetic Lkg/q0;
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

    iput p4, p0, Lkg/q0;->a:I

    iput-object p1, p0, Lkg/q0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/q0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/q0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    iget v1, v0, Lkg/q0;->a:I

    const/16 v2, 0x8

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    iget-object v7, v0, Lkg/q0;->d:Ljava/lang/Object;

    iget-object v8, v0, Lkg/q0;->c:Ljava/lang/Object;

    iget-object v9, v0, Lkg/q0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_124

    check-cast v9, Landroid/util/JsonReader;

    check-cast v8, Lng/e;

    check-cast v7, Ljava/util/ArrayList;

    new-instance v1, Lfg/c;

    invoke-direct {v1}, Lfg/c;-><init>()V

    iget-object v2, v8, Lng/e;->a:Ljava/lang/String;

    iput-object v2, v1, Lfg/c;->i:Ljava/lang/String;

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lgh/g;

    const/4 v5, 0x2

    invoke-direct {v2, v5, v1, v9}, Lgh/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v9, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-wide v8, v1, Lfg/c;->g:J

    cmp-long v2, v8, v3

    if-lez v2, :cond_42

    iget-wide v2, v1, Lfg/c;->h:J

    cmp-long v4, v2, v8

    if-lez v4, :cond_42

    iget-object v2, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_42

    move-object v6, v1

    :cond_42
    if-eqz v6, :cond_47

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_47
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_4a
    check-cast v9, Lsh/o0;

    move-object v13, v8

    check-cast v13, Lng/e;

    check-cast v7, Lng/c;

    iget-object v1, v9, Lsh/o0;->a:Lnh/u;

    iget-object v2, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    invoke-virtual {v2, v5}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object v10, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v7, :cond_60

    iget-object v7, v13, Lng/e;->f:Lng/c;

    :cond_60
    new-instance v14, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v7, :cond_67

    iget-object v6, v7, Lng/c;->c:Ljava/lang/String;

    goto :goto_6d

    :cond_67
    iget-object v1, v13, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_6d

    iget-object v6, v1, Lng/c;->c:Ljava/lang/String;

    :cond_6d
    :goto_6d
    iget-object v1, v13, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v14, v6, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v18, 0x0

    const/16 v19, 0x70

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_81
    check-cast v9, Log/a0$a;

    check-cast v8, Landroid/app/Activity;

    check-cast v7, Loh/h3;

    iget-boolean v1, v9, Log/a0$a;->k:Z

    const/4 v3, 0x6

    if-eqz v1, :cond_95

    new-instance v1, Lig/a;

    invoke-direct {v1, v3, v9, v7}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    goto :goto_a4

    :cond_95
    iput-boolean v5, v9, Log/a0$a;->k:Z

    new-instance v1, Lsh/a;

    new-instance v4, Ldh/h;

    invoke-direct {v4, v7, v2}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v1, v9, v6, v4, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v1, v8}, Lsh/a;->m(Landroid/app/Activity;)V

    :goto_a4
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_a7
    move-object v3, v9

    check-cast v3, Landroid/app/Activity;

    move-object v4, v8

    check-cast v4, Lng/c;

    check-cast v7, Loh/b0;

    new-instance v2, Loh/n1;

    new-instance v6, Log/h0;

    invoke-direct {v6, v5, v7, v3}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x0

    const/16 v8, 0x24

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v8}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_c0
    check-cast v9, Landroid/app/Activity;

    check-cast v8, Ljava/lang/String;

    check-cast v7, Lsh/x;

    new-instance v1, Lh3/g$a;

    invoke-direct {v1, v9}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iput-object v2, v1, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v1, v5, v5}, Lh3/g$a;->c(II)V

    const/4 v2, 0x4

    iput v2, v1, Lh3/g$a;->v:I

    iput v2, v1, Lh3/g$a;->w:I

    invoke-virtual {v1}, Lh3/g$a;->a()Lh3/g;

    move-result-object v1

    new-instance v2, Lkg/z2$a;

    invoke-direct {v2, v9, v1, v6}, Lkg/z2$a;-><init>(Landroid/app/Activity;Lh3/g;Lgc/d;)V

    sget-object v1, Lgc/g;->a:Lgc/g;

    invoke-static {v1, v2}, Lzc/f;->c(Lgc/f;Lpc/p;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lh3/h;

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v2, Lkg/z2$b;

    invoke-direct {v2, v7, v1, v9, v8}, Lkg/z2$b;-><init>(Lsh/x;Lh3/h;Landroid/app/Activity;Ljava/lang/String;)V

    cmp-long v1, v5, v3

    if-gtz v1, :cond_10a

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_115

    :cond_10a
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_115
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_118
    check-cast v9, Lkg/k;

    check-cast v8, Lkg/z0;

    check-cast v7, Lkg/z0;

    invoke-static {v9, v8, v7, v6, v2}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_124
    .packed-switch 0x0
        :pswitch_118
        :pswitch_c0
        :pswitch_a7
        :pswitch_81
        :pswitch_4a
    .end packed-switch
.end method

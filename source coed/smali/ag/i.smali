###### Class ag.i (ag.i)
.class public final synthetic Lag/i;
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

    iput p4, p0, Lag/i;->a:I

    iput-object p1, p0, Lag/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lag/i;->c:Ljava/lang/Object;

    iput-object p3, p0, Lag/i;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 27

    move-object/from16 v1, p0

    iget v0, v1, Lag/i;->a:I

    const/4 v2, 0x4

    const/4 v3, -0x1

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x0

    packed-switch v0, :pswitch_data_290

    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Lwh/e;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    new-instance v4, Lsh/a3;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1303e5

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v10, 0x8aa00000000L

    sget-object v6, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v10, v11, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v6, 0x6

    invoke-direct {v4, v5, v7, v9, v6}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v5, v0, Lwh/e;->a:Landroid/app/Activity;

    new-instance v6, Lah/a1;

    const/16 v7, 0xe

    invoke-direct {v6, v0, v7}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    new-instance v7, Lkg/m1;

    invoke-direct {v7, v0, v2, v3, v8}, Lkg/m1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v5, v6, v7}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4c
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Lcg/w;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    new-instance v4, Lch/o;

    invoke-direct {v4}, Lch/o;-><init>()V

    new-instance v5, Lvh/t0;

    invoke-direct {v5, v0, v2, v3}, Lvh/t0;-><init>(Lcg/w;Ljava/lang/String;Lpc/a;)V

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x83ac00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x83af00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lch/g;

    invoke-direct {v2, v5, v7}, Lch/g;-><init>(Ljava/lang/Object;I)V

    sget-object v3, Ldc/v;->a:Ldc/v;

    invoke-virtual {v4, v0, v3, v2}, Lch/o;->c(Ljava/lang/String;Ljava/util/Map;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_82
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/JsonReader;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Lhh/n;

    new-instance v6, Lfg/c;

    invoke-direct {v6}, Lfg/c;-><init>()V

    sget-object v7, Lag/k;->a:Lcc/n;

    new-instance v7, Lag/j;

    invoke-direct {v7, v6, v0}, Lag/j;-><init>(Lfg/c;Landroid/util/JsonReader;)V

    invoke-static {v0, v7}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v0, v6, Lfg/c;->i:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    if-eqz v0, :cond_de

    iget-wide v7, v6, Lfg/c;->g:J

    cmp-long v2, v7, v4

    if-lez v2, :cond_de

    iget-wide v4, v6, Lfg/c;->h:J

    cmp-long v2, v4, v7

    if-lez v2, :cond_de

    iget-object v2, v6, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_de

    iget-object v2, v0, Lng/e;->a:Ljava/lang/String;

    iput-object v2, v6, Lfg/c;->i:Ljava/lang/String;

    monitor-enter v3

    :try_start_c0
    iget-object v2, v3, Lhh/n;->c:Lng/e;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d5

    invoke-virtual {v3}, Lhh/n;->b()V

    iget-object v2, v3, Lhh/n;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iput-object v0, v3, Lhh/n;->c:Lng/e;

    goto :goto_d5

    :catchall_d3
    move-exception v0

    goto :goto_dc

    :cond_d5
    :goto_d5
    iget-object v0, v3, Lhh/n;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_da
    .catchall {:try_start_c0 .. :try_end_da} :catchall_d3

    monitor-exit v3

    goto :goto_de

    :goto_dc
    :try_start_dc
    monitor-exit v3
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_d3

    throw v0

    :cond_de
    :goto_de
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e1
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Lsh/a3;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    iget-object v4, v0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v4, :cond_f2

    move-object v4, v9

    :cond_f2
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Lsh/a3;->o(Landroid/content/Context;)V

    iget-object v0, v0, Lsh/a3;->m:Landroid/view/View;

    if-nez v0, :cond_fd

    goto :goto_fe

    :cond_fd
    move-object v9, v0

    :goto_fe
    invoke-virtual {v9}, Landroid/view/View;->requestFocus()Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_104
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Lpg/m;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v6, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v6, Lc5/n1;

    iget-object v7, v0, Log/i0;->a:Lnh/u;

    iget-wide v8, v7, Lnh/u;->f:J

    invoke-virtual {v7, v8, v9}, Lnh/u;->d(J)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_11d

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_149

    :cond_11d
    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v3, Lpg/m$d;

    invoke-direct {v3, v0, v7, v2, v6}, Lpg/m$d;-><init>(Lpg/m;Ljava/lang/String;Ljava/lang/String;Lc5/n1;)V

    cmp-long v0, v8, v4

    if-gtz v0, :cond_13c

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_147

    :cond_13c
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_147
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_149
    return-object v0

    :pswitch_14a
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v3, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v3, Log/v;

    iget-object v4, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v4, Loh/h3;

    new-instance v5, Lah/p3;

    invoke-direct {v5, v0, v3}, Lah/p3;-><init>(Landroid/app/Activity;Log/v;)V

    new-instance v10, Lch/n;

    invoke-direct {v10, v3, v0, v4, v8}, Lch/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v3, Lsh/a3;

    const-string v4, "PIN"

    invoke-direct {v3, v4, v6, v9, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v2, Lah/m3;

    invoke-direct {v2, v7, v5, v10}, Lah/m3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v0, v9, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_172
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Loh/i1;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/util/ArrayList;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Lhh/v$b;

    invoke-virtual {v0, v2, v3, v9}, Loh/i1;->a(Ljava/util/ArrayList;Lhh/v$b;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_184
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    move-object v13, v0

    check-cast v13, Lng/c;

    iget-object v0, v1, Lag/i;->c:Ljava/lang/Object;

    move-object v14, v0

    check-cast v14, Lpc/a;

    iget-object v0, v1, Lag/i;->d:Ljava/lang/Object;

    move-object v11, v0

    check-cast v11, Landroid/app/Activity;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-static {v0, v13, v9, v6, v8}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    if-eqz v14, :cond_1a2

    invoke-interface {v14}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1a2
    new-instance v10, Loh/n1;

    new-instance v15, Ljh/r;

    invoke-direct {v15, v13, v14, v8}, Ljh/r;-><init>(Lng/c;Ljava/lang/Object;I)V

    const/16 v16, 0x12

    const/4 v12, 0x0

    invoke-direct/range {v10 .. v16}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b2
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Log/h;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    iget-object v3, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v3, Ljava/io/File;

    invoke-static {v0, v2, v3}, Log/h;->a(Log/h;Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1c7
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    iget-object v3, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v3, Lkg/c3;

    iget-object v4, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v4, Ljava/util/ArrayList;

    new-instance v8, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v9, 0x7f130520

    invoke-virtual {v5, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v9, Lkg/l1;

    invoke-direct {v9, v0, v7}, Lkg/l1;-><init>(Lkg/k;I)V

    invoke-direct {v8, v5, v9, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v2, 0x7f13044a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v3, Lkg/c3;->b:Ljava/lang/String;

    const/16 v2, 0x8fe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v2, Lhh/t;

    invoke-direct {v2, v4, v0, v3}, Lhh/t;-><init>(Ljava/util/ArrayList;Lkg/k;Lkg/c3;)V

    const v25, 0xffbc

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v24, v2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130136

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, v3, Lkg/c3;->a:Ljava/lang/String;

    const/16 v2, 0x454

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v2, Ljh/z;

    invoke-direct {v2, v3, v0, v4, v6}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v24, v2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f13006a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/16 v2, 0x1bf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    new-instance v2, Lkg/o0;

    invoke-direct {v2, v4, v0, v3}, Lkg/o0;-><init>(Ljava/util/ArrayList;Lkg/k;Lkg/c3;)V

    const v25, 0xffbe

    const/4 v10, 0x0

    move-object/from16 v24, v2

    invoke-static/range {v8 .. v25}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v8, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_262
    iget-object v0, v1, Lag/i;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/JsonReader;

    iget-object v2, v1, Lag/i;->c:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v1, Lag/i;->d:Ljava/lang/Object;

    check-cast v4, Ljava/util/Set;

    invoke-virtual {v0}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v5

    if-nez v5, :cond_275

    goto :goto_27d

    :cond_275
    sget-object v3, Lag/k$a;->a:[I

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v3, v3, v5

    :goto_27d
    if-ne v3, v8, :cond_288

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_28e

    :cond_288
    sget-object v3, Lag/k;->a:Lcc/n;

    invoke-static {v0, v2, v4}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    :goto_28e
    return-object v0

    nop

    :pswitch_data_290
    .packed-switch 0x0
        :pswitch_262
        :pswitch_1c7
        :pswitch_1b2
        :pswitch_184
        :pswitch_172
        :pswitch_14a
        :pswitch_104
        :pswitch_e1
        :pswitch_82
        :pswitch_4c
    .end packed-switch
.end method

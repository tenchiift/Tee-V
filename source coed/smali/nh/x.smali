###### Class nh.x (nh.x)
.class public final synthetic Lnh/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lnh/x;->a:I

    iput-object p1, p0, Lnh/x;->b:Ljava/lang/Object;

    iput-object p2, p0, Lnh/x;->c:Ljava/lang/Object;

    iput-object p3, p0, Lnh/x;->d:Ljava/lang/Object;

    iput-object p4, p0, Lnh/x;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v1, p0

    iget v0, v1, Lnh/x;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_24c

    iget-object v0, v1, Lnh/x;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    iget-object v3, v1, Lnh/x;->c:Ljava/lang/Object;

    check-cast v3, Lpc/a;

    iget-object v5, v1, Lnh/x;->d:Ljava/lang/Object;

    check-cast v5, Lvh/h0$a;

    iget-object v6, v1, Lnh/x;->e:Ljava/lang/Object;

    check-cast v6, Landroid/app/Activity;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_27

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_f4

    :cond_27
    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_34

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_f4

    :cond_34
    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    const-wide v9, 0x10a100000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v9, 0x10aa00000000L

    invoke-static {v9, v10, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v9, 0x0

    :try_start_47
    iget-object v0, v5, Lvh/h0$a;->b:Lkd/a;

    const-wide v10, 0x10b000000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x10bb00000000L

    invoke-static {v11, v12, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x10bd00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v10, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x10c800000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v13, Lcc/j;

    invoke-direct {v13, v10, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v10, 0x3

    new-array v10, v10, [Lcc/j;

    aput-object v12, v10, v4

    aput-object v11, v10, v2

    const/4 v2, 0x2

    aput-object v13, v10, v2

    invoke-static {v10}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-interface {v0, v2, v4}, Lkd/a;->a(Ljava/util/HashMap;Z)Ljava/util/LinkedHashMap;

    move-result-object v0

    const-wide v10, 0x10db00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_9b} :catch_9e

    if-eqz v0, :cond_a2

    goto :goto_f2

    :catch_9e
    move-exception v0

    invoke-static {v0, v9}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_a2
    const-wide v10, 0x10ef00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v10, 0x10f000000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_c7

    const-wide v10, 0x10f500000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v7, v3}, Lvh/h0$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_c7
    if-eqz v0, :cond_d6

    const-wide v10, 0x110b00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v7, v3}, Lvh/h0$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_d6
    if-eqz v0, :cond_e5

    const-wide v10, 0x111b00000000L

    invoke-static {v10, v11, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, v7, v3}, Lvh/h0$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_e5
    if-eqz v0, :cond_f2

    sget-boolean v2, Lvh/m1;->a:Z

    const-string v2, "ERR:"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0, v9}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_f2
    :goto_f2
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_f4
    return-object v0

    :pswitch_f5
    iget-object v0, v1, Lnh/x;->b:Ljava/lang/Object;

    iget-object v2, v1, Lnh/x;->c:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Ljava/lang/String;

    iget-object v2, v1, Lnh/x;->d:Ljava/lang/Object;

    move-object v9, v2

    check-cast v9, Lvh/r0;

    iget-object v2, v1, Lnh/x;->e:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Lvg/e1;

    new-instance v2, Lsh/h;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130123

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lvg/d1;

    invoke-direct {v6, v4, v9}, Lvg/d1;-><init>(ILvh/r0;)V

    invoke-direct {v2, v5, v6, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_125
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_16d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v21

    new-instance v5, Ljh/h;

    const/4 v10, 0x4

    invoke-direct/range {v5 .. v10}, Ljh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v27, 0xfbfe

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object v10, v2

    move-object/from16 v26, v5

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_125

    :cond_16d
    move-object v10, v2

    iget-object v0, v9, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v10, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_176
    iget-object v0, v1, Lnh/x;->b:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Landroid/app/Activity;

    iget-object v0, v1, Lnh/x;->c:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Llh/f;

    iget-object v0, v1, Lnh/x;->d:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lcc/n;

    iget-object v0, v1, Lnh/x;->e:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lpc/a;

    new-instance v4, Loh/p;

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v9}, Loh/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    new-instance v7, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13047c

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0, v6, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v0, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v0, v0, Lah/i0$a;->e:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    const/16 v2, 0x4f8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v2, Lah/z3;

    const/16 v9, 0xa

    invoke-direct {v2, v9, v4, v8}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v24, 0xffbe

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v2

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1b1

    :cond_1e8
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130026

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Lgg/a;

    const/16 v0, 0x56

    invoke-direct {v13, v0}, Lgg/a;-><init>(I)V

    new-instance v0, Llh/f;

    invoke-direct {v0, v5, v6, v4, v3}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v24, 0xffde

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-object/from16 v23, v0

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v7, v5}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_223
    iget-object v0, v1, Lnh/x;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v1, Lnh/x;->c:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lng/e;

    iget-object v0, v1, Lnh/x;->d:Ljava/lang/Object;

    check-cast v0, Lnh/a0$a;

    iget-object v5, v1, Lnh/x;->e:Ljava/lang/Object;

    move-object v6, v5

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/Bread;

    sget-object v5, Lag/g0;->c:Lcc/n;

    new-instance v5, Lng/h;

    iget-object v7, v0, Lnh/a0$a;->a:Lfg/c;

    invoke-direct {v5, v7}, Lng/h;-><init>(Lfg/c;)V

    iget-wide v7, v0, Lnh/a0$a;->b:J

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V

    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_223
        :pswitch_176
        :pswitch_f5
    .end packed-switch
.end method

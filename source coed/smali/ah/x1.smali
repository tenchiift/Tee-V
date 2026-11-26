###### Class ah.x1 (ah.x1)
.class public final synthetic Lah/x1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/x1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 19

    move-object/from16 v0, p0

    iget v1, v0, Lah/x1;->a:I

    const/4 v2, 0x6

    const/4 v4, 0x4

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x1

    packed-switch v1, :pswitch_data_2e6

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    const/16 v3, 0x1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_51

    array-length v4, v3

    const/4 v5, 0x0

    :goto_33
    if-ge v5, v4, :cond_51

    aget-object v6, v3, v5

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    const-string v9, ".cc"

    invoke-static {v7, v9, v8}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_4e

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    cmp-long v7, v9, v1

    if-gez v7, :cond_4e

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_4e
    add-int/lit8 v5, v5, 0x1

    goto :goto_33

    :cond_51
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_54
    const-wide v1, 0x104f00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_5e
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->g()Z

    move-result v1

    if-eqz v1, :cond_67

    goto :goto_83

    :cond_67
    invoke-static {}, Lvh/p;->f()Z

    move-result v1

    if-eqz v1, :cond_6e

    goto :goto_83

    :cond_6e
    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_75

    goto :goto_84

    :cond_75
    sget-object v1, Lvh/p;->f:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_84

    :goto_83
    const/4 v8, 0x1

    :cond_84
    :goto_84
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_89
    sget-object v1, Lkg/g3;->U:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_95
    new-instance v1, Lag/y;

    invoke-direct {v1}, Lag/y;-><init>()V

    return-object v1

    :pswitch_9b
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-object v1

    :pswitch_a5
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1301f0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_b3
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v2, v9}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    if-gez v4, :cond_c1

    const-string v3, "1"

    goto :goto_c3

    :cond_c1
    const-string v3, "-1"

    :goto_c3
    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_c9
    sget v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    sget-object v1, Lkg/g3;->t0:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_d6
    new-instance v1, Lnh/f$a;

    invoke-direct {v1, v8}, Lnh/f$a;-><init>(I)V

    return-object v1

    :pswitch_dc
    const-wide v10, 0x90bd00000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v10, 0x7f1304a1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v11, Lcc/j;

    invoke-direct {v11, v1, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v12, 0x90c000000000L    # 7.8632676030009E-310

    invoke-static {v12, v13, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v10, 0x7f130427

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v12, Lcc/j;

    invoke-direct {v12, v1, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x90c300000000L

    invoke-static {v13, v14, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v10, 0x7f1304a2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v13, Lcc/j;

    invoke-direct {v13, v1, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v14, 0x90c600000000L

    invoke-static {v14, v15, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v10, 0x7f130425

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v14, Lcc/j;

    invoke-direct {v14, v1, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    const/4 v10, 0x2

    const-wide v5, 0x90c900000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f130426

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v15, Lcc/j;

    invoke-direct {v15, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x90cc00000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f13049f

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v16, 0x3

    new-instance v1, Lcc/j;

    invoke-direct {v1, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x90cf00000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f130423

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v17, 0x5

    new-instance v3, Lcc/j;

    invoke-direct {v3, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v5, 0x90d200000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f1304a0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v5, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v5, 0x8

    new-array v5, v5, [Lcc/j;

    aput-object v11, v5, v8

    aput-object v12, v5, v9

    aput-object v13, v5, v10

    aput-object v14, v5, v16

    aput-object v15, v5, v4

    aput-object v1, v5, v17

    aput-object v3, v5, v2

    const/4 v1, 0x7

    aput-object v7, v5, v1

    invoke-static {v5}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1a4
    const/4 v10, 0x2

    const/16 v16, 0x3

    const-wide v1, 0x919200000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/c0$b;->b:Lvh/c0$b;

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x919700000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/c0$b;->c:Lvh/c0$b;

    new-instance v5, Lcc/j;

    invoke-direct {v5, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x919c00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/c0$b;->a:Lvh/c0$b;

    new-instance v6, Lcc/j;

    invoke-direct {v6, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x91a100000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/c0$b;->d:Lvh/c0$b;

    new-instance v7, Lcc/j;

    invoke-direct {v7, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v4, [Lcc/j;

    aput-object v3, v1, v8

    aput-object v5, v1, v9

    aput-object v6, v1, v10

    aput-object v7, v1, v16

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1f6
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_208

    const-wide v1, 0x8a5000000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_211

    :cond_208
    const-wide v1, 0x8a5200000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_211
    return-object v1

    :pswitch_212
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_224

    const-wide v1, 0x8b0600000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23b

    :cond_224
    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v1, :cond_232

    const-wide v1, 0x8b0800000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_23b

    :cond_232
    const-wide v1, 0x8b0a00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_23b
    return-object v1

    :pswitch_23c
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "vod-series"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_279

    const v1, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_279

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_271

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_275

    :cond_271
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_275
    invoke-static {v2, v3, v1, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_279
    return-object v1

    :pswitch_27a
    sget-boolean v1, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    sget-object v1, Lkg/g3;->R1:Lkg/g3;

    invoke-virtual {v1, v9}, Lkg/g3;->l(Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_287
    new-instance v1, Lch/o;

    invoke-direct {v1}, Lch/o;-><init>()V

    return-object v1

    :pswitch_28d
    sget-object v1, Lkg/g3;->W:Lkg/g3;

    invoke-virtual {v1}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_294
    const/4 v10, 0x2

    const/16 v16, 0x3

    const/16 v17, 0x5

    new-array v1, v2, [Lah/p;

    sget-object v2, Lah/e2;->d:Lah/p2;

    aput-object v2, v1, v8

    sget-object v2, Lah/e2;->i:Lah/v1;

    aput-object v2, v1, v9

    sget-object v2, Lah/e2;->e:Lah/i0;

    aput-object v2, v1, v10

    sget-object v2, Lah/e2;->f:Lah/v0;

    aput-object v2, v1, v16

    sget-object v2, Lah/e2;->g:Lah/q5;

    aput-object v2, v1, v4

    sget-object v2, Lah/e2;->h:Lah/d5;

    aput-object v2, v1, v17

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2bb
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2cb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lah/p;

    invoke-virtual {v2}, Lah/p;->c()V

    goto :goto_2bb

    :cond_2cb
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v1, :cond_2d8

    invoke-virtual {v1}, Ldh/j;->f()V

    :cond_2d8
    sget-object v1, Lah/x3;->a:Lcc/n;

    const-wide/16 v1, 0x0

    sput-wide v1, Lah/x3;->e:J

    sput-wide v1, Lah/x3;->f:J

    sput-boolean v8, Lah/x3;->g:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_2e6
    .packed-switch 0x0
        :pswitch_294
        :pswitch_28d
        :pswitch_287
        :pswitch_27a
        :pswitch_23c
        :pswitch_212
        :pswitch_1f6
        :pswitch_1a4
        :pswitch_dc
        :pswitch_d6
        :pswitch_c9
        :pswitch_b3
        :pswitch_a5
        :pswitch_9b
        :pswitch_95
        :pswitch_89
        :pswitch_5e
        :pswitch_54
    .end packed-switch
.end method

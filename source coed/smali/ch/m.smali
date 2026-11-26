###### Class ch.m (ch.m)
.class public final synthetic Lch/m;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/m;->a:I

    iput-object p1, p0, Lch/m;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    const/16 p1, 0x9

    iput p1, p0, Lch/m;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lch/m;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v1, p0

    iget v0, v1, Lch/m;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_2b4

    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lah/b0;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v2}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_20
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_29
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    move-object/from16 v2, p1

    check-cast v2, Lah/d1$a;

    const-wide v3, 0xba300000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Lvh/y0;->e(Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_44
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lvg/v;

    move-object/from16 v5, p1

    check-cast v5, Ljava/util/Map;

    sget-object v6, Lfh/g$c;->g:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_67

    sget-object v6, Lfh/g$c;->j:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_67

    sget-object v6, Lfh/g$c;->i:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_65

    goto :goto_67

    :cond_65
    const/4 v6, 0x0

    goto :goto_68

    :cond_67
    :goto_67
    const/4 v6, 0x1

    :goto_68
    iput-boolean v6, v0, Lvg/v;->b:Z

    sget-object v6, Lfh/g$c;->j:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_80

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v2, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    mul-int/lit8 v6, v6, 0x18

    iput v6, v0, Lvg/v;->c:I

    :cond_80
    sget-object v6, Lfh/g$c;->i:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_98

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v2, v6}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v6

    div-int/lit8 v6, v6, 0x3c

    div-int/lit8 v6, v6, 0x3c

    iput v6, v0, Lvg/v;->c:I

    :cond_98
    sget-object v6, Lfh/g$c;->d:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v0, Lvg/v;->d:Ljava/lang/String;

    sget-object v6, Lfh/g$c;->f:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    iput-object v6, v0, Lvg/v;->e:Ljava/lang/String;

    sget-object v6, Lfh/g$c;->e:Lfh/g$c;

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_bf

    const-string v8, ".zip"

    invoke-static {v7, v8, v2}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-ne v2, v3, :cond_bf

    goto :goto_c6

    :cond_bf
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    :goto_c6
    iput-object v4, v0, Lvg/v;->f:Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_cb
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lsh/r2;

    move-object/from16 v5, p1

    check-cast v5, Ljava/util/List;

    iput-boolean v3, v0, Lsh/r2;->l:Z

    iget-object v0, v0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v6, v0, Lsh/r2$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v6, :cond_e0

    sget v7, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    invoke-virtual {v6, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    :cond_e0
    check-cast v5, Ljava/util/Collection;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v5, Lkg/g3;->n3:Lkg/g3;

    invoke-virtual {v5, v3}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_fd

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-le v5, v3, :cond_fd

    new-instance v3, Lsh/r2$e;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v3}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_fd
    iget-object v0, v0, Lsh/r2$c;->w:Lmh/p;

    if-eqz v0, :cond_106

    invoke-virtual {v0, v2}, Lmh/p;->i(Ljava/util/List;)V

    sget-object v4, Lcc/r;->a:Lcc/r;

    :cond_106
    return-object v4

    :pswitch_107
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    move-object/from16 v2, p1

    check-cast v2, Log/i0;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_118

    move-object v4, v0

    :cond_118
    invoke-virtual {v4, v3}, Log/i0;->w(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11e
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_188

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->h:Lah/d5;

    iget-object v3, v3, Lah/d5;->b:Ljh/j;

    new-instance v5, Ljh/j;

    sget-object v6, Lng/j;->g:Lng/j;

    invoke-direct {v5, v3, v6}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const-string v6, "://"

    invoke-static {v2, v6}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x2f

    invoke-static {v6, v7}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v8, "MMM dd, HH:mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljh/j;->k(Ljava/lang/String;)V

    iput-object v2, v5, Ljh/j;->j:Ljava/lang/String;

    iget-object v2, v3, Ljh/j;->d:Lag/y;

    invoke-virtual {v2, v5}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Loh/k4;->a:Loh/d4;

    const/4 v2, 0x5

    invoke-static {v0, v4, v5, v2}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    :cond_188
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_18b
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Loh/i2;

    move-object/from16 v2, p1

    check-cast v2, Landroid/content/Intent;

    const-wide v5, 0x6b5200000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v3, v0, Loh/i2;->a:Landroid/app/Activity;

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_1ad

    sget-object v2, Landroid/net/Uri;->EMPTY:Landroid/net/Uri;

    :cond_1ad
    invoke-virtual {v3, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    if-eqz v2, :cond_1c4

    :try_start_1b3
    invoke-virtual {v0, v2}, Loh/i2;->c(Ljava/io/InputStream;)V

    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_1b8
    .catchall {:try_start_1b3 .. :try_end_1b8} :catchall_1bc

    invoke-interface {v2}, Ljava/io/Closeable;->close()V

    goto :goto_1c4

    :catchall_1bc
    move-exception v0

    move-object v3, v0

    :try_start_1be
    throw v3
    :try_end_1bf
    .catchall {:try_start_1be .. :try_end_1bf} :catchall_1bf

    :catchall_1bf
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_1c4
    :goto_1c4
    invoke-virtual {v0, v4}, Loh/i2;->d(Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1ca
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lnh/o;

    iget-object v0, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-object/from16 v2, p1

    check-cast v2, Lfg/c;

    sget-object v2, Lkg/g3;->W1:Lkg/g3;

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_1f2

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_1e1

    move-object v4, v2

    :cond_1e1
    invoke-virtual {v4}, Lnh/u;->g()Z

    move-result v2

    if-eqz v2, :cond_1f2

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    :cond_1f2
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f5
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    move-object/from16 v2, p1

    check-cast v2, Lng/e;

    const-wide v5, 0x668a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v0, v2, v4}, Lvh/h0;->i(Landroid/app/Activity;Lng/e;Lng/c;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_20f
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Ljg/c;

    move-object/from16 v8, p1

    check-cast v8, Lng/h;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    iget-object v3, v8, Lng/h;->a:Ljava/lang/String;

    invoke-static {v2, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v7

    if-eqz v7, :cond_25b

    const-string v2, "archive_channel"

    iget-object v3, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "archive_show"

    invoke-virtual {v8}, Lng/h;->k()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    iget-object v0, v7, Lng/e;->f:Lng/c;

    new-instance v9, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_246

    iget-object v4, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_24a

    :cond_246
    if-eqz v0, :cond_24a

    iget-object v4, v0, Lng/c;->c:Ljava/lang/String;

    :cond_24a
    :goto_24a
    iget-object v0, v7, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v9, v4, v0}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v15, 0x0

    const/16 v16, 0x3e0

    const/4 v6, 0x1

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v5 .. v16}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    :cond_25b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_25e
    iget-object v0, v1, Lch/m;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/String;

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x83e600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz v0, :cond_2b0

    const-wide v4, 0x828d00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lorg/json/JSONObject;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_28b

    const-wide v5, 0x829200000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_28b
    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-wide v5, 0x829500000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    const-wide v5, 0x829c00000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lch/o$a;

    invoke-direct {v4, v2, v3}, Lch/o$a;-><init>(ZLjava/lang/String;)V

    invoke-interface {v0, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b0
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_2b4
    .packed-switch 0x0
        :pswitch_25e
        :pswitch_20f
        :pswitch_1f5
        :pswitch_1ca
        :pswitch_18b
        :pswitch_11e
        :pswitch_107
        :pswitch_cb
        :pswitch_44
        :pswitch_29
        :pswitch_20
    .end packed-switch
.end method

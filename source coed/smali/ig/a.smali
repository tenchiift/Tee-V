###### Class ig.a (ig.a)
.class public final synthetic Lig/a;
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

    iput p1, p0, Lig/a;->a:I

    iput-object p2, p0, Lig/a;->b:Ljava/lang/Object;

    iput-object p3, p0, Lig/a;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 30

    move-object/from16 v1, p0

    iget v0, v1, Lig/a;->a:I

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x1

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const/4 v8, 0x0

    iget-object v9, v1, Lig/a;->c:Ljava/lang/Object;

    iget-object v10, v1, Lig/a;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_38a

    check-cast v10, Ljava/lang/String;

    check-cast v9, Lvh/r0;

    new-instance v11, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130321

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0xa1700000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/l5;

    const/16 v3, 0x10

    invoke-direct {v2, v9, v3}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    invoke-direct {v11, v0, v2, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    new-instance v0, Luc/f;

    const/16 v2, 0x14

    invoke-direct {v0, v6, v2, v6}, Luc/d;-><init>(III)V

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_48
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v10, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v22

    new-instance v3, Lvh/n0;

    invoke-direct {v3, v2, v9}, Lvh/n0;-><init>(ILvh/r0;)V

    const v28, 0xfbfe

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v3

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_48

    :cond_8d
    iget-object v0, v9, Lvh/r0;->a:Landroid/app/Activity;

    invoke-virtual {v11, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_95
    check-cast v10, Lvh/r0;

    check-cast v9, Ljava/util/LinkedHashMap;

    iget-object v0, v10, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-wide v2, 0xa2e00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v10, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/Map;->size()I

    move-result v3

    invoke-direct {v10, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_b7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b7

    :cond_e3
    const-wide v3, 0xa3400000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_fb
    check-cast v10, Llh/v;

    check-cast v9, Lsh/q1;

    new-instance v0, Lsh/z0;

    invoke-direct {v0, v9, v6}, Lsh/z0;-><init>(Lsh/q1;I)V

    invoke-virtual {v10, v0}, Llh/v;->d(Lsh/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_10a
    check-cast v10, Log/a0$a;

    check-cast v9, Loh/h3;

    iput-boolean v8, v10, Log/a0$a;->k:Z

    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-virtual {v0, v10, v2}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    new-instance v0, Lah/r2;

    const/16 v2, 0xb

    invoke-direct {v0, v10, v2}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v0, Loh/h3$f;

    invoke-direct {v0, v9}, Loh/h3$f;-><init>(Loh/h3;)V

    cmp-long v2, v5, v3

    if-gtz v2, :cond_145

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_150

    :cond_145
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_150
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_153
    check-cast v10, Loh/p1;

    check-cast v9, Ljh/j;

    invoke-virtual {v10, v9, v8}, Loh/p1;->W(Ljh/j;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_15d
    check-cast v10, Lng/e;

    check-cast v9, Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    iget-object v2, v10, Lng/e;->a:Ljava/lang/String;

    const/4 v3, 0x3

    new-array v3, v3, [Lcg/z;

    sget-object v4, Lkg/f3;->i:Lcg/z;

    aput-object v4, v3, v8

    sget-object v4, Lkg/f3;->j:Lcg/z;

    aput-object v4, v3, v6

    sget-object v4, Lkg/f3;->k:Lcg/z;

    const/4 v5, 0x2

    aput-object v4, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v2, v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_182
    check-cast v10, Loh/b0;

    check-cast v9, Landroid/app/Activity;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1300ca

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f13013a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-static {v0, v3, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/4 v3, 0x5

    invoke-static {v2, v3}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1bb
    :goto_1bb
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1da

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lng/c;

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v5

    iget-object v5, v5, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1bb

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1bb

    :cond_1da
    new-instance v2, Loh/c0;

    invoke-direct {v2, v10}, Loh/c0;-><init>(Loh/b0;)V

    invoke-static {v3, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v10, v9, v0, v2}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e9
    check-cast v10, Lng/c;

    check-cast v9, Landroid/app/Activity;

    const/16 v0, 0xc

    invoke-static {v10, v9, v2, v0}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f5
    check-cast v10, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    const-wide v2, 0x25000000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Log/b0;->j(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Lstudio/scillarium/ottnavigator/StudioActivity;->v(Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;)V

    iput-object v9, v10, Lstudio/scillarium/ottnavigator/StudioActivity;->o:Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v10}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {v10}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_215
    check-cast v10, Lig/h;

    check-cast v9, Lpc/a;

    new-instance v0, Lig/b;

    invoke-direct {v0, v9, v8}, Lig/b;-><init>(Lpc/a;I)V

    const-wide v6, 0x1100000000L

    sget-object v9, Lxa/i;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v6, v10, Lig/h;->a:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    new-instance v13, Lig/d;

    invoke-direct {v13, v10}, Lig/d;-><init>(Lig/h;)V

    cmp-long v14, v11, v3

    if-gtz v14, :cond_24d

    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-virtual {v11}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/os/Handler;

    invoke-virtual {v11, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_258

    :cond_24d
    sget-object v14, Lag/g0;->c:Lcc/n;

    invoke-virtual {v14}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/os/Handler;

    invoke-virtual {v14, v13, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_258
    const-wide v11, 0x1f00000000L

    :try_start_25d
    invoke-static {v11, v12, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v11, v8}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v11

    const-wide v12, 0x2600000000L

    invoke-static {v12, v13, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v6}, Lig/h;->b(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v10}, Lig/h;->a()Z

    move-result v12

    if-eqz v12, :cond_2a1

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v7, Lig/e;

    invoke-direct {v7, v0}, Lig/e;-><init>(Lig/b;)V

    cmp-long v0, v5, v3

    if-gtz v0, :cond_294

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_386

    :catch_291
    move-exception v0

    goto/16 :goto_383

    :cond_294
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_386

    :cond_2a1
    invoke-virtual {v10}, Lig/h;->c()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2a9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_386

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    new-instance v14, Ljava/io/File;

    new-instance v15, Ljava/io/File;

    move-wide/from16 v16, v3

    const-wide v3, 0x1400000000L

    invoke-static {v3, v4, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v15, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-wide v3, 0x1800000000L

    invoke-static {v3, v4, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v14, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2d3
    .catch Ljava/lang/Exception; {:try_start_25d .. :try_end_2d3} :catch_291

    :try_start_2d3
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    invoke-virtual {v14}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2e3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    goto :goto_2e3

    :catchall_2e0
    move-exception v0

    goto/16 :goto_37f

    :cond_2e3
    :goto_2e3
    invoke-virtual {v14}, Ljava/io/File;->createNewFile()Z

    new-instance v3, Lokhttp3/Request$Builder;

    invoke-direct {v3}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v3, v13}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v3

    new-instance v4, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v4}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v13, Lhg/b;->d:Ljava/net/Proxy;

    if-eqz v13, :cond_2ff

    invoke-virtual {v4, v13}, Lokhttp3/OkHttpClient$Builder;->proxy(Ljava/net/Proxy;)Lokhttp3/OkHttpClient$Builder;

    :cond_2ff
    invoke-virtual {v4}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v3}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v3

    invoke-interface {v3}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/Response;->isSuccessful()Z

    move-result v4

    if-eqz v4, :cond_378

    invoke-virtual {v3}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_319
    .catchall {:try_start_2d3 .. :try_end_319} :catchall_2e0

    :try_start_319
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_31e
    .catchall {:try_start_319 .. :try_end_31e} :catchall_369

    const/16 v9, 0x2000

    :try_start_320
    new-array v9, v9, [B

    :cond_322
    :goto_322
    invoke-virtual {v3, v9}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_32f

    invoke-virtual {v4, v9, v8, v11}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_322

    :catchall_32c
    move-exception v0

    move-object v5, v0

    goto :goto_36c

    :cond_32f
    if-ne v11, v5, :cond_322

    sget-object v5, Lcc/r;->a:Lcc/r;
    :try_end_333
    .catchall {:try_start_320 .. :try_end_333} :catchall_32c

    :try_start_333
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_336
    .catchall {:try_start_333 .. :try_end_336} :catchall_369

    :try_start_336
    invoke-interface {v3}, Ljava/io/Closeable;->close()V

    invoke-static {v14, v6}, Lig/h;->e(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v10, v6}, Lig/h;->d(Ljava/io/File;)V

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v5, Lig/f;

    invoke-direct {v5, v0, v10}, Lig/f;-><init>(Lig/b;Lig/h;)V

    cmp-long v0, v3, v16

    if-gtz v0, :cond_35a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_365

    :cond_35a
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_365
    .catchall {:try_start_336 .. :try_end_365} :catchall_2e0

    :goto_365
    :try_start_365
    invoke-virtual {v14}, Ljava/io/File;->delete()Z
    :try_end_368
    .catch Ljava/lang/Exception; {:try_start_365 .. :try_end_368} :catch_291

    goto :goto_386

    :catchall_369
    move-exception v0

    move-object v4, v0

    goto :goto_372

    :goto_36c
    :try_start_36c
    throw v5
    :try_end_36d
    .catchall {:try_start_36c .. :try_end_36d} :catchall_36d

    :catchall_36d
    move-exception v0

    :try_start_36e
    invoke-static {v4, v5}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_372
    .catchall {:try_start_36e .. :try_end_372} :catchall_369

    :goto_372
    :try_start_372
    throw v4
    :try_end_373
    .catchall {:try_start_372 .. :try_end_373} :catchall_373

    :catchall_373
    move-exception v0

    :try_start_374
    invoke-static {v3, v4}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_378
    .catchall {:try_start_374 .. :try_end_378} :catchall_2e0

    :cond_378
    :try_start_378
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    move-wide/from16 v3, v16

    goto/16 :goto_2a9

    :goto_37f
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    throw v0
    :try_end_383
    .catch Ljava/lang/Exception; {:try_start_378 .. :try_end_383} :catch_291

    :goto_383
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_386
    :goto_386
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_38a
    .packed-switch 0x0
        :pswitch_215
        :pswitch_1f5
        :pswitch_1e9
        :pswitch_182
        :pswitch_15d
        :pswitch_153
        :pswitch_10a
        :pswitch_fb
        :pswitch_95
    .end packed-switch
.end method

###### Class vh.n0 (vh.n0)
.class public final synthetic Lvh/n0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lvh/r0;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lvh/n0;->a:Lvh/r0;

    iput p1, p0, Lvh/n0;->b:I

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lvh/n0;->a:Lvh/r0;

    iget v1, p0, Lvh/n0;->b:I

    iget-object v2, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    const-wide v3, 0xa1200000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Log/a0;->a:Log/a0;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v2, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v2}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    invoke-virtual {v0}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

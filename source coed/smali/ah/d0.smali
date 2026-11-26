###### Class ah.d0 (ah.d0)
.class public final synthetic Lah/d0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/d0;->a:I

    iput-object p1, p0, Lah/d0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lah/d0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_292

    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Ly2/d$a;

    sget-object v1, Lm3/q;->a:Lm3/q;

    iget-object v0, v0, Ly2/d$a;->a:Landroid/content/Context;

    monitor-enter v1

    :try_start_11
    sget-object v2, Lm3/q;->b:La3/g;

    if-nez v2, :cond_44

    new-instance v2, La3/a$a;

    invoke-direct {v2}, La3/a$a;-><init>()V

    sget-object v3, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3c

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const-string v3, "image_cache"

    invoke-static {v0, v3}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sget-object v3, Lvd/z;->b:Ljava/lang/String;

    invoke-static {v0}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v0

    iput-object v0, v2, La3/a$a;->a:Lvd/z;

    invoke-virtual {v2}, La3/a$a;->a()La3/g;

    move-result-object v2

    sput-object v2, Lm3/q;->b:La3/g;

    goto :goto_44

    :catchall_3a
    move-exception v0

    goto :goto_46

    :cond_3c
    const-string v0, "cacheDir == null"

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_44
    .catchall {:try_start_11 .. :try_end_44} :catchall_3a

    :cond_44
    :goto_44
    monitor-exit v1

    return-object v2

    :goto_46
    :try_start_46
    monitor-exit v1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_3a

    throw v0

    :pswitch_48
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lwh/k0;

    invoke-virtual {v0}, Lwh/k0;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_52
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lwh/e;

    invoke-virtual {v0}, Lwh/e;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5c
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    sget v1, Lnet/steamcrafted/materialiconlib/MaterialIconView;->e:I

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ltd/a;

    invoke-direct {v1, v0}, Ltd/a;-><init>(Landroid/content/Context;)V

    return-object v1

    :pswitch_6c
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070548

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_84
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lah/b0;

    const-string v1, "cba"

    invoke-virtual {v0, v1}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_90
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1, v0, v3}, Lah/d5;->x(Ljh/j;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a1
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1;

    invoke-virtual {v0}, Loh/p1;->V()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ab
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lng/c;

    invoke-virtual {v0}, Lng/c;->p()Lah/r;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lah/r;->c:Ljava/lang/Boolean;

    if-eqz v1, :cond_be

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    :cond_be
    xor-int/lit8 v1, v3, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Lah/v1;->m()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d5
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lng/e;

    iget-object v2, v0, Lng/e;->a:Ljava/lang/String;

    sget-object v3, Lkg/f3;->o:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_eb

    invoke-virtual {v3, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_f0

    :cond_eb
    iget-object v0, v0, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v3, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    :goto_f0
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f3
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Log/a0$a;

    iget-object v0, v0, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_fc

    goto :goto_148

    :cond_fc
    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x5a5f00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    invoke-static {v5, v4, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v4, 0x5a6c00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    sget-object v4, Lkg/g3;->z3:Lkg/g3;

    invoke-virtual {v4, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v4, "ts"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_130

    const-wide v4, 0x5a7500000000L

    :goto_12b
    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_136

    :cond_130
    const-wide v4, 0x5a7b00000000L

    goto :goto_12b

    :goto_136
    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v2, ".m3u"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    :goto_148
    return-object v1

    :pswitch_149
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lnh/f0;

    iget-object v0, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070544

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_160
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lnh/l;

    iget-object v0, v0, Lnh/l;->b:Lnh/u;

    invoke-virtual {v0, v3}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v1

    if-eqz v1, :cond_188

    iget-object v2, v0, Lnh/u;->b:Lng/e;

    iget-object v2, v2, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2}, Log/b0;->f(Ljava/lang/String;)V

    iget-object v3, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v5, Lng/h;

    invoke-direct {v5, v1}, Lng/h;-><init>(Lfg/c;)V

    iget-object v6, v0, Lnh/u;->b:Lng/e;

    iget-object v7, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v11, 0x0

    const/16 v12, 0x60

    const/4 v4, 0x1

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_188
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_18b
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    iget-boolean v1, v0, Lkotlin/jvm/internal/w;->a:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Lkotlin/jvm/internal/w;->a:Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_197
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/i;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v2, :cond_1a2

    move-object v1, v2

    :cond_1a2
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v1, :cond_1ba

    iget-object v1, v1, Ljh/j;->c:Lfg/c;

    if-eqz v1, :cond_1ba

    new-instance v2, Lxg/c;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    new-instance v4, Lgh/h;

    const/4 v5, 0x3

    invoke-direct {v4, v0, v5}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2, v3, v1, v4}, Lxg/c;-><init>(Landroid/app/Activity;Lfg/c;Lpc/l;)V

    invoke-virtual {v2}, Lxg/c;->d()V

    :cond_1ba
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1bd
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    new-instance v1, La3/a$a;

    invoke-direct {v1}, La3/a$a;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x193800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x194900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sget-object v2, Lvd/z;->b:Ljava/lang/String;

    invoke-static {v0}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v0

    iput-object v0, v1, La3/a$a;->a:Lvd/z;

    const-wide v2, 0x3f947ae147ae147bL    # 0.02

    iput-wide v2, v1, La3/a$a;->c:D

    invoke-virtual {v1}, La3/a$a;->a()La3/g;

    move-result-object v0

    return-object v0

    :pswitch_1f7
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    :try_start_1f9
    check-cast v0, Ljava/lang/String;

    const-string v1, "file://"

    invoke-static {v0, v1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_226

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_226

    const-string v4, "imgepg"

    invoke-static {v0, v4, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-ne v0, v2, :cond_226

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/io/File;->setLastModified(J)Z
    :try_end_226
    .catch Ljava/lang/Exception; {:try_start_1f9 .. :try_end_226} :catch_226

    :catch_226
    :cond_226
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_229
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Ldh/d;

    iget-object v0, v0, Ldh/j$a;->a:Ldh/j;

    if-eqz v0, :cond_233

    move-object v1, v0

    goto :goto_23d

    :cond_233
    const-wide v2, 0x17fd00000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_23d
    invoke-virtual {v1}, Ldh/j;->g()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_243
    iget-object v0, p0, Lah/d0;->b:Ljava/lang/Object;

    check-cast v0, Lah/i0;

    iget-object v4, v0, Lah/i0;->b:Lah/i0$a;

    iget-object v4, v4, Lah/i0$a;->d:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Lj$/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_253

    :cond_251
    const/4 v2, 0x0

    goto :goto_28d

    :cond_253
    invoke-virtual {v4}, Lj$/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_25b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_251

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/e;

    const-string v7, "type"

    invoke-virtual {v6, v7}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "radio"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_28d

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->f:Lng/c;

    if-eqz v5, :cond_288

    iget-object v5, v5, Lng/c;->a:Log/i;

    goto :goto_289

    :cond_288
    move-object v5, v1

    :goto_289
    sget-object v6, Log/i;->p:Log/i;

    if-ne v5, v6, :cond_25b

    :cond_28d
    :goto_28d
    iput-boolean v2, v0, Lah/i0;->g:Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_292
    .packed-switch 0x0
        :pswitch_243
        :pswitch_229
        :pswitch_1f7
        :pswitch_1bd
        :pswitch_197
        :pswitch_18b
        :pswitch_160
        :pswitch_149
        :pswitch_f3
        :pswitch_d5
        :pswitch_ab
        :pswitch_a1
        :pswitch_90
        :pswitch_84
        :pswitch_6c
        :pswitch_5c
        :pswitch_52
        :pswitch_48
    .end packed-switch
.end method

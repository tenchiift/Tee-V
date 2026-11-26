###### Class bg.c (bg.c)
.class public final synthetic Lbg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lbg/c;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lbg/c;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v0, :pswitch_data_2ae

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_b
    const-wide v0, 0x2a3800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_17
    const-string v0, "sans-serif-condensed"

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0

    :pswitch_1e
    sget-object v0, Lvh/f1;->a:Lcc/n;

    const-wide v0, 0xed700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvh/f1;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :pswitch_34
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_52

    :cond_3d
    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_52

    goto :goto_53

    :cond_52
    :goto_52
    const/4 v2, 0x0

    :goto_53
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_58
    const-wide v0, 0x349b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :pswitch_68
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-video"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_a5

    const v0, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_a5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_9d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_a1

    :cond_9d
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_a1
    invoke-static {v1, v3, v0, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_a5
    return-object v0

    :pswitch_a6
    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Log/a0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    iget-object v2, v2, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b9

    :cond_cb
    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    :pswitch_d0
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    const/16 v4, 0x33

    invoke-static {v2, v1, v3, v4}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_103

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    iget-object v4, v4, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f1

    :cond_103
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lah/v1;->b:Lag/z;

    invoke-virtual {v4}, Lag/z;->e()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_118
    :goto_118
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_148

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/z$a;

    iget-object v6, v5, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v5, v5, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v5, Lah/m1;

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_118

    iget-object v7, v5, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_118

    invoke-virtual {v5}, Lah/m1;->c()Z

    move-result v5

    if-nez v5, :cond_118

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_118

    :cond_148
    iget-object v1, v0, Lah/v1;->b:Lag/z;

    invoke-virtual {v1, v2}, Lag/z;->h(Ljava/util/ArrayList;)V

    iget-object v1, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v2, 0x5

    invoke-static {v1, v2}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_17f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/c;

    iget-object v4, v4, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16d

    :cond_17f
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lah/v1;->c:Lag/z;

    invoke-virtual {v4}, Lag/z;->e()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_194
    :goto_194
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1cc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lag/z$a;

    iget-object v6, v5, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    iget-object v5, v5, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v5, Lah/r;

    const-string v7, "/sys"

    invoke-static {v6, v7, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_194

    invoke-interface {v1, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_194

    iget-object v7, v5, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_194

    invoke-virtual {v5}, Lah/r;->a()Z

    move-result v5

    if-nez v5, :cond_194

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_194

    :cond_1cc
    iget-object v1, v0, Lah/v1;->c:Lag/z;

    invoke-virtual {v1, v2}, Lag/z;->h(Ljava/util/ArrayList;)V

    iget-object v1, v0, Lah/v1;->g:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lah/v1;->e:J

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e4
    invoke-static {}, Lvg/m0$d;->a()Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_1e9
    new-instance v0, Lng/c;

    sget-object v1, Log/i;->r:Log/i;

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x1a3200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300be

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1a3b00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v0, v1, v3, v4}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_211
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-series"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_24e

    const v0, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_24e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_246

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_24a

    :cond_246
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_24a
    invoke-static {v1, v3, v0, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_24e
    return-object v0

    :pswitch_24f
    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    if-eqz v1, :cond_263

    const-wide v1, 0x902500000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_26c

    :cond_263
    const-wide v1, 0x902b00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_26c
    return-object v0

    :pswitch_26d
    const-wide v0, 0x8a8c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_279
    const-wide v0, 0x8b1400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_285
    const/16 v0, 0x40d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_28c
    const/16 v0, 0x2fc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_293
    sget-boolean v0, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    return-object v1

    :pswitch_296
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130331

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_2a4
    sget-object v0, Lbg/f;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lokhttp3/OkHttpClient;

    return-object v0

    nop

    :pswitch_data_2ae
    .packed-switch 0x0
        :pswitch_2a4
        :pswitch_296
        :pswitch_293
        :pswitch_28c
        :pswitch_285
        :pswitch_279
        :pswitch_26d
        :pswitch_24f
        :pswitch_211
        :pswitch_1e9
        :pswitch_1e4
        :pswitch_d0
        :pswitch_a6
        :pswitch_68
        :pswitch_58
        :pswitch_34
        :pswitch_1e
        :pswitch_17
        :pswitch_b
    .end packed-switch
.end method

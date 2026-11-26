###### Class ah.m2 (ah.m2)
.class public final synthetic Lah/m2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/m2;->a:I

    iput-object p1, p0, Lah/m2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Lah/m2;->a:I

    const/4 v2, 0x3

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, v0, Lah/m2;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_37e

    check-cast v7, Lwh/c0;

    invoke-static {}, Lwh/p0;->b()V

    invoke-virtual {v7}, Lwh/c0;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1a
    check-cast v7, Lwh/k0;

    invoke-virtual {v7}, Lwh/k0;->b()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_22
    check-cast v7, Landroid/app/Activity;

    sget-boolean v1, Lvh/m1;->a:Z

    const-string v1, "Help with provider template"

    invoke-static {v7, v1}, Lvh/m1;->k(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2e
    check-cast v7, Lvg/t;

    iget-object v1, v7, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_36

    move-object v2, v1

    goto :goto_37

    :cond_36
    move-object v2, v6

    :goto_37
    iget-object v2, v2, Log/a0$a;->e:Ljava/lang/String;

    if-eqz v2, :cond_64

    if-eqz v1, :cond_3e

    move-object v6, v1

    :cond_3e
    iget-object v1, v6, Log/a0$a;->e:Ljava/lang/String;

    if-nez v1, :cond_44

    const-string v1, ""

    :cond_44
    const-wide v6, 0xad300000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0xad700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_5d

    :goto_5b
    move-object v6, v1

    goto :goto_64

    :cond_5d
    const-string v2, "http://"

    invoke-static {v2, v1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5b

    :cond_64
    :goto_64
    return-object v6

    :pswitch_65
    check-cast v7, Luh/d;

    iget-object v1, v7, Luh/d;->i:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    div-int/lit8 v1, v1, 0x1e

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_7a
    check-cast v7, Lsh/q4;

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    iget-object v2, v7, Lsh/q4;->a:Landroid/app/Activity;

    invoke-direct {v1, v2, v6, v4, v5}, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f0402b2

    invoke-static {v3, v2}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result v3

    invoke-virtual {v1, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v3, 0x7f090000

    invoke-static {v3, v2}, Lk0/h;->b(ILandroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v1

    :pswitch_99
    check-cast v7, Lsh/b3$a;

    const v1, 0x7f0a05a1

    invoke-virtual {v7, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v1

    return-object v1

    :pswitch_a3
    check-cast v7, Lsh/r2;

    sget-object v1, Lcg/l;->h:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v6}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_101

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    const-string v2, "list"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_101

    const-string v2, "^"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v5, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d0

    move-object v6, v1

    :cond_d0
    if-eqz v6, :cond_101

    iput-object v6, v7, Lsh/r2;->m:Ljava/util/List;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/u2;

    invoke-direct {v3, v7}, Lsh/u2;-><init>(Lsh/r2;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_f6

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_101

    :cond_f6
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_101
    :goto_101
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_104
    check-cast v7, Lsh/g2;

    invoke-virtual {v7}, Lsh/g2;->a()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_10c
    check-cast v7, Lsh/r;

    invoke-virtual {v7}, Lsh/r;->a()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_114
    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;->d:I

    invoke-virtual {v7}, Landroid/view/View;->isInEditMode()Z

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz v1, :cond_121

    goto :goto_147

    :cond_121
    sget-object v1, Lstudio/scillarium/ottnavigator/a;->i:Ljava/lang/Integer;

    if-eqz v1, :cond_12c

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-lez v3, :cond_12c

    move-object v6, v1

    :cond_12c
    if-nez v6, :cond_130

    const/4 v2, 0x0

    goto :goto_147

    :cond_130
    invoke-virtual {v7}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    const v3, 0x3da3d70a    # 0.08f

    mul-float v1, v1, v3

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    mul-float v3, v3, v1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    :goto_147
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    return-object v1

    :pswitch_14c
    check-cast v7, Llh/f;

    invoke-virtual {v7}, Llh/f;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_154
    check-cast v7, Loh/k4;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->u4:Lkg/g3;

    const-string v3, "vert"

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v1, v7, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1, v5}, Loh/d4;->X(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_167
    check-cast v7, Loh/p3;

    iget-object v1, v7, Loh/p3;->j:Lng/c;

    if-nez v1, :cond_16e

    goto :goto_16f

    :cond_16e
    move-object v6, v1

    :goto_16f
    new-instance v1, Lsh/x;

    iget-object v2, v7, Loh/p3;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Loh/m3;

    invoke-direct {v2, v6, v1, v7, v5}, Loh/m3;-><init>(Lng/c;Lsh/x;Loh/p3;Z)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_181
    check-cast v7, Loh/h3;

    invoke-virtual {v7}, Loh/h3;->r()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_189
    check-cast v7, Loh/i2;

    iget-object v1, v7, Loh/i2;->a:Landroid/app/Activity;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_194

    goto :goto_1a2

    :cond_194
    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    aget-object v4, v3, v5

    invoke-static {v1, v4}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_1b2

    :goto_1a2
    new-instance v3, Lsh/x;

    invoke-direct {v3, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Log/h0;

    invoke-direct {v1, v2, v3, v7}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_1c3

    :cond_1b2
    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v2, 0x7f130196

    invoke-static {v2, v1, v6}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    const/16 v2, 0x3e9

    invoke-static {v1, v3, v2}, Lh0/a;->f(Landroid/app/Activity;[Ljava/lang/String;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_1c3
    return-object v1

    :pswitch_1c4
    check-cast v7, Log/a0$a;

    iget-object v1, v7, Log/a0$a;->h:Ljava/lang/String;

    if-nez v1, :cond_1cb

    goto :goto_1f4

    :cond_1cb
    const-wide v1, 0x5aa100000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v6}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    iget-object v2, v7, Log/a0$a;->h:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".m3u"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v1, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v6

    :goto_1f4
    return-object v6

    :pswitch_1f5
    check-cast v7, Lnh/d0;

    iget-object v1, v7, Lnh/d0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v1, :cond_200

    goto :goto_201

    :cond_200
    move-object v1, v6

    :goto_201
    invoke-virtual {v1, v6}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    iget-object v1, v7, Lnh/d0;->a:Lnh/u;

    sget-object v2, Lkg/e3;->e0:Lkg/e3;

    invoke-virtual {v1, v2}, Lnh/u;->j(Lkg/e3;)Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_20e
    check-cast v7, Lng/i;

    iget-object v1, v7, Lng/i;->j:Ljava/lang/Object;

    if-nez v1, :cond_256

    iget-object v1, v7, Lng/i;->i:Lah/c;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    packed-switch v1, :pswitch_data_3b2

    :pswitch_21d
    goto :goto_257

    :pswitch_21e
    const/16 v1, 0x2d9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_225
    const/16 v1, 0x151

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_22c
    const/16 v1, 0x4cd

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_233
    const/16 v1, 0x6bc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_23a
    const/16 v1, 0x34d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_241
    const/16 v1, 0x2e6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_248
    const/16 v1, 0x51f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :pswitch_24f
    const/16 v1, 0x235

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_257

    :cond_256
    move-object v6, v1

    :goto_257
    return-object v6

    :pswitch_258
    check-cast v7, Llh/f;

    invoke-virtual {v7}, Llh/f;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_260
    check-cast v7, Lstudio/scillarium/ottnavigator/i;

    iget-object v1, v7, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    new-instance v7, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v5, 0x7f130325

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v3, v6, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v3, 0x7f130328

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    const/4 v6, 0x2

    invoke-static {v4, v5, v6}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v5, 0x918

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v5, Lch/f;

    const/4 v6, 0x4

    invoke-direct {v5, v1, v6}, Lch/f;-><init>(Ljava/lang/Object;I)V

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

    move-object/from16 v23, v5

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v5, 0x7f130326

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v1, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v9, v1, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    const/4 v10, 0x1

    invoke-static {v8, v9, v10}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v5, 0x57d

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v5, Ldh/g;

    invoke-direct {v5, v1, v6}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v23, v5

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v5, 0x7f130327

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v8, v1, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v9, v1, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    invoke-static {v8, v9, v2}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v2, 0x369

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v2, Lah/a1;

    invoke-direct {v2, v1, v6}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const/4 v9, 0x0

    move-object/from16 v23, v2

    invoke-static/range {v7 .. v24}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v7, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_353
    check-cast v7, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_35d
    check-cast v7, Lstudio/scillarium/ottnavigator/c;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance v1, Lstudio/scillarium/ottnavigator/c$e;

    invoke-direct {v1, v7}, Lstudio/scillarium/ottnavigator/c$e;-><init>(Lstudio/scillarium/ottnavigator/c;)V

    return-object v1

    :pswitch_367
    check-cast v7, Lstudio/scillarium/ottnavigator/b;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {v7}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v1

    invoke-interface {v1}, Ly2/d;->b()La3/a;

    move-result-object v1

    if-eqz v1, :cond_378

    invoke-interface {v1}, La3/a;->clear()V

    :cond_378
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_37b
    check-cast v7, Ljava/lang/String;

    return-object v7

    :pswitch_data_37e
    .packed-switch 0x0
        :pswitch_37b
        :pswitch_367
        :pswitch_35d
        :pswitch_353
        :pswitch_260
        :pswitch_258
        :pswitch_20e
        :pswitch_1f5
        :pswitch_1c4
        :pswitch_189
        :pswitch_181
        :pswitch_167
        :pswitch_154
        :pswitch_14c
        :pswitch_114
        :pswitch_10c
        :pswitch_104
        :pswitch_a3
        :pswitch_99
        :pswitch_7a
        :pswitch_65
        :pswitch_2e
        :pswitch_22
        :pswitch_1a
    .end packed-switch

    :pswitch_data_3b2
    .packed-switch 0x0
        :pswitch_24f
        :pswitch_24f
        :pswitch_24f
        :pswitch_21d
        :pswitch_24f
        :pswitch_24f
        :pswitch_24f
        :pswitch_248
        :pswitch_248
        :pswitch_248
        :pswitch_241
        :pswitch_241
        :pswitch_241
        :pswitch_23a
        :pswitch_23a
        :pswitch_23a
        :pswitch_233
        :pswitch_233
        :pswitch_233
        :pswitch_22c
        :pswitch_22c
        :pswitch_22c
        :pswitch_225
        :pswitch_21e
    .end packed-switch
.end method

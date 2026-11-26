###### Class dh.g (dh.g)
.class public final synthetic Ldh/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ldh/g;->a:I

    iput-object p1, p0, Ldh/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 25

    move-object/from16 v1, p0

    iget v0, v1, Ldh/g;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_4a8

    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lz2/v;

    iget-object v2, v0, Lz2/v;->a:Lz2/r;

    iget-object v5, v0, Lz2/v;->b:Lh3/l;

    invoke-virtual {v2}, Lz2/r;->h()Lvd/g;

    move-result-object v2

    :try_start_16
    invoke-interface {v2}, Lvd/g;->inputStream()Ljava/io/InputStream;

    move-result-object v6

    new-instance v7, Lo3/j;

    invoke-direct {v7}, Lo3/j;-><init>()V

    invoke-virtual {v7, v6}, Lo3/j;->f(Ljava/io/InputStream;)Lo3/g;

    move-result-object v6
    :try_end_23
    .catchall {:try_start_16 .. :try_end_23} :catchall_18a

    invoke-interface {v2}, Ljava/io/Closeable;->close()V

    iget-object v2, v6, Lo3/g;->a:Lo3/g$e0;

    const-string v7, "SVG document is empty"

    if-eqz v2, :cond_182

    iget-object v2, v2, Lo3/g$q0;->o:Lo3/g$a;

    if-nez v2, :cond_31

    goto :goto_42

    :cond_31
    new-instance v3, Landroid/graphics/RectF;

    iget v8, v2, Lo3/g$a;->a:F

    iget v9, v2, Lo3/g$a;->b:F

    invoke-virtual {v2}, Lo3/g$a;->a()F

    move-result v10

    invoke-virtual {v2}, Lo3/g$a;->b()F

    move-result v2

    invoke-direct {v3, v8, v9, v10, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_42
    iget-boolean v0, v0, Lz2/v;->c:Z

    if-eqz v0, :cond_51

    if-eqz v3, :cond_51

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v2

    goto :goto_65

    :cond_51
    iget-object v0, v6, Lo3/g;->a:Lo3/g$e0;

    if-eqz v0, :cond_17c

    invoke-virtual {v6}, Lo3/g;->a()Lo3/g$a;

    move-result-object v0

    iget v0, v0, Lo3/g$a;->c:F

    iget-object v2, v6, Lo3/g;->a:Lo3/g$e0;

    if-eqz v2, :cond_176

    invoke-virtual {v6}, Lo3/g;->a()Lo3/g$a;

    move-result-object v2

    iget v2, v2, Lo3/g$a;->d:F

    :goto_65
    iget-object v8, v5, Lh3/l;->e:Li3/f;

    iget-object v9, v5, Lh3/l;->d:Li3/g;

    sget-object v10, Li3/g;->c:Li3/g;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    const/4 v11, 0x0

    if-eqz v10, :cond_8f

    const/high16 v8, 0x44000000    # 512.0f

    cmpl-float v9, v0, v11

    if-lez v9, :cond_7a

    move v9, v0

    goto :goto_7c

    :cond_7a
    const/high16 v9, 0x44000000    # 512.0f

    :goto_7c
    cmpl-float v10, v2, v11

    if-lez v10, :cond_81

    move v8, v2

    :cond_81
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_a9

    :cond_8f
    iget-object v10, v9, Li3/g;->a:Li3/a;

    iget-object v9, v9, Li3/g;->b:Li3/a;

    invoke-static {v10, v8}, Lm3/i;->a(Li3/a;Li3/f;)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-static {v9, v8}, Lm3/i;->a(Li3/a;Li3/f;)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v10, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v10, v9

    :goto_a9
    iget-object v8, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    iget-object v9, v10, Lcc/j;->b:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    cmpl-float v10, v0, v11

    if-lez v10, :cond_e3

    cmpl-float v12, v2, v11

    if-lez v12, :cond_e3

    iget-object v12, v5, Lh3/l;->e:Li3/f;

    div-float/2addr v8, v0

    div-float/2addr v9, v2

    invoke-virtual {v12}, Ljava/lang/Enum;->ordinal()I

    move-result v12

    if-eqz v12, :cond_d8

    if-ne v12, v4, :cond_d2

    invoke-static {v8, v9}, Ljava/lang/Math;->min(FF)F

    move-result v8

    goto :goto_dc

    :cond_d2
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_d8
    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    :goto_dc
    mul-float v9, v8, v0

    float-to-int v9, v9

    mul-float v8, v8, v2

    float-to-int v8, v8

    goto :goto_f0

    :cond_e3
    invoke-static {v8}, La4/b;->m(F)I

    move-result v8

    invoke-static {v9}, La4/b;->m(F)I

    move-result v9

    move/from16 v23, v9

    move v9, v8

    move/from16 v8, v23

    :goto_f0
    if-nez v3, :cond_10a

    if-lez v10, :cond_10a

    cmpl-float v3, v2, v11

    if-lez v3, :cond_10a

    iget-object v3, v6, Lo3/g;->a:Lo3/g$e0;

    if-eqz v3, :cond_104

    new-instance v10, Lo3/g$a;

    invoke-direct {v10, v11, v11, v0, v2}, Lo3/g$a;-><init>(FFFF)V

    iput-object v10, v3, Lo3/g$q0;->o:Lo3/g$a;

    goto :goto_10a

    :cond_104
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10a
    :goto_10a
    iget-object v0, v6, Lo3/g;->a:Lo3/g$e0;

    if-eqz v0, :cond_170

    const-string v2, "100%"

    invoke-static {v2}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v3

    iput-object v3, v0, Lo3/g$e0;->r:Lo3/g$o;

    iget-object v0, v6, Lo3/g;->a:Lo3/g$e0;

    if-eqz v0, :cond_16a

    invoke-static {v2}, Lo3/j;->t(Ljava/lang/String;)Lo3/g$o;

    move-result-object v2

    iput-object v2, v0, Lo3/g$e0;->s:Lo3/g$o;

    iget-object v0, v5, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    invoke-static {v0}, Lm3/i;->b(Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap$Config;

    move-result-object v0

    invoke-static {v9, v8, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v2, v5, Lh3/l;->l:Lh3/m;

    const-string v3, "coil#css"

    iget-object v2, v2, Lh3/m;->a:Ljava/util/Map;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lh3/m$b;

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v3, Lo3/f;

    invoke-direct {v3}, Lo3/f;-><init>()V

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getHeight()I

    move-result v8

    int-to-float v8, v8

    new-instance v9, Lo3/g$a;

    invoke-direct {v9, v11, v11, v7, v8}, Lo3/g$a;-><init>(FFFF)V

    iput-object v9, v3, Lo3/f;->b:Lo3/g$a;

    new-instance v7, Lo3/h;

    invoke-direct {v7, v2}, Lo3/h;-><init>(Landroid/graphics/Canvas;)V

    invoke-virtual {v7, v6, v3}, Lo3/h;->J(Lo3/g;Lo3/f;)V

    new-instance v2, Lz2/e;

    iget-object v3, v5, Lh3/l;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v5, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v2, v5, v4}, Lz2/e;-><init>(Landroid/graphics/drawable/Drawable;Z)V

    return-object v2

    :cond_16a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_170
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_176
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_182
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_188
    move-object v3, v0

    goto :goto_18c

    :catchall_18a
    move-exception v0

    goto :goto_188

    :goto_18c
    :try_start_18c
    throw v3
    :try_end_18d
    .catchall {:try_start_18c .. :try_end_18d} :catchall_18d

    :catchall_18d
    move-exception v0

    invoke-static {v2, v3}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_192
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Ltg/a;

    iget-object v0, v0, Ltg/h;->b:Lpc/a;

    if-eqz v0, :cond_19d

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_19d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1a0
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lsh/g2;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    sget-object v3, Log/a0;->c:Ljava/util/List;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->f()[I

    move-result-object v4

    array-length v5, v4

    if-nez v5, :cond_1e6

    move-object v4, v3

    check-cast v4, Ljava/lang/Iterable;

    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1cc
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Log/a0$a;

    iget v6, v6, Log/a0$a;->a:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1cc

    :cond_1e2
    invoke-virtual {v2, v5}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    goto :goto_1ef

    :cond_1e6
    invoke-static {v4}, Ldc/k;->B([I)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v2, v4}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    :goto_1ef
    new-instance v5, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v6, 0x7f130334

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lah/m2;

    const/16 v7, 0x10

    invoke-direct {v6, v0, v7}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/4 v7, 0x4

    invoke-direct {v5, v4, v6, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_20d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_250

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/a0$a;

    iget-object v6, v4, Log/a0$a;->d:Ljava/lang/String;

    iget v8, v4, Log/a0$a;->a:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    move v9, v8

    new-instance v8, Lmg/s;

    invoke-direct {v8, v7, v2, v4}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    new-instance v9, Lah/l4;

    const/4 v10, 0x7

    invoke-direct {v9, v10, v2, v4}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v22, 0xfbfa

    const/4 v4, 0x4

    const/4 v7, 0x0

    move-object/from16 v21, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v7, 0x4

    goto :goto_20d

    :cond_250
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1304b7

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/16 v3, 0x132

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v3, Lag/a;

    const/16 v4, 0x9

    invoke-direct {v3, v4, v2, v0}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v22, 0xffbe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v0, v0, Lsh/g2;->a:Landroid/app/Activity;

    invoke-virtual {v5, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_28c
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    iget-object v2, v0, Lsh/q1;->e:Lnh/u;

    iget-object v3, v2, Lnh/u;->l:Lnh/h;

    iget-object v3, v3, Lnh/h;->a:Lfg/c;

    if-eqz v3, :cond_2a7

    new-instance v5, Lxg/c;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v6, Lnh/k;

    invoke-direct {v6, v0, v4}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v5, v2, v3, v6}, Lxg/c;-><init>(Landroid/app/Activity;Lfg/c;Lpc/l;)V

    invoke-virtual {v5}, Lxg/c;->d()V

    :cond_2a7
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2aa
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lsh/r;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->g:Lah/q5;

    iget-object v0, v0, Lsh/r;->a:Lng/h;

    iget-object v5, v4, Lah/q5;->b:Lag/z;

    iget v5, v5, Lag/z;->a:I

    if-nez v5, :cond_2be

    goto :goto_31c

    :cond_2be
    iget-object v5, v4, Lah/q5;->b:Lag/z;

    invoke-virtual {v5}, Lag/z;->e()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2cf
    :goto_2cf
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_300

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lag/z$a;

    iget-object v9, v8, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v9, Lah/q5$a;

    iget-object v9, v9, Lah/q5$a;->a:Lfg/c;

    iget-object v9, v9, Lfg/c;->i:Ljava/lang/String;

    iget-object v10, v0, Lng/h;->a:Ljava/lang/String;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2cf

    iget-object v8, v8, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v8, Lah/q5$a;

    iget-object v8, v8, Lah/q5$a;->a:Lfg/c;

    iget-wide v8, v8, Lfg/c;->g:J

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v10

    cmp-long v12, v8, v10

    if-nez v12, :cond_2cf

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2cf

    :cond_300
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31c

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_30a
    if-ge v2, v0, :cond_31c

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v2, v2, 0x1

    check-cast v5, Lag/z$a;

    iget-object v7, v4, Lah/q5;->b:Lag/z;

    iget-object v5, v5, Lag/z$a;->a:Ljava/lang/Object;

    invoke-virtual {v7, v5, v3}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_30a

    :cond_31c
    :goto_31c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_31f
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez v2, :cond_328

    goto :goto_329

    :cond_328
    move-object v3, v2

    :goto_329
    const/4 v2, 0x3

    invoke-virtual {v3, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_336
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    iget-object v0, v0, Lqh/a;->c:Lmg/s;

    sget-object v2, Log/a0;->a:Log/a0;

    const/16 v2, 0x1a

    invoke-static {v2}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    invoke-virtual {v0, v2}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_34e
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    invoke-virtual {v0}, Loh/k4;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_358
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Ljh/j;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2, v0}, Lah/d5;->e(Ljh/j;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_369
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Loh/i1;

    invoke-virtual {v0}, Loh/i1;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_373
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    const-wide v4, 0x727000000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lah/e2;->e:Lah/i0;

    iput-boolean v2, v3, Lah/i0;->d:Z

    if-eqz v0, :cond_3a9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_3a9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3ac
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    sget v2, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->l:I

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;

    invoke-direct {v2, v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;-><init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    return-object v2

    :pswitch_3b8
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v0, v4}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3c2
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/StudioActivity;

    sget v2, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3ce
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-static {}, Lvh/p;->h()Z

    move-result v0

    if-eqz v0, :cond_3e1

    const-string v0, "net"

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b(Ljava/lang/String;)V

    goto :goto_3ec

    :cond_3e1
    const/4 v6, 0x0

    const/16 v7, 0x1c

    const-string v3, "net"

    const/16 v4, 0x8f3

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    :goto_3ec
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, 0x19d4099f116L

    cmp-long v0, v3, v5

    if-lez v0, :cond_40d

    const-string v0, "time"

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b(Ljava/lang/String;)V

    goto :goto_418

    :cond_40d
    const/4 v6, 0x0

    const/16 v7, 0x1c

    const-string v3, "time"

    const/16 v4, 0x5cd

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    :goto_418
    sget-object v0, Log/a0;->c:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    instance-of v3, v0, Ljava/util/Collection;

    if-eqz v3, :cond_42a

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_42a

    goto :goto_44a

    :cond_42a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_42e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_44a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Log/a0$a;

    iget-boolean v3, v3, Log/a0$a;->n:Z

    if-eqz v3, :cond_42e

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const-string v3, "cache"

    const/16 v4, 0x163

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    goto :goto_44f

    :cond_44a
    :goto_44a
    const-string v0, "cache"

    invoke-virtual {v2, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b(Ljava/lang/String;)V

    :goto_44f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_452
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    sget v3, Ljg/a;->b:I

    or-int/lit8 v3, v3, 0x40

    sget v5, Ljg/a;->b:I

    if-eq v3, v5, :cond_46d

    sput v3, Ljg/a;->b:I

    sget-object v3, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v3, Lbg/d;

    const/4 v5, 0x2

    invoke-direct {v3, v5}, Lbg/d;-><init>(I)V

    invoke-static {v3}, Lah/d1;->b(Lpc/l;)V

    :cond_46d
    sget-object v3, Lkg/f3;->p:Lcg/z;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/b;->a:Ldh/j;

    if-eqz v0, :cond_477

    invoke-virtual {v0}, Ldh/j;->d()Z

    move-result v2

    :cond_477
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lah/p2;->k(Z)V

    new-instance v0, Lah/a4;

    invoke-direct {v0}, Lah/a4;-><init>()V

    invoke-virtual {v0}, Lah/a4;->b()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_496
    iget-object v0, v1, Ldh/g;->b:Ljava/lang/Object;

    check-cast v0, Ldh/j;

    iget-object v0, v0, Ldh/j;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/j$a;

    invoke-virtual {v0}, Ldh/j$a;->a()Ldh/e;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_4a8
    .packed-switch 0x0
        :pswitch_496
        :pswitch_452
        :pswitch_3ce
        :pswitch_3c2
        :pswitch_3b8
        :pswitch_3ac
        :pswitch_373
        :pswitch_369
        :pswitch_358
        :pswitch_34e
        :pswitch_336
        :pswitch_31f
        :pswitch_2aa
        :pswitch_28c
        :pswitch_1a0
        :pswitch_192
    .end packed-switch
.end method

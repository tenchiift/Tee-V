###### Class gh.k (gh.k)
.class public final synthetic Lgh/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lgh/k;->a:I

    iput-object p1, p0, Lgh/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lgh/k;->a:I

    const/4 v1, 0x3

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, Lgh/k;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_22e

    check-cast v6, Lvh/r0;

    invoke-virtual {v6}, Lvh/r0;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14
    check-cast v6, Lsh/q4;

    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, v6, Lsh/q4;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-boolean v3, Lvh/m1;->a:Z

    const/16 v3, 0x60

    invoke-static {v3}, Lvh/m1;->m(I)I

    move-result v3

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Ltd/a;

    invoke-direct {v3, v1}, Ltd/a;-><init>(Landroid/content/Context;)V

    const/16 v6, 0x36b

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ltd/a;->c(Ljava/lang/Integer;)V

    invoke-virtual {v3, v2}, Ltd/a;->b(I)V

    const/16 v2, 0x30

    int-to-float v2, v2

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v5, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    iput v1, v3, Ltd/a;->d:I

    iget-object v2, v3, Ltd/a;->f:Landroid/graphics/Rect;

    invoke-virtual {v2, v4, v4, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v3}, Ltd/a;->a()Ltd/a$a;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v2, 0x44ffffff    # 2047.9999f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x18

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    return-object v0

    :pswitch_7c
    check-cast v6, Landroid/app/Dialog;

    const v0, 0x7f0a05a1

    invoke-virtual {v6, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0

    :pswitch_86
    check-cast v6, Lsh/r;

    iget-object v9, v6, Lsh/r;->b:Landroid/app/Activity;

    iget-object v0, v6, Lsh/r;->a:Lng/h;

    iget-object v11, v0, Lng/h;->k:Lfg/c;

    if-nez v11, :cond_93

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_da

    :cond_93
    new-instance v10, Lah/m2;

    const/16 v0, 0xf

    invoke-direct {v10, v6, v0}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v12, Lch/l;

    invoke-direct {v12, v6, v1}, Lch/l;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Ljava/util/ArrayList;

    sget-object v0, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v0, v11, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, v5}, Lvh/e1;->d(Ljava/lang/String;Z)Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v7, Lsh/p;

    invoke-direct/range {v7 .. v12}, Lsh/p;-><init>(Ljava/util/ArrayList;Landroid/app/Activity;Lpc/a;Lfg/c;Lpc/p;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_cd

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_d8

    :cond_cd
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v7, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_d8
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_da
    return-object v0

    :pswitch_db
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;->d:I

    invoke-virtual {v6}, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v0

    const/high16 v1, -0x40000000    # -2.0f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-static {v0, v2, v1}, Ll0/a;->c(IFI)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    return-object v0

    :pswitch_f4
    check-cast v6, Loh/k4;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    const-string v2, "hor"

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v6, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v4}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_107
    check-cast v6, Loh/d4;

    iget-object v0, v6, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_10e

    move-object v0, v3

    :cond_10e
    const/4 v1, 0x6

    invoke-static {v6, v0, v3, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_115
    check-cast v6, Loh/i2;

    new-instance v0, Lsh/x;

    iget-object v2, v6, Loh/i2;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Lah/w0;

    invoke-direct {v2, v1, v6, v0}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_129
    check-cast v6, Loh/n1;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_146
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    invoke-virtual {v2}, Lng/c;->p()Lah/r;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_146

    :cond_15a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_15e
    :goto_15e
    if-ge v4, v0, :cond_181

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v4, 0x1

    check-cast v2, Lah/r;

    iget-object v3, v2, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15e

    iput-object v5, v2, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v2, Lcc/r;->a:Lcc/r;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Lah/v1;->m()V

    goto :goto_15e

    :cond_181
    new-instance v7, Loh/n1;

    iget-object v8, v6, Loh/n1;->a:Landroid/app/Activity;

    iget-object v11, v6, Loh/n1;->d:Lpc/a;

    const/4 v12, 0x0

    const/16 v13, 0x20

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v13}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_192
    check-cast v6, Lng/i;

    iget-object v0, v6, Lng/i;->i:Lah/c;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_1dd

    if-eq v0, v5, :cond_1cf

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1c1

    packed-switch v0, :pswitch_data_24c

    goto :goto_1ea

    :pswitch_1a5
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300ae

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1ea

    :pswitch_1b3
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300b7

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1ea

    :cond_1c1
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300bb

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1ea

    :cond_1cf
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300ba

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1ea

    :cond_1dd
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300b8

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1ea
    return-object v3

    :pswitch_1eb
    check-cast v6, Lah/z3;

    invoke-virtual {v6}, Lah/z3;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1f3
    check-cast v6, Lstudio/scillarium/ottnavigator/f;

    iput-boolean v5, v6, Lstudio/scillarium/ottnavigator/f;->h:Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1fa
    check-cast v6, Lstudio/scillarium/ottnavigator/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v6}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lsh/x;

    invoke-direct {v1, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Llh/u;

    const/4 v4, 0x7

    invoke-direct {v2, v0, v1, v3, v4}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_215
    check-cast v6, Log/a0$a;

    sget-object v0, Log/a0;->a:Log/a0;

    iget v0, v6, Log/a0$a;->a:I

    invoke-static {v0, v5}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v0

    if-eqz v0, :cond_22b

    new-instance v0, Lgh/l;

    const/16 v1, 0x1d

    invoke-direct {v0, v3, v4, v6, v1}, Lgh/l;-><init>(Lpc/l;ZLog/a0$a;I)V

    invoke-virtual {v0}, Lgh/l;->run()V

    :cond_22b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_22e
    .packed-switch 0x0
        :pswitch_215
        :pswitch_1fa
        :pswitch_1f3
        :pswitch_1eb
        :pswitch_192
        :pswitch_129
        :pswitch_115
        :pswitch_107
        :pswitch_f4
        :pswitch_db
        :pswitch_86
        :pswitch_7c
        :pswitch_14
    .end packed-switch

    :pswitch_data_24c
    .packed-switch 0x13
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1a5
        :pswitch_1a5
    .end packed-switch
.end method

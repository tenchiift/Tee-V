###### Class rh.m (rh.m)
.class public final Lrh/m;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(IIIIDDDILcom/unity3d/services/core/configuration/b;Landroid/view/View;Landroid/widget/FrameLayout;)V
    .registers 32

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p3

    move/from16 v3, p10

    move-object/from16 v4, p11

    const/4 v5, 0x1

    if-le v0, v5, :cond_18f

    if-gt v1, v5, :cond_11

    goto/16 :goto_18f

    :cond_11
    sget-object v6, Lkg/v0$a;->e:Ldc/v;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v6, 0x0

    int-to-double v7, v6

    sub-double v9, p6, v7

    sub-double/2addr v9, v7

    sub-double v11, p8, v7

    sub-double/2addr v11, v7

    div-double v7, v9, v11

    sget-object v13, Lag/g0;->c:Lcc/n;

    sget-boolean v13, Lvh/m1;->a:Z

    sget-object v13, Lkg/g3;->v1:Lkg/g3;

    invoke-virtual {v13, v5}, Lkg/g3;->t(Z)J

    move-result-wide v13

    long-to-int v14, v13

    invoke-static {v14}, Lvh/m1;->m(I)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    if-eqz v13, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v14, 0x0

    :goto_40
    if-eqz v14, :cond_58

    invoke-virtual {v14}, Ljava/lang/Number;->intValue()I

    move-result v13

    if-gez v13, :cond_53

    add-int/lit8 v13, v13, 0x64

    int-to-double v13, v13

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    div-double/2addr v13, v15

    mul-double v9, v9, v13

    mul-double v11, v11, v13

    goto :goto_58

    :cond_53
    mul-int/lit8 v13, v13, 0x2

    int-to-double v13, v13

    sub-double/2addr v9, v13

    sub-double/2addr v11, v13

    :cond_58
    :goto_58
    const/16 v13, 0x780

    const/16 v14, 0x438

    packed-switch v3, :pswitch_data_190

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, " is unsupported as scaling mode"

    invoke-static {v3, v1}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_6b
    const-wide v7, 0x3fe999999999999aL    # 0.8

    mul-double v13, v9, v7

    mul-double v7, v7, v11

    goto :goto_ce

    :pswitch_75
    int-to-double v7, v14

    div-double v7, v11, v7

    const/16 v3, 0x78

    int-to-double v14, v3

    mul-double v7, v7, v14

    add-double/2addr v7, v11

    int-to-double v13, v13

    div-double v13, v9, v13

    const/16 v3, 0xf0

    move-wide/from16 p6, v7

    int-to-double v6, v3

    mul-double v13, v13, v6

    add-double/2addr v13, v9

    move-wide/from16 v7, p6

    goto :goto_ce

    :pswitch_8c
    int-to-double v6, v14

    div-double v6, v11, v6

    const-wide v13, 0x4075400000000000L    # 340.0

    mul-double v6, v6, v13

    const/4 v3, 0x3

    int-to-double v13, v3

    div-double v13, v6, v13

    mul-double v13, v13, p4

    add-double/2addr v13, v9

    add-double v7, v11, v6

    goto :goto_ce

    :pswitch_a0
    int-to-double v6, v13

    div-double v6, v9, v6

    const-wide v13, 0x4071800000000000L    # 280.0

    mul-double v6, v6, v13

    add-double v13, v9, v6

    div-double v16, v9, p4

    div-double v6, v6, p4

    add-double v7, v6, v16

    goto :goto_ce

    :pswitch_b3
    const-wide v6, 0x3ff3333333333333L    # 1.2

    mul-double v13, v9, v6

    div-double v16, v9, p4

    mul-double v7, v16, v6

    goto :goto_ce

    :goto_bf
    :pswitch_bf
    div-double v7, v9, p4

    move-wide v13, v9

    goto :goto_ce

    :pswitch_c3
    move-wide v13, v9

    :goto_c4
    move-wide v7, v11

    goto :goto_ce

    :pswitch_c6
    cmpg-double v3, v7, p4

    if-gez v3, :cond_cb

    goto :goto_bf

    :cond_cb
    mul-double v13, v11, p4

    goto :goto_c4

    :goto_ce
    if-eqz v4, :cond_ee

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {v4, v3, v6}, Lcom/unity3d/services/core/configuration/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcc/j;

    iget-object v4, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    :cond_ee
    invoke-virtual/range {p12 .. p12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    int-to-double v5, v0

    mul-double v5, v5, v13

    move/from16 v0, p2

    move-wide/from16 p7, v5

    int-to-double v4, v0

    div-double v5, p7, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v0, v4

    iput v0, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-double v4, v1

    mul-double v4, v4, v7

    int-to-double v0, v2

    div-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual/range {p13 .. p13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {v9, v10, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v1, v4

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int v1, p1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v1, v1

    mul-double v1, v1, p4

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    sub-double/2addr v7, v1

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    sget-object v2, Lkg/g3;->p4:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v2, v4

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/4 v15, 0x0

    iput v15, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v15, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v15, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v15, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v4, Ljava/lang/ref/WeakReference;

    move-object/from16 v5, p12

    invoke-direct {v4, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v6, Lrh/l;

    move-object/from16 p2, p13

    move-object/from16 p3, v0

    move-object/from16 p5, v3

    move-object/from16 p1, v4

    move-object/from16 p4, v5

    move-object/from16 p0, v6

    invoke-direct/range {p0 .. p5}, Lrh/l;-><init>(Ljava/lang/ref/WeakReference;Landroid/widget/FrameLayout;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, p0

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_184

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_184
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_18f
    :goto_18f
    return-void

    :pswitch_data_190
    .packed-switch 0x1
        :pswitch_c6
        :pswitch_c3
        :pswitch_bf
        :pswitch_b3
        :pswitch_a0
        :pswitch_8c
        :pswitch_75
        :pswitch_6b
    .end packed-switch
.end method

.method public static b(Landroid/widget/TextView;I)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RtlHardcoded"
        }
    .end annotation

    if-nez p1, :cond_8

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    packed-switch p1, :pswitch_data_5e

    goto :goto_2f

    :pswitch_12
    const/16 p1, 0x51

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_2f

    :pswitch_17
    const/16 p1, 0x31

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_2f

    :pswitch_1c
    const/16 p1, 0x33

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_2f

    :pswitch_21
    const/16 p1, 0x53

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_2f

    :pswitch_26
    const/16 p1, 0x55

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    goto :goto_2f

    :pswitch_2b
    const/16 p1, 0x35

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :goto_2f
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p1, Lkg/g3;->s3:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_4d

    sget-boolean p1, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0402b2

    invoke-static {v1, p1}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void

    :cond_4d
    sget-boolean p1, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0402b3

    invoke-static {v1, p1}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_2b
        :pswitch_26
        :pswitch_21
        :pswitch_1c
        :pswitch_17
        :pswitch_12
    .end packed-switch
.end method

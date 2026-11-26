###### Class ah.f0 (ah.f0)
.class public final synthetic Lah/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/f0;->a:I

    iput-object p1, p0, Lah/f0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 68

    move-object/from16 v0, p0

    iget v1, v0, Lah/f0;->a:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    iget-object v6, v0, Lah/f0;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_6e4

    check-cast v6, Lvh/r0;

    invoke-virtual {v6}, Lvh/r0;->e()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15
    check-cast v6, Lvg/m0;

    invoke-virtual {v6}, Lvg/m0;->O()Lvg/g0;

    move-result-object v1

    return-object v1

    :pswitch_1c
    move-object v2, v6

    check-cast v2, Lsh/p3;

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lsh/p3;->h(Lsh/p3;Lng/c;Lng/e;Ljava/lang/Object;Lsh/n3;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2b
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->U:I

    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    int-to-float v2, v4

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07053f

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    mul-float v3, v3, v2

    sub-float/2addr v1, v3

    float-to-double v1, v1

    const-wide/high16 v3, 0x3fe2000000000000L    # 0.5625

    mul-double v1, v1, v3

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_4e
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->u:I

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_59

    goto :goto_5a

    :cond_59
    move-object v2, v1

    :goto_5a
    iget-object v1, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v1}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object v1

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_6d
    check-cast v6, Lqh/a;

    sget-object v1, Log/a0;->a:Log/a0;

    const/16 v1, 0x52

    invoke-static {v1}, Llg/a;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v2

    if-nez v2, :cond_80

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_9e

    :cond_80
    new-instance v3, Log/a0$a;

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v1, v4, v2}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    iget v1, v3, Log/a0$a;->a:I

    const-string v2, ".playlist"

    invoke-static {v1, v2}, Lcom/applovin/impl/v8;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Log/a0$a;->e:Ljava/lang/String;

    new-instance v2, Loh/i2;

    iget-object v4, v6, Lqh/a;->a:Landroid/app/Activity;

    iget-object v5, v6, Lqh/a;->b:Loh/h3;

    invoke-direct {v2, v4, v5, v1, v3}, Loh/i2;-><init>(Landroid/app/Activity;Loh/h3;Ljava/lang/String;Log/a0$a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_9e
    return-object v1

    :pswitch_9f
    check-cast v6, Loh/k4;

    sget-object v1, Lkg/f3;->v:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v2

    xor-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lkg/g3;->z4:Lkg/g3;

    invoke-virtual {v1, v5}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_c5

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1, v5}, Lkg/g3;->l(Z)Z

    move-result v4

    xor-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2, v1, v4}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_c5
    iget-object v1, v6, Loh/k4;->a:Loh/d4;

    invoke-virtual {v1, v3}, Loh/d4;->X(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_cd
    check-cast v6, Lah/b0;

    const-string v1, "prov"

    invoke-virtual {v6, v1}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_d7
    check-cast v6, Loh/h3;

    invoke-virtual {v6}, Loh/h3;->r()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_df
    check-cast v6, Loh/p1;

    invoke-virtual {v6}, Loh/p1;->V()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_e7
    check-cast v6, Loh/n1;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, v6, Loh/n1;->b:Lng/c;

    const/16 v4, 0x32

    invoke-static {v1, v2, v3, v4}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_107
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-virtual {v4}, Lng/e;->q()Lah/m1;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_107

    :cond_11b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_11f
    :goto_11f
    if-ge v3, v1, :cond_149

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lah/m1;

    iget-object v5, v4, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11f

    iput-object v7, v4, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v4, Lcc/r;->a:Lcc/r;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->i:Lah/v1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lag/g0;->c:Lcc/n;

    iget-object v4, v4, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v4}, Lah/v1$a;->a()V

    goto :goto_11f

    :cond_149
    new-instance v7, Loh/n1;

    iget-object v8, v6, Loh/n1;->a:Landroid/app/Activity;

    iget-object v9, v6, Loh/n1;->b:Lng/c;

    iget-object v11, v6, Loh/n1;->d:Lpc/a;

    const/4 v12, 0x0

    const/16 v13, 0x20

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v13}, Loh/n1;-><init>(Landroid/app/Activity;Lng/c;Ljava/lang/Object;Lpc/a;Ljh/r;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15b
    check-cast v6, Lkotlin/jvm/internal/w;

    iget-boolean v1, v6, Lkotlin/jvm/internal/w;->a:Z

    xor-int/2addr v1, v5

    iput-boolean v1, v6, Lkotlin/jvm/internal/w;->a:Z

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_165
    check-cast v6, Landroid/app/Activity;

    new-instance v7, Lkg/z0;

    new-instance v9, Lah/w2;

    const/16 v1, 0xe

    invoke-direct {v9, v1}, Lah/w2;-><init>(I)V

    const/16 v8, 0xa

    new-array v10, v8, [Lkg/z0;

    sget-boolean v11, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v11, :cond_179

    goto :goto_1c4

    :cond_179
    new-instance v12, Lkg/z0;

    new-instance v14, Lcg/f;

    const/16 v2, 0xf

    invoke-direct {v14, v2}, Lcg/f;-><init>(I)V

    new-instance v11, Lcg/g;

    const/16 v13, 0xc

    invoke-direct {v11, v13}, Lcg/g;-><init>(I)V

    new-instance v13, Lah/z2;

    invoke-direct {v13, v2}, Lah/z2;-><init>(I)V

    new-instance v2, Lfh/d;

    const/16 v15, 0xd

    invoke-direct {v2, v15}, Lfh/d;-><init>(I)V

    const/16 v34, 0x0

    const v35, 0x7f6fed

    move-object/from16 v25, v13

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v28, v2

    move-object/from16 v17, v11

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    move-object v2, v12

    :goto_1c4
    aput-object v2, v10, v3

    new-instance v2, Lkg/y2;

    invoke-direct {v2}, Lkg/y2;-><init>()V

    aput-object v2, v10, v5

    new-instance v2, Lkg/h1;

    invoke-direct {v2}, Lkg/h1;-><init>()V

    aput-object v2, v10, v4

    new-instance v2, Lkg/k2;

    invoke-direct {v2}, Lkg/k2;-><init>()V

    const/4 v11, 0x3

    aput-object v2, v10, v11

    new-instance v2, Lkg/d2;

    invoke-direct {v2}, Lkg/d2;-><init>()V

    const/4 v11, 0x4

    aput-object v2, v10, v11

    new-instance v12, Lkg/i1;

    sget-object v21, Lkg/g3;->x4:Lkg/g3;

    new-instance v13, Lkg/z0;

    new-instance v15, Lbg/d;

    const/16 v2, 0x18

    invoke-direct {v15, v2}, Lbg/d;-><init>(I)V

    new-instance v2, Lcg/g;

    const/4 v11, 0x7

    invoke-direct {v2, v11}, Lcg/g;-><init>(I)V

    new-instance v11, Lfh/d;

    const/16 v14, 0x1b

    invoke-direct {v11, v14}, Lfh/d;-><init>(I)V

    const/16 v35, 0x0

    const v36, 0x77fd6d

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v34, 0x0

    move-object/from16 v18, v2

    move-object/from16 v23, v11

    invoke-direct/range {v13 .. v36}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    sget-object v22, Lkg/g3;->v4:Lkg/g3;

    new-instance v14, Lkg/z0;

    new-instance v2, Lcg/i;

    const/16 v11, 0x18

    invoke-direct {v2, v11}, Lcg/i;-><init>(I)V

    new-instance v11, Lah/t;

    const/16 v15, 0x17

    invoke-direct {v11, v15}, Lah/t;-><init>(I)V

    new-instance v15, Lah/s1;

    const/16 v38, 0x0

    const/16 v3, 0x1c

    invoke-direct {v15, v3}, Lah/s1;-><init>(I)V

    new-instance v3, Lah/t1;

    const/16 v39, 0x2

    const/16 v4, 0x1a

    invoke-direct {v3, v4}, Lah/t1;-><init>(I)V

    const/16 v36, 0x0

    const v37, 0x6fed6d

    move-object/from16 v24, v15

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x1

    move-object/from16 v16, v2

    move-object/from16 v27, v3

    move-object/from16 v19, v11

    invoke-direct/range {v14 .. v37}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v40, Lkg/z0;

    new-instance v2, Lah/d4;

    const/16 v3, 0x1b

    invoke-direct {v2, v3}, Lah/d4;-><init>(I)V

    sget-object v48, Lkg/g3;->u1:Lkg/g3;

    new-instance v3, Lah/v4;

    invoke-direct {v3, v4}, Lah/v4;-><init>(I)V

    const/16 v62, 0x0

    const v63, 0x6fef7d

    const/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x1

    move-object/from16 v42, v2

    move-object/from16 v53, v3

    invoke-direct/range {v40 .. v63}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v41, Lkg/z0;

    new-instance v2, Lah/m5;

    const/16 v3, 0x1b

    invoke-direct {v2, v3}, Lah/m5;-><init>(I)V

    new-instance v3, Lah/c4;

    const/16 v4, 0x19

    invoke-direct {v3, v4}, Lah/c4;-><init>(I)V

    new-instance v4, Lcg/i;

    invoke-direct {v4, v8}, Lcg/i;-><init>(I)V

    new-instance v8, Lah/o5;

    const/16 v11, 0x1c

    invoke-direct {v8, v11}, Lah/o5;-><init>(I)V

    new-instance v11, Lah/f;

    const/16 v15, 0x19

    invoke-direct {v11, v15}, Lah/f;-><init>(I)V

    const/16 v63, 0x0

    const v64, 0x776fe5

    const/16 v42, 0x0

    const/16 v48, 0x0

    const/16 v53, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    move-object/from16 v43, v2

    move-object/from16 v45, v3

    move-object/from16 v46, v4

    move-object/from16 v54, v8

    move-object/from16 v57, v11

    invoke-direct/range {v41 .. v64}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v2, Lkg/t2;

    new-instance v3, Lch/a;

    const/16 v4, 0x19

    invoke-direct {v3, v4}, Lch/a;-><init>(I)V

    new-instance v4, Lch/b;

    const/16 v8, 0x1c

    invoke-direct {v4, v8}, Lch/b;-><init>(I)V

    invoke-direct {v2, v3, v4}, Lkg/t2;-><init>(Lpc/l;Lpc/l;)V

    sget-object v50, Lkg/g3;->R:Lkg/g3;

    new-instance v42, Lkg/z0;

    new-instance v3, Lbg/d;

    const/16 v4, 0x19

    invoke-direct {v3, v4}, Lbg/d;-><init>(I)V

    new-instance v4, Lah/t1;

    invoke-direct {v4, v1}, Lah/t1;-><init>(I)V

    new-instance v1, Lah/j;

    const/16 v8, 0x1b

    invoke-direct {v1, v8}, Lah/j;-><init>(I)V

    const/16 v64, 0x0

    const v65, 0x77fd6d

    const/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v54, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x1

    move-object/from16 v52, v1

    move-object/from16 v44, v3

    move-object/from16 v47, v4

    invoke-direct/range {v42 .. v65}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v43, Lkg/z0;

    new-instance v1, Lah/w2;

    const/16 v3, 0x1b

    invoke-direct {v1, v3}, Lah/w2;-><init>(I)V

    new-instance v3, Lcg/f;

    const/16 v4, 0x1c

    invoke-direct {v3, v4}, Lcg/f;-><init>(I)V

    new-instance v4, Lah/j;

    const/16 v8, 0x1a

    invoke-direct {v4, v8}, Lah/j;-><init>(I)V

    new-instance v8, Lah/w2;

    const/16 v11, 0x1a

    invoke-direct {v8, v11}, Lah/w2;-><init>(I)V

    const/16 v65, 0x0

    const v66, 0x776fed

    const/16 v44, 0x0

    const/16 v47, 0x0

    const/16 v50, 0x0

    const/16 v52, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const/16 v63, 0x1

    move-object/from16 v45, v1

    move-object/from16 v48, v3

    move-object/from16 v56, v4

    move-object/from16 v59, v8

    invoke-direct/range {v43 .. v66}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x7

    new-array v1, v1, [Lkg/z0;

    aput-object v13, v1, v38

    aput-object v14, v1, v5

    aput-object v40, v1, v39

    const/4 v3, 0x3

    aput-object v41, v1, v3

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const/4 v2, 0x5

    aput-object v42, v1, v2

    const/4 v2, 0x6

    aput-object v43, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    new-instance v14, Lcg/f;

    const/16 v1, 0x1b

    invoke-direct {v14, v1}, Lcg/f;-><init>(I)V

    new-instance v1, Lcg/g;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Lcg/g;-><init>(I)V

    new-instance v2, Lah/z2;

    const/16 v3, 0x1c

    invoke-direct {v2, v3}, Lah/z2;-><init>(I)V

    const v35, 0x77cfed

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x1

    move-object/from16 v17, v1

    move-object/from16 v25, v2

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x5

    aput-object v12, v10, v1

    new-instance v1, Lkg/q;

    invoke-direct {v1}, Lkg/q;-><init>()V

    const/4 v2, 0x6

    aput-object v1, v10, v2

    sget-object v1, Lkg/v0;->c:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v10, v2

    new-instance v1, Lkg/a1;

    invoke-direct {v1}, Lkg/a1;-><init>()V

    const/16 v2, 0x8

    aput-object v1, v10, v2

    new-instance v11, Lkg/f;

    new-instance v12, Lkg/z0;

    new-instance v14, Lch/a;

    const/4 v1, 0x3

    invoke-direct {v14, v1}, Lch/a;-><init>(I)V

    new-instance v1, Lbg/d;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lbg/d;-><init>(I)V

    new-instance v2, Lah/t;

    invoke-direct {v2, v5}, Lah/t;-><init>(I)V

    new-instance v3, Lah/t1;

    const/4 v4, 0x6

    invoke-direct {v3, v4}, Lah/t1;-><init>(I)V

    new-instance v4, Lah/c4;

    const/4 v8, 0x4

    invoke-direct {v4, v8}, Lah/c4;-><init>(I)V

    const v35, 0x7f6fcd

    const/16 v26, 0x0

    const/16 v32, 0x0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v25, v3

    move-object/from16 v28, v4

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v13, Lkg/z0;

    new-instance v15, Lah/d4;

    const/4 v1, 0x6

    invoke-direct {v15, v1}, Lah/d4;-><init>(I)V

    new-instance v1, Lah/v4;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lah/v4;-><init>(I)V

    new-instance v2, Lah/m5;

    const/4 v3, 0x5

    invoke-direct {v2, v3}, Lah/m5;-><init>(I)V

    const/16 v35, 0x0

    const v36, 0x7f7fed

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v25, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v18, v1

    move-object/from16 v29, v2

    invoke-direct/range {v13 .. v36}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v14, Lkg/z0;

    new-instance v1, Lah/g4;

    const/4 v2, 0x7

    invoke-direct {v1, v2}, Lah/g4;-><init>(I)V

    new-instance v2, Lah/n5;

    const/4 v3, 0x7

    invoke-direct {v2, v3}, Lah/n5;-><init>(I)V

    new-instance v3, Lah/s1;

    const/4 v4, 0x6

    invoke-direct {v3, v4}, Lah/s1;-><init>(I)V

    new-instance v4, Lah/o5;

    const/4 v8, 0x7

    invoke-direct {v4, v8}, Lah/o5;-><init>(I)V

    const/16 v36, 0x0

    const v37, 0x7f6fed

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v16, v1

    move-object/from16 v19, v2

    move-object/from16 v27, v3

    move-object/from16 v30, v4

    invoke-direct/range {v14 .. v37}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v40, Lkg/z0;

    new-instance v1, Lah/f;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lah/f;-><init>(I)V

    new-instance v2, Lch/a;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Lch/a;-><init>(I)V

    new-instance v3, Lch/b;

    const/4 v4, 0x6

    invoke-direct {v3, v4}, Lch/b;-><init>(I)V

    new-instance v4, Lbg/d;

    const/4 v8, 0x5

    invoke-direct {v4, v8}, Lbg/d;-><init>(I)V

    const v63, 0x7f6fed

    const/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v48, 0x0

    const/16 v57, 0x0

    const/16 v59, 0x0

    const/16 v61, 0x0

    move-object/from16 v42, v1

    move-object/from16 v45, v2

    move-object/from16 v53, v3

    move-object/from16 v56, v4

    invoke-direct/range {v40 .. v63}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v41, Lkg/z0;

    new-instance v1, Lah/j;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lah/j;-><init>(I)V

    new-instance v2, Lah/w2;

    const/4 v3, 0x5

    invoke-direct {v2, v3}, Lah/w2;-><init>(I)V

    new-instance v3, Lcg/f;

    const/4 v4, 0x6

    invoke-direct {v3, v4}, Lcg/f;-><init>(I)V

    new-instance v4, Lch/b;

    invoke-direct {v4, v8}, Lch/b;-><init>(I)V

    const/16 v63, 0x0

    const v64, 0x7f6fed

    const/16 v42, 0x0

    const/16 v45, 0x0

    const/16 v53, 0x0

    const/16 v56, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    move-object/from16 v43, v1

    move-object/from16 v46, v2

    move-object/from16 v54, v3

    move-object/from16 v57, v4

    invoke-direct/range {v41 .. v64}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    sget-object v50, Lkg/g3;->w:Lkg/g3;

    new-instance v42, Lkg/z0;

    new-instance v1, Lah/j;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lah/j;-><init>(I)V

    new-instance v2, Lah/w2;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Lah/w2;-><init>(I)V

    new-instance v3, Lcg/f;

    const/4 v4, 0x5

    invoke-direct {v3, v4}, Lcg/f;-><init>(I)V

    const/16 v64, 0x0

    const v65, 0x77af7d

    const/16 v43, 0x0

    const/16 v46, 0x0

    const/16 v54, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v62, 0x1

    move-object/from16 v44, v1

    move-object/from16 v55, v2

    move-object/from16 v57, v3

    invoke-direct/range {v42 .. v65}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x6

    new-array v1, v1, [Lkg/z0;

    aput-object v12, v1, v38

    aput-object v13, v1, v5

    aput-object v14, v1, v39

    const/4 v2, 0x3

    aput-object v40, v1, v2

    const/4 v2, 0x4

    aput-object v41, v1, v2

    const/4 v2, 0x5

    aput-object v42, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    sget-object v2, Lkg/v0;->a:Lfh/e;

    sget-object v3, Ldc/u;->a:Ldc/u;

    if-eqz v2, :cond_535

    invoke-virtual {v2}, Lfh/e;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_535

    check-cast v2, Ljava/lang/Iterable;

    goto :goto_536

    :cond_535
    move-object v2, v3

    :goto_536
    invoke-static {v2, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v3, v1}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v25

    new-instance v13, Lcg/g;

    const/4 v1, 0x2

    invoke-direct {v13, v1}, Lcg/g;-><init>(I)V

    new-instance v15, Lah/z2;

    const/4 v2, 0x6

    invoke-direct {v15, v2}, Lah/z2;-><init>(I)V

    new-instance v2, Lfh/d;

    invoke-direct {v2, v1}, Lfh/d;-><init>(I)V

    new-instance v4, Lcg/i;

    invoke-direct {v4, v1}, Lcg/i;-><init>(I)V

    const/16 v33, 0x0

    const v34, 0x7fcfe5

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v16, v2

    move-object/from16 v24, v4

    invoke-direct/range {v11 .. v34}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/16 v1, 0x9

    aput-object v11, v10, v1

    invoke-static {v10}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {v1, v3}, Ldc/s;->l0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v21

    const/16 v29, 0x0

    const v30, 0x7fdffd

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    invoke-virtual {v7, v6, v7}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_5a8
    check-cast v6, Lstudio/scillarium/ottnavigator/i;

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_5b5

    invoke-virtual {v1}, Lc5/n1;->B()Z

    move-result v1

    goto :goto_5b6

    :cond_5b5
    const/4 v1, 0x1

    :goto_5b6
    if-ne v1, v5, :cond_5c6

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130417

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_5d3

    :cond_5c6
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130415

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_5d3
    return-object v1

    :pswitch_5d4
    check-cast v6, Lstudio/scillarium/ottnavigator/c;

    sget-object v1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    invoke-virtual {v6}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    iget-object v4, v6, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v4, :cond_5e4

    move-object v5, v2

    goto :goto_5e5

    :cond_5e4
    move-object v5, v4

    :goto_5e5
    iget-object v5, v5, Lstudio/scillarium/ottnavigator/c$d;->l:Landroid/widget/GridLayout;

    if-nez v4, :cond_5ea

    goto :goto_5eb

    :cond_5ea
    move-object v2, v4

    :goto_5eb
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->m:Landroid/widget/LinearLayout;

    invoke-direct {v1, v3, v6, v5, v2}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;-><init>(Landroidx/fragment/app/FragmentActivity;Lstudio/scillarium/ottnavigator/c;Landroid/widget/GridLayout;Landroid/widget/LinearLayout;)V

    return-object v1

    :pswitch_5f1
    check-cast v6, Lstudio/scillarium/ottnavigator/b;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {v6}, Lag/p;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_61d

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f13017d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x195c00000000L

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v2, v1, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v1, Lah/m2;

    invoke-direct {v1, v6, v5}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_61d
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_620
    check-cast v6, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    sget-object v1, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d:[Ljava/lang/String;

    new-instance v1, Landroid/content/UriMatcher;

    const/4 v2, -0x1

    invoke-direct {v1, v2}, Landroid/content/UriMatcher;-><init>(I)V

    iget-object v2, v6, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "search_suggest_query"

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "search_suggest_query/*"

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "search_suggest_shortcut"

    const/4 v5, 0x2

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "search_suggest_shortcut/*"

    invoke-virtual {v1, v2, v3, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v1

    :pswitch_65a
    check-cast v6, Lpc/a;

    sput-boolean v5, Lah/x3;->g:Z

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v1, v3

    sput-wide v1, Lah/x3;->e:J

    invoke-interface {v6}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_66f
    check-cast v6, Landroidx/fragment/app/FragmentActivity;

    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v6}, Lah/b3;->g(Landroidx/fragment/app/FragmentActivity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_679
    const/16 v38, 0x0

    check-cast v6, Ljava/util/List;

    new-instance v1, Lah/w;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lah/w;-><init>(I)V

    new-instance v3, Lcc/n;

    invoke-direct {v3, v1}, Lcc/n;-><init>(Lpc/a;)V

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_68e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6e0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    iget-object v6, v4, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_6a9

    goto :goto_6b1

    :cond_6a9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    :goto_6b1
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_6da

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    iget-object v6, v4, Lng/e;->d:Ljava/lang/String;

    if-eqz v6, :cond_6d3

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_6ca

    goto :goto_6d4

    :cond_6ca
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_6d4

    :cond_6d3
    move-object v6, v2

    :goto_6d4
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    :cond_6da
    const-string v6, "ie"

    invoke-virtual {v4, v6, v5}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_68e

    :cond_6e0
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_6e4
    .packed-switch 0x0
        :pswitch_679
        :pswitch_66f
        :pswitch_65a
        :pswitch_620
        :pswitch_5f1
        :pswitch_5d4
        :pswitch_5a8
        :pswitch_165
        :pswitch_15b
        :pswitch_e7
        :pswitch_df
        :pswitch_d7
        :pswitch_cd
        :pswitch_9f
        :pswitch_6d
        :pswitch_4e
        :pswitch_2b
        :pswitch_1c
        :pswitch_15
    .end packed-switch
.end method

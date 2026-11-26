###### Class com.applovin.impl.ya (com.applovin.impl.ya)
.class public final synthetic Lcom/applovin/impl/ya;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/ya;->a:I

    iput-object p1, p0, Lcom/applovin/impl/ya;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 40

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/applovin/impl/ya;->a:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/applovin/impl/ya;->b:Ljava/lang/Object;

    packed-switch v2, :pswitch_data_1a0

    check-cast v6, Lth/m;

    iget-object v1, v6, Lth/m;->b:Lth/o;

    iget-object v1, v1, Lth/o;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_18
    check-cast v6, Lsh/r2;

    new-instance v7, Lkg/s2;

    new-instance v9, Lkg/b2;

    const/16 v1, 0xe

    invoke-direct {v9, v1}, Lkg/b2;-><init>(I)V

    new-instance v10, Lkg/z0;

    new-instance v12, Lkg/u1;

    const/16 v1, 0x10

    invoke-direct {v12, v1}, Lkg/u1;-><init>(I)V

    sget-object v18, Lkg/g3;->n3:Lkg/g3;

    const/16 v32, 0x0

    const v33, 0x7fff7d

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-direct/range {v10 .. v33}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    sget-object v19, Lkg/g3;->m3:Lkg/g3;

    new-instance v11, Lkg/z0;

    new-instance v13, Lkg/y1;

    const/16 v1, 0xf

    invoke-direct {v13, v1}, Lkg/y1;-><init>(I)V

    new-instance v1, Lah/g4;

    const/16 v2, 0x1a

    invoke-direct {v1, v2}, Lah/g4;-><init>(I)V

    new-instance v2, Lkg/j2;

    const/16 v8, 0xb

    invoke-direct {v2, v8}, Lkg/j2;-><init>(I)V

    const/16 v33, 0x0

    const v34, 0x7ffd6d

    const/4 v12, 0x0

    const/16 v18, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v16, v1

    move-object/from16 v21, v2

    invoke-direct/range {v11 .. v34}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v12, Lkg/z0;

    new-instance v14, Lkg/m2;

    const/16 v1, 0xa

    invoke-direct {v14, v1}, Lkg/m2;-><init>(I)V

    sget-object v21, Lkg/f3;->x:Lcg/z;

    const/16 v34, 0x0

    const v35, 0x7ffefd

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v13, Lkg/z0;

    new-instance v15, Lkg/v1;

    const/16 v1, 0xf

    invoke-direct {v15, v1}, Lkg/v1;-><init>(I)V

    sget-object v21, Lkg/g3;->l3:Lkg/g3;

    new-instance v1, Lkg/c2;

    const/16 v2, 0xd

    invoke-direct {v1, v2}, Lkg/c2;-><init>(I)V

    const/16 v35, 0x0

    const v36, 0x7fbf7d

    const/4 v14, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v28, v1

    invoke-direct/range {v13 .. v36}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v14, Lkg/z0;

    new-instance v1, Lkg/i2;

    invoke-direct {v1, v2}, Lkg/i2;-><init>(I)V

    sget-object v23, Lkg/f3;->w:Lcg/z;

    const/16 v36, 0x0

    const v37, 0x7ffefd

    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v16, v1

    invoke-direct/range {v14 .. v37}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x5

    new-array v1, v1, [Lkg/z0;

    aput-object v10, v1, v4

    aput-object v11, v1, v3

    const/4 v2, 0x2

    aput-object v12, v1, v2

    const/4 v2, 0x3

    aput-object v13, v1, v2

    const/4 v2, 0x4

    aput-object v14, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    const/16 v29, 0x0

    const v30, 0x7fdffd

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    iget-object v1, v6, Lsh/r2;->a:Landroid/app/Activity;

    invoke-virtual {v7, v1, v5}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    return-void

    :pswitch_11a
    check-cast v6, Lsh/i0;

    iget-object v1, v6, Lsh/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v1, :cond_125

    move-object v5, v1

    :cond_125
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lrh/c;

    invoke-direct {v1, v5, v3}, Lrh/c;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Z)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return-void

    :pswitch_131
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->d:Lnh/u;

    if-nez v1, :cond_139

    move-object v2, v5

    goto :goto_13a

    :cond_139
    move-object v2, v1

    :goto_13a
    iget-boolean v2, v2, Lnh/u;->r:Z

    if-eqz v2, :cond_156

    sget-boolean v2, Lvh/m1;->a:Z

    if-nez v1, :cond_143

    move-object v1, v5

    :cond_143
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13046e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v5}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_17e

    :cond_156
    new-instance v7, Lsh/o0;

    if-nez v1, :cond_15c

    move-object v8, v5

    goto :goto_15d

    :cond_15c
    move-object v8, v1

    :goto_15d
    if-nez v1, :cond_160

    move-object v1, v5

    :cond_160
    iget-object v11, v1, Lnh/u;->b:Lng/e;

    const/16 v12, 0xc

    const/4 v9, 0x5

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v12}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->d:Lnh/u;

    if-nez v1, :cond_16e

    move-object v1, v5

    :cond_16e
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v7, v1}, Lsh/o0;->a(Landroid/app/Activity;)V

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/views/FollowingShowView;->d:Lnh/u;

    if-nez v1, :cond_178

    goto :goto_179

    :cond_178
    move-object v5, v1

    :goto_179
    iget-object v1, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1, v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    :goto_17e
    return-void

    :pswitch_17f
    check-cast v6, Landroid/app/Activity;

    new-instance v1, Lsh/a;

    sget-object v2, Log/a0;->c:Ljava/util/List;

    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    const/16 v3, 0xc

    invoke-direct {v1, v2, v5, v5, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v1, v6}, Lsh/a;->m(Landroid/app/Activity;)V

    return-void

    :pswitch_194
    check-cast v6, Lag/e;

    invoke-virtual {v6, v1}, Lag/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_19a
    check-cast v6, Lcom/applovin/impl/r;

    invoke-static {v6, v1}, Lcom/applovin/impl/r;->b(Lcom/applovin/impl/r;Landroid/view/View;)V

    return-void

    :pswitch_data_1a0
    .packed-switch 0x0
        :pswitch_19a
        :pswitch_194
        :pswitch_17f
        :pswitch_131
        :pswitch_11a
        :pswitch_18
    .end packed-switch
.end method

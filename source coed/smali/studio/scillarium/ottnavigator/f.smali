###### Class studio.scillarium.ottnavigator.f (studio.scillarium.ottnavigator.f)
.class public final Lstudio/scillarium/ottnavigator/f;
.super Ljava/lang/Object;


# instance fields
.field public A:J

.field public final a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

.field public b:Lstudio/scillarium/ottnavigator/f$d;

.field public c:Lstudio/scillarium/ottnavigator/f$a;

.field public d:Llh/e;

.field public e:Lc5/n1;

.field public f:Lpg/d;

.field public g:J

.field public h:Z

.field public i:Lng/f;

.field public j:Lnh/e$a;

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public final q:Lcc/n;

.field public final r:Lcc/n;

.field public s:I

.field public t:J

.field public u:Lstudio/scillarium/ottnavigator/f$b;

.field public v:Z

.field public w:Z

.field public final x:Lstudio/scillarium/ottnavigator/i;

.field public y:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public z:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    new-instance v0, Lah/l5;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/f;->q:Lcc/n;

    new-instance v0, Lah/c1;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/f;->r:Lcc/n;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->g3:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lkg/g3$a;->l(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lstudio/scillarium/ottnavigator/f;->s:I

    new-instance v0, Lstudio/scillarium/ottnavigator/i;

    invoke-direct {v0, p1, p0}, Lstudio/scillarium/ottnavigator/i;-><init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;Lstudio/scillarium/ottnavigator/f;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/f;->x:Lstudio/scillarium/ottnavigator/i;

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/f;->A:J

    return-void
.end method

.method public static e(Lstudio/scillarium/ottnavigator/f;)V
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-nez v0, :cond_c

    goto :goto_18

    :cond_c
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/f;->c()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    long-to-int p0, v2

    const/16 v2, 0x1e

    if-ge p0, v2, :cond_19

    :goto_18
    return-void

    :cond_19
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v2, 0x6

    invoke-static {v0, v1, v1, p0, v2}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    return-void
.end method


# virtual methods
.method public final a(I)Z
    .registers 6

    const-string v0, "121"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lkg/g3;->s1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_42

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v2

    if-lez p1, :cond_1f

    add-int/lit8 v2, v2, 0x2

    goto :goto_21

    :cond_1f
    add-int/lit8 v2, v2, -0x2

    :goto_21
    const/16 p1, 0x64

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_41

    int-to-float p1, p1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p1, v2

    invoke-virtual {v0, p1}, Lc5/n1;->g0(F)V

    :cond_41
    return v3

    :cond_42
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const-string v2, "audio"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isVolumeFixed()Z

    move-result v2

    if-eqz v2, :cond_53

    goto :goto_58

    :cond_53
    const/4 v2, 0x3

    invoke-virtual {v0, v2, p1, v1}, Landroid/media/AudioManager;->adjustStreamVolume(III)V
    :try_end_57
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_57} :catch_58

    return v3

    :catch_58
    :goto_58
    return v1
.end method

.method public final b()V
    .registers 15

    iget v0, p0, Lstudio/scillarium/ottnavigator/f;->k:I

    iget v1, p0, Lstudio/scillarium/ottnavigator/f;->l:I

    iget v2, p0, Lstudio/scillarium/ottnavigator/f;->o:I

    iget v3, p0, Lstudio/scillarium/ottnavigator/f;->p:I

    iget v4, p0, Lstudio/scillarium/ottnavigator/f;->m:I

    mul-int v4, v4, v2

    int-to-double v4, v4

    iget v6, p0, Lstudio/scillarium/ottnavigator/f;->n:I

    mul-int v6, v6, v3

    int-to-double v6, v6

    div-double/2addr v4, v6

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/f;->q:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    iget-object v8, p0, Lstudio/scillarium/ottnavigator/f;->r:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    iget v10, p0, Lstudio/scillarium/ottnavigator/f;->s:I

    iget-object v11, p0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v12, 0x0

    if-eqz v11, :cond_34

    move-object v13, v11

    goto :goto_35

    :cond_34
    move-object v13, v12

    :goto_35
    iget-object v13, v13, Lstudio/scillarium/ottnavigator/f$d;->b:Landroid/view/SurfaceView;

    if-eqz v11, :cond_3a

    goto :goto_3b

    :cond_3a
    move-object v11, v12

    :goto_3b
    iget-object v11, v11, Lstudio/scillarium/ottnavigator/f$d;->a:Landroid/widget/FrameLayout;

    move-object v12, v13

    move-object v13, v11

    const/4 v11, 0x0

    invoke-static/range {v0 .. v13}, Lrh/m;->a(IIIIDDDILcom/unity3d/services/core/configuration/b;Landroid/view/View;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public final c()J
    .registers 9

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lc5/n1;->getCurrentPosition()J

    move-result-wide v3

    goto :goto_c

    :cond_b
    move-wide v3, v1

    :goto_c
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lc5/n1;->t()Lc5/q1;

    move-result-object v0

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    if-eqz v0, :cond_44

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v5

    if-nez v5, :cond_44

    invoke-virtual {v0}, Lc5/q1;->h()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_44

    new-instance v5, Lc5/q1$b;

    invoke-direct {v5}, Lc5/q1$b;-><init>()V

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    const/4 v7, 0x0

    if-eqz v6, :cond_34

    invoke-virtual {v6}, Lc5/n1;->F()I

    move-result v6

    goto :goto_35

    :cond_34
    const/4 v6, 0x0

    :goto_35
    invoke-virtual {v0, v6, v5, v7}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v0

    iget-wide v5, v0, Lc5/q1$b;->e:J

    invoke-static {v5, v6}, Lc5/f;->c(J)J

    move-result-wide v5

    cmp-long v0, v5, v1

    if-eqz v0, :cond_44

    sub-long/2addr v3, v5

    :cond_44
    return-wide v3
.end method

.method public final d(Lkg/e3;)Z
    .registers 38

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-object v2, Lkg/e3;->h:Lkg/e3;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_b

    goto/16 :goto_322

    :cond_b
    iget-boolean v2, v1, Lkg/e3;->c:Z

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const/4 v10, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3c

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-nez v2, :cond_3c

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v1, Lah/e2;->c:Z

    if-nez v1, :cond_39

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return v10

    :cond_39
    const/4 v6, 0x1

    goto/16 :goto_67c

    :cond_3c
    iget-boolean v2, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    const v6, 0x7f13046e

    if-eqz v2, :cond_57

    sget-object v2, Lkg/e3;->W:Lkg/e3;

    if-eq v1, v2, :cond_57

    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return v10

    :cond_57
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v7, v11

    iput-wide v7, v0, Lstudio/scillarium/ottnavigator/f;->A:J

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    const/4 v7, 0x6

    if-eq v2, v7, :cond_659

    const/4 v9, 0x7

    if-eq v2, v9, :cond_63a

    const/16 v11, 0x1f

    const/4 v13, 0x4

    const/4 v14, 0x3

    const/4 v15, 0x2

    if-eq v2, v11, :cond_484

    const/16 v11, 0x23

    if-eq v2, v11, :cond_471

    const/16 v11, 0x29

    if-eq v2, v11, :cond_443

    const/16 v6, 0x30

    if-eq v2, v6, :cond_42a

    const/16 v6, 0x37

    const/16 v11, 0xe

    if-eq v2, v6, :cond_423

    const/16 v6, 0x3a

    if-eq v2, v6, :cond_41c

    const-string v6, ", "

    packed-switch v2, :pswitch_data_67e

    const/16 v16, 0x7

    const/high16 v9, 0x3f800000    # 1.0f

    const/16 v17, 0x8

    const/4 v8, -0x1

    packed-switch v2, :pswitch_data_68c

    packed-switch v2, :pswitch_data_69e

    packed-switch v2, :pswitch_data_6a8

    goto/16 :goto_322

    :pswitch_a0
    invoke-virtual {v5}, Landroid/app/Activity;->finish()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_a7
    new-instance v2, Lsh/h;

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const/16 v18, 0x5

    const v12, 0x7f1304d3

    invoke-virtual {v9, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v2, v9, v4, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/16 v9, 0xa

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v19, 0xf

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x14

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0x1e

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    const/16 v23, 0x2d

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v34, 0x3c

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    const/16 v25, 0x5a

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x78

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v26

    const/16 v27, 0x96

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v28, 0xb4

    invoke-static/range {v28 .. v28}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v28

    const/16 v29, 0xd2

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const/16 v30, 0xf0

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    const/16 v31, 0x10e

    invoke-static/range {v31 .. v31}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    const/16 v32, 0x12c

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v32

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    const/16 v35, 0xa

    const/16 v9, 0x10

    new-array v9, v9, [Ljava/lang/Integer;

    aput-object v4, v9, v3

    aput-object v12, v9, v10

    aput-object v20, v9, v15

    aput-object v21, v9, v14

    aput-object v22, v9, v13

    aput-object v23, v9, v18

    aput-object v24, v9, v7

    aput-object v25, v9, v16

    aput-object v26, v9, v17

    const/16 v3, 0x9

    aput-object v27, v9, v3

    aput-object v28, v9, v35

    const/16 v3, 0xb

    aput-object v29, v9, v3

    const/16 v3, 0xc

    aput-object v30, v9, v3

    const/16 v3, 0xd

    aput-object v31, v9, v3

    aput-object v32, v9, v11

    aput-object v33, v9, v19

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_149
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_238

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    const v7, 0x7f13033c

    const v9, 0x7f13039b

    const-string v11, " "

    if-nez v4, :cond_1b7

    sget-object v12, Lkg/g3;->i1:Lkg/g3;

    invoke-virtual {v12, v10}, Lkg/g3;->t(Z)J

    move-result-wide v12

    long-to-int v13, v12

    const-string v12, ")"

    const-string v14, " ("

    const v10, 0x7f130074

    if-ne v13, v8, :cond_189

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v14, v9, v12}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_185
    move-object/from16 v17, v7

    goto/16 :goto_202

    :cond_189
    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_185

    :cond_1b7
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-ne v10, v8, :cond_1c8

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_185

    :cond_1c8
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v9

    div-int/lit8 v9, v9, 0x3c

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v12, 0x7f1302d0

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v12

    rem-int/lit8 v12, v12, 0x3c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-static {v13, v11, v7}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_185

    :goto_202
    iget-object v7, v0, Lstudio/scillarium/ottnavigator/f;->z:Ljava/lang/Integer;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v27

    new-instance v7, Lag/a;

    invoke-direct {v7, v15, v0, v4}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v33, 0xfbfe

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    move-object/from16 v16, v2

    move-object/from16 v32, v7

    invoke-static/range {v16 .. v33}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const/4 v10, 0x1

    goto/16 :goto_149

    :cond_238
    invoke-virtual {v2, v5}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_23f
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_244

    goto :goto_245

    :cond_244
    move-object v2, v4

    :goto_245
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->i:Landroid/widget/FrameLayout;

    invoke-static {v5, v2, v4}, Llh/q;->d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_24e
    new-instance v4, Lsh/r2;

    const/4 v8, 0x0

    const/16 v9, 0x76

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto/16 :goto_674

    :pswitch_25a
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_25f

    goto :goto_260

    :cond_25f
    move-object v2, v4

    :goto_260
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2, v9}, Landroid/view/View;->setAlpha(F)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_26a

    goto :goto_26b

    :cond_26a
    move-object v2, v4

    :goto_26b
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_275

    move-object v4, v2

    :cond_275
    iget-object v2, v4, Lstudio/scillarium/ottnavigator/f$d;->k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_674

    :pswitch_27c
    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_283
    const-string v2, "121"

    :try_start_285
    sget-object v4, Lkg/g3;->s1:Lkg/g3;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Lkg/g3;->l(Z)Z

    move-result v4

    const/16 v6, 0x64

    if-eqz v4, :cond_2b9

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->d:Lah/p2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v4

    if-nez v4, :cond_2a1

    goto :goto_2a2

    :cond_2a1
    const/4 v6, 0x0

    :goto_2a2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v2, :cond_2ea

    int-to-float v4, v6

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    invoke-virtual {v2, v4}, Lc5/n1;->g0(F)V

    goto :goto_2ea

    :cond_2b9
    const-string v2, "audio"

    invoke-virtual {v5, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    invoke-virtual {v2}, Landroid/media/AudioManager;->isVolumeFixed()Z

    move-result v4

    if-eqz v4, :cond_2c8

    goto :goto_322

    :cond_2c8
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    if-lt v4, v5, :cond_2db

    invoke-virtual {v2, v14}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v4

    if-eqz v4, :cond_2d5

    goto :goto_2d7

    :cond_2d5
    const/16 v6, -0x64

    :goto_2d7
    invoke-virtual {v2, v14, v6, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    goto :goto_2ea

    :cond_2db
    invoke-virtual {v2, v14}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v4

    if-nez v4, :cond_2e6

    invoke-virtual {v2, v14}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    goto :goto_2e7

    :cond_2e6
    const/4 v4, 0x0

    :goto_2e7
    invoke-virtual {v2, v14, v4, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_2ea
    .catch Ljava/lang/SecurityException; {:try_start_285 .. :try_end_2ea} :catch_322

    :cond_2ea
    :goto_2ea
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_2ee
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_2f3

    goto :goto_2f4

    :cond_2f3
    move-object v2, v4

    :goto_2f4
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2, v9}, Landroid/view/View;->setAlpha(F)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_2fe

    goto :goto_2ff

    :cond_2fe
    move-object v2, v4

    :goto_2ff
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_309

    move-object v4, v2

    :cond_309
    iget-object v2, v4, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_674

    :pswitch_310
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/f;->a(I)Z

    move-result v2

    if-nez v2, :cond_318

    goto :goto_322

    :cond_318
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_31c
    invoke-virtual {v0, v8}, Lstudio/scillarium/ottnavigator/f;->a(I)Z

    move-result v2

    if-nez v2, :cond_323

    :catch_322
    :goto_322
    return v3

    :cond_323
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_327
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    const/4 v6, 0x1

    invoke-static {v2, v6}, Lng/f$a;->a(Lng/f;I)Lng/f;

    move-result-object v2

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->l()V

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->f()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_33d
    const/4 v6, 0x1

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-static {v2, v8}, Lng/f$a;->a(Lng/f;I)Lng/f;

    move-result-object v2

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->l()V

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->f()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_353
    new-instance v2, Lsh/b0;

    invoke-direct {v2}, Lsh/b0;-><init>()V

    new-instance v3, Lgh/h;

    invoke-direct {v3, v0, v15}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v5, v3}, Lsh/b0;->b(Landroid/app/Activity;Lpc/l;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_364
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v2, :cond_36b

    iget-object v3, v2, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    goto :goto_36c

    :cond_36b
    move-object v3, v4

    :goto_36c
    if-eqz v2, :cond_371

    iget-object v2, v2, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    goto :goto_372

    :cond_371
    move-object v2, v4

    :goto_372
    if-eqz v3, :cond_3a4

    iget-object v7, v3, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v8, v3, Lcom/google/android/exoplayer2/Format;->q:I

    iget v9, v3, Lcom/google/android/exoplayer2/Format;->r:I

    iget v3, v3, Lcom/google/android/exoplayer2/Format;->s:F

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "Video: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "\u00d7"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, " fps"

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3a5

    :cond_3a4
    move-object v3, v4

    :goto_3a5
    if-eqz v2, :cond_3c9

    iget-object v7, v2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v8, v2, Lcom/google/android/exoplayer2/Format;->y:I

    iget v2, v2, Lcom/google/android/exoplayer2/Format;->z:I

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Audio: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "ch, "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "Hz"

    invoke-static {v9, v2, v6}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3ca

    :cond_3c9
    move-object v2, v4

    :goto_3ca
    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3e8

    sget-boolean v2, Lvh/m1;->a:Z

    const/4 v10, 0x0

    const/16 v11, 0x3e

    const-string v7, "\n"

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_3e8
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_3ec
    const/16 v17, 0x8

    iget-boolean v2, v0, Lstudio/scillarium/ottnavigator/f;->w:Z

    xor-int/lit8 v5, v2, 0x1

    iput-boolean v5, v0, Lstudio/scillarium/ottnavigator/f;->w:Z

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v5, :cond_3f9

    move-object v4, v5

    :cond_3f9
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    if-nez v2, :cond_3ff

    const/16 v3, 0x8

    :cond_3ff
    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_406
    invoke-virtual {v0, v14}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_40d
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :pswitch_415
    invoke-virtual {v0, v15}, Lstudio/scillarium/ottnavigator/f;->i(I)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_41c
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->h()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_423
    invoke-static {v11, v5, v4}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_42a
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v2, :cond_42f

    move-object v4, v2

    :cond_42f
    iget-object v2, v4, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v2, :cond_674

    new-instance v3, Lsh/n;

    iget-object v4, v2, Ljh/j;->c:Lfg/c;

    sget-boolean v6, Lkg/a;->k:Z

    invoke-direct {v3, v2, v4, v6}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    invoke-virtual {v3, v5}, Lsh/n;->m(Landroid/app/Activity;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_443
    const/16 v17, 0x8

    iget-boolean v2, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    xor-int/lit8 v7, v2, 0x1

    iput-boolean v7, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    if-nez v2, :cond_45c

    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_45c
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_461

    move-object v4, v2

    :cond_461
    iget-object v2, v4, Lstudio/scillarium/ottnavigator/f$d;->m:Landroid/view/View;

    iget-boolean v4, v0, Lstudio/scillarium/ottnavigator/f;->v:Z

    if-eqz v4, :cond_468

    goto :goto_46a

    :cond_468
    const/16 v3, 0x8

    :goto_46a
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_471
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v2, :cond_674

    invoke-virtual {v2}, Lc5/n1;->B()Z

    move-result v3

    const/16 v35, 0x1

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Lc5/n1;->m(Z)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_674

    :cond_484
    const/16 v16, 0x7

    const/16 v17, 0x8

    const/16 v18, 0x5

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    new-instance v2, Lstudio/scillarium/ottnavigator/i$g;

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v6, :cond_495

    move-object v8, v6

    goto :goto_496

    :cond_495
    move-object v8, v4

    :goto_496
    iget-object v8, v8, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v2, v5, v8}, Lstudio/scillarium/ottnavigator/i$g;-><init>(Lstudio/scillarium/ottnavigator/VodPlayActivity;Landroidx/recyclerview/widget/RecyclerView;)V

    new-instance v19, Lmh/p;

    if-eqz v6, :cond_4a0

    goto :goto_4a1

    :cond_4a0
    move-object v6, v4

    :goto_4a1
    iget-object v5, v6, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    const/16 v28, 0x0

    const/16 v29, 0x77c

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v21, v2

    move-object/from16 v20, v5

    invoke-direct/range {v19 .. v29}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    move-object/from16 v5, v19

    iput-object v5, v2, Lstudio/scillarium/ottnavigator/i$g;->b:Lmh/p;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->x:Lstudio/scillarium/ottnavigator/i;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v19, Lstudio/scillarium/ottnavigator/i$f;

    new-instance v6, Lah/f0;

    invoke-direct {v6, v2, v7}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lbg/c;

    invoke-direct {v8, v13}, Lbg/c;-><init>(I)V

    new-instance v9, Ljg/r1;

    const/4 v10, 0x1

    invoke-direct {v9, v2, v10}, Ljg/r1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    new-instance v11, Ljg/s1;

    invoke-direct {v11, v2, v10}, Ljg/s1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    const/16 v25, 0x12

    move-object/from16 v20, v6

    move-object/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v24, v11

    invoke-direct/range {v19 .. v25}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v20, Lstudio/scillarium/ottnavigator/i$c;

    new-instance v6, Lah/q0;

    invoke-direct {v6, v7}, Lah/q0;-><init>(I)V

    new-instance v8, Lah/a3;

    invoke-direct {v8, v7}, Lah/a3;-><init>(I)V

    new-instance v9, Lah/q1;

    invoke-direct {v9, v2, v10}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    const/16 v26, 0x1a

    const/16 v24, 0x0

    move-object/from16 v21, v6

    move-object/from16 v22, v8

    move-object/from16 v25, v9

    invoke-direct/range {v20 .. v26}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v21, Lstudio/scillarium/ottnavigator/i$i;

    new-instance v6, Lah/s;

    invoke-direct {v6, v7}, Lah/s;-><init>(I)V

    new-instance v8, Lah/r1;

    invoke-direct {v8, v7}, Lah/r1;-><init>(I)V

    new-instance v9, Lah/m2;

    invoke-direct {v9, v2, v13}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/16 v27, 0x1a

    const/16 v25, 0x0

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v26, v9

    invoke-direct/range {v21 .. v27}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v22, Lstudio/scillarium/ottnavigator/i$j;

    new-instance v6, Leg/a;

    invoke-direct {v6, v2, v14}, Leg/a;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Lag/d0;

    invoke-direct {v8, v7}, Lag/d0;-><init>(I)V

    new-instance v9, Lfh/e;

    invoke-direct {v9, v14}, Lfh/e;-><init>(I)V

    new-instance v10, Ljg/u1;

    const/4 v11, 0x1

    invoke-direct {v10, v2, v11}, Ljg/u1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    const/16 v28, 0x12

    const/16 v26, 0x0

    move-object/from16 v23, v6

    move-object/from16 v24, v8

    move-object/from16 v25, v9

    move-object/from16 v27, v10

    invoke-direct/range {v22 .. v28}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v23, Lstudio/scillarium/ottnavigator/i$e;

    new-instance v6, Lah/w;

    invoke-direct {v6, v13}, Lah/w;-><init>(I)V

    new-instance v8, Lag/d0;

    const/4 v9, 0x5

    invoke-direct {v8, v9}, Lag/d0;-><init>(I)V

    new-instance v9, Ljg/u1;

    invoke-direct {v9, v2, v3}, Ljg/u1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    const/16 v29, 0x1a

    const/16 v27, 0x0

    move-object/from16 v24, v6

    move-object/from16 v25, v8

    move-object/from16 v28, v9

    invoke-direct/range {v23 .. v29}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v24, Lstudio/scillarium/ottnavigator/i$a;

    new-instance v6, Lbg/b;

    invoke-direct {v6, v13}, Lbg/b;-><init>(I)V

    new-instance v8, Lbg/c;

    invoke-direct {v8, v14}, Lbg/c;-><init>(I)V

    new-instance v9, Ljg/r1;

    invoke-direct {v9, v2, v3}, Ljg/r1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    new-instance v10, Ljg/s1;

    invoke-direct {v10, v2, v3}, Ljg/s1;-><init>(Lstudio/scillarium/ottnavigator/i;I)V

    const/16 v30, 0xa

    move-object/from16 v25, v6

    move-object/from16 v26, v8

    move-object/from16 v28, v9

    move-object/from16 v29, v10

    invoke-direct/range {v24 .. v30}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v25, Lstudio/scillarium/ottnavigator/i$h;

    new-instance v6, Lah/l;

    const/4 v9, 0x5

    invoke-direct {v6, v9}, Lah/l;-><init>(I)V

    new-instance v8, Lah/m0;

    const/16 v9, 0x8

    invoke-direct {v8, v9}, Lah/m0;-><init>(I)V

    new-instance v9, Ldh/i;

    invoke-direct {v9, v2, v14}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lah/p1;

    invoke-direct {v10, v2, v15}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    const/16 v31, 0xa

    const/16 v28, 0x0

    move-object/from16 v26, v6

    move-object/from16 v27, v8

    move-object/from16 v29, v9

    move-object/from16 v30, v10

    invoke-direct/range {v25 .. v31}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    new-instance v26, Lstudio/scillarium/ottnavigator/i$b;

    new-instance v6, Lag/d;

    const/4 v8, 0x7

    invoke-direct {v6, v8}, Lag/d;-><init>(I)V

    new-instance v8, Lah/l;

    invoke-direct {v8, v13}, Lah/l;-><init>(I)V

    new-instance v9, Ldh/h;

    invoke-direct {v9, v2, v14}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    const/16 v32, 0x1a

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v27, v6

    move-object/from16 v28, v8

    move-object/from16 v31, v9

    invoke-direct/range {v26 .. v32}, Lstudio/scillarium/ottnavigator/i$d;-><init>(Lpc/a;Lpc/a;Lpc/a;Lpc/a;Lpc/a;I)V

    const/16 v9, 0x8

    new-array v2, v9, [Lstudio/scillarium/ottnavigator/i$d;

    aput-object v19, v2, v3

    const/16 v35, 0x1

    aput-object v20, v2, v35

    aput-object v21, v2, v15

    aput-object v22, v2, v14

    aput-object v23, v2, v13

    const/16 v18, 0x5

    aput-object v24, v2, v18

    aput-object v25, v2, v7

    const/16 v16, 0x7

    aput-object v26, v2, v16

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5fd
    :goto_5fd
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_61c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lstudio/scillarium/ottnavigator/i$d;

    iget-object v8, v8, Lstudio/scillarium/ottnavigator/i$d;->d:Lpc/a;

    invoke-interface {v8}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_5fd

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5fd

    :cond_61c
    invoke-virtual {v5, v6}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_624

    goto :goto_625

    :cond_624
    move-object v2, v4

    :goto_625
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v5, v4, v4}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_632

    move-object v4, v2

    :cond_632
    iget-object v2, v4, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_674

    :cond_63a
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_644

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/VodPlayActivity;->p()V

    goto :goto_674

    :cond_644
    sget-boolean v2, Lvh/m1;->a:Z

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13018d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_674

    :cond_659
    new-instance v2, Luc/f;

    const/4 v6, 0x1

    const/16 v9, 0x8

    invoke-direct {v2, v6, v9, v6}, Luc/d;-><init>(III)V

    iget v3, v0, Lstudio/scillarium/ottnavigator/f;->s:I

    add-int/2addr v3, v6

    if-gt v6, v3, :cond_66c

    iget v2, v2, Luc/d;->b:I

    if-gt v3, v2, :cond_66c

    move v6, v3

    goto :goto_66d

    :cond_66c
    const/4 v6, 0x1

    :goto_66d
    iput v6, v0, Lstudio/scillarium/ottnavigator/f;->s:I

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->b()V

    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_674
    :goto_674
    iget-boolean v1, v1, Lkg/e3;->e:Z

    if-eqz v1, :cond_39

    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lstudio/scillarium/ottnavigator/f;->g(Z)V

    :goto_67c
    return v6

    nop

    :pswitch_data_67e
    .packed-switch 0xd
        :pswitch_415
        :pswitch_40d
        :pswitch_406
        :pswitch_3ec
        :pswitch_364
    .end packed-switch

    :pswitch_data_68c
    .packed-switch 0x14
        :pswitch_353
        :pswitch_33d
        :pswitch_327
        :pswitch_31c
        :pswitch_310
        :pswitch_2ee
        :pswitch_283
    .end packed-switch

    :pswitch_data_69e
    .packed-switch 0x25
        :pswitch_27c
        :pswitch_25a
        :pswitch_24e
    .end packed-switch

    :pswitch_data_6a8
    .packed-switch 0x2c
        :pswitch_23f
        :pswitch_a7
        :pswitch_a0
    .end packed-switch
.end method

.method public final f()V
    .registers 5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v0, :cond_5

    const/4 v0, 0x0

    :cond_5
    new-instance v1, Lab/d;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v2}, Lab/d;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final g(Z)V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/f;->g:J

    const/4 v0, 0x0

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz p1, :cond_13

    goto :goto_14

    :cond_13
    move-object p1, v0

    :goto_14
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1d

    return-void

    :cond_1d
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz p1, :cond_22

    move-object v0, p1

    :cond_22
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final h()V
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130411

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v1, v2, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v2, 0x0

    :goto_17
    const/16 v3, 0xa

    if-ge v2, v3, :cond_52

    sget-object v3, Lkg/a3;->a:[D

    aget-wide v4, v3, v2

    sget-object v3, Lkg/a3;->b:[Ljava/lang/String;

    aget-object v3, v3, v2

    new-instance v6, Ljg/l1;

    invoke-direct {v6, v0, v4, v5}, Ljg/l1;-><init>(Lstudio/scillarium/ottnavigator/f;D)V

    const v18, 0xfffe

    move v4, v2

    move-object v2, v3

    const/4 v3, 0x0

    move v5, v4

    const/4 v4, 0x0

    move v7, v5

    const/4 v5, 0x0

    move-object/from16 v17, v6

    const/4 v6, 0x0

    move v8, v7

    const/4 v7, 0x0

    move v9, v8

    const/4 v8, 0x0

    move v10, v9

    const/4 v9, 0x0

    move v11, v10

    const/4 v10, 0x0

    move v12, v11

    const/4 v11, 0x0

    move v13, v12

    const/4 v12, 0x0

    move v14, v13

    const/4 v13, 0x0

    move v15, v14

    const/4 v14, 0x0

    move/from16 v16, v15

    const/4 v15, 0x0

    move/from16 v19, v16

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    add-int/lit8 v2, v19, 0x1

    goto :goto_17

    :cond_52
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final i(I)V
    .registers 4

    const-string v0, "player"

    const-string v1, "track"

    invoke-static {v0, v1}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    if-eqz v0, :cond_21

    new-instance v1, Lpg/e$d;

    invoke-direct {v1, v0, p1}, Lpg/e$d;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)V

    invoke-virtual {v1}, Lpg/e$d;->b()Z

    move-result p1

    if-eqz p1, :cond_21

    new-instance p1, Lch/b;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lch/b;-><init>(I)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v1, v0, p1}, Lpg/e$d;->a(Landroid/app/Activity;Lpc/l;)V

    :cond_21
    return-void
.end method

.method public final j(Z)V
    .registers 16

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/f;->y:Lcc/j;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v0, :cond_1a

    goto :goto_1b

    :cond_1a
    move-object v0, v1

    :goto_1b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    const/4 v2, 0x1

    if-eqz v0, :cond_4e

    sget-object v3, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v3, 0x3

    invoke-static {v1, v1, v0, v3}, Lah/k5;->c(Lcc/j;Lcc/o;Ljh/j;I)V

    sget-object v3, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lah/d1$a;

    sget-object v5, Lah/e2;->a:Lah/e2;

    new-instance v6, Lah/c1;

    invoke-direct {v6, v4, v0}, Lah/c1;-><init>(Lah/d1$a;Ljh/j;)V

    invoke-static {v5, v6}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_2c

    :cond_43
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_48

    goto :goto_49

    :cond_48
    move-object v3, v1

    :goto_49
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    invoke-static {v0, v3, v2}, Log/j;->c(Ljh/j;Ljava/lang/String;Z)Z

    :cond_4e
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_ae

    sget-object v3, Lpg/p;->a:Lcc/n;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_5a

    move-object v4, v3

    goto :goto_5b

    :cond_5a
    move-object v4, v1

    :goto_5b
    iget-object v6, v4, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    if-eqz v3, :cond_60

    goto :goto_61

    :cond_60
    move-object v3, v1

    :goto_61
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v3, :cond_70

    const-string v4, "ua"

    invoke-virtual {v3, v4}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6e

    goto :goto_70

    :cond_6e
    :goto_6e
    move-object v9, v3

    goto :goto_79

    :cond_70
    :goto_70
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_75

    goto :goto_76

    :cond_75
    move-object v3, v1

    :goto_76
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->c:Ljava/lang/String;

    goto :goto_6e

    :goto_79
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_7e

    goto :goto_7f

    :cond_7e
    move-object v3, v1

    :goto_7f
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v3, :cond_8e

    const-string v4, "ref"

    invoke-virtual {v3, v4}, Ljh/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_8c

    goto :goto_8e

    :cond_8c
    :goto_8c
    move-object v10, v3

    goto :goto_97

    :cond_8e
    :goto_8e
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_93

    goto :goto_94

    :cond_93
    move-object v3, v1

    :goto_94
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->d:Ljava/lang/String;

    goto :goto_8c

    :goto_97
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_9c

    goto :goto_9d

    :cond_9c
    move-object v3, v1

    :goto_9d
    iget-object v11, v3, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    const/4 v12, 0x0

    const/16 v13, 0x88

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const-string v7, "?"

    const/4 v8, 0x0

    invoke-static/range {v5 .. v13}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object v3

    invoke-virtual {v0, v3}, Lc5/n1;->a0(Lg6/q;)V

    :cond_ae
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_b5

    invoke-virtual {v0}, Lc5/n1;->j()V

    :cond_b5
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_bc

    invoke-virtual {v0, v2}, Lc5/n1;->m(Z)V

    :cond_bc
    if-eqz p1, :cond_d2

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz p1, :cond_c3

    move-object v1, p1

    :cond_c3
    iget-object p1, v1, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz p1, :cond_d2

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/b5;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p1, p0}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_d2
    return-void
.end method

.method public final k(Ljh/j;ZZ)V
    .registers 5

    if-nez p2, :cond_5

    invoke-static {p0}, Lstudio/scillarium/ottnavigator/f;->e(Lstudio/scillarium/ottnavigator/f;)V

    :cond_5
    iget-object p2, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz p2, :cond_a

    goto :goto_b

    :cond_a
    const/4 p2, 0x0

    :goto_b
    iget-object p2, p2, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    invoke-static {p2, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1b

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "vod_auto_next"

    invoke-static {v0, p2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1b
    sget-object p2, Lah/e2;->a:Lah/e2;

    new-instance v0, Ljg/k1;

    invoke-direct {v0, p1, p0, p3}, Ljg/k1;-><init>(Ljh/j;Lstudio/scillarium/ottnavigator/f;Z)V

    invoke-static {p2, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final l()V
    .registers 8

    const/4 v0, 0x1

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/f;->h:Z

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f;->i:Lng/f;

    if-eqz v0, :cond_2c

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    goto :goto_e

    :cond_d
    move-object v1, v2

    :goto_e
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/f;->c()J

    move-result-wide v3

    invoke-static {v0}, Lng/g;->a(Lng/f;)J

    move-result-wide v5

    add-long/2addr v5, v3

    long-to-float v0, v5

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_1f

    move-object v2, v3

    :cond_1f
    iget-wide v2, v2, Lstudio/scillarium/ottnavigator/f$a;->e:J

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-float v2, v2

    div-float/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    :cond_2c
    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.a (studio.scillarium.ottnavigator.f$a)
.class public final Lstudio/scillarium/ottnavigator/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public e:J

.field public f:Ljh/j;

.field public g:Lxg/b;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    const-string v2, "vod_title"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    iput-object v0, p0, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_23

    const-string v2, "vod_url"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    :cond_23
    move-object v0, v1

    :goto_24
    iput-object v0, p0, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_33

    const-string v2, "vod_ua"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    :cond_33
    move-object v0, v1

    :goto_34
    iput-object v0, p0, Lstudio/scillarium/ottnavigator/f$a;->c:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_43

    const-string v2, "vod_ref"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_44

    :cond_43
    move-object v0, v1

    :goto_44
    iput-object v0, p0, Lstudio/scillarium/ottnavigator/f$a;->d:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_57

    const-string v2, "vod_name"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_55

    goto :goto_57

    :cond_55
    :goto_55
    move-object v4, v0

    goto :goto_5a

    :cond_57
    :goto_57
    const-string v0, ""

    goto :goto_55

    :goto_5a
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_6d

    const-string v3, "vod_season"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v5, v0

    goto :goto_6e

    :cond_6d
    move-object v5, v1

    :goto_6e
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_80

    const-string v3, "vod_ep"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v6, v0

    goto :goto_81

    :cond_80
    move-object v6, v1

    :goto_81
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_93

    const-string v3, "vod_part"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v8, v0

    goto :goto_94

    :cond_93
    move-object v8, v1

    :goto_94
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_a2

    const-string v0, "vod_ep_name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v7, p1

    goto :goto_a3

    :cond_a2
    move-object v7, v1

    :goto_a3
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    iget-object v0, v0, Lah/d5;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_f2

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljh/j;

    if-eqz v0, :cond_f2

    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget v2, v2, Lfg/c;->j:I

    if-nez v5, :cond_bd

    goto :goto_f2

    :cond_bd
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_f2

    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget v2, v2, Lfg/c;->k:I

    if-nez v6, :cond_ca

    goto :goto_f2

    :cond_ca
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_f2

    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v2, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f2

    iget-object v2, v0, Ljh/j;->c:Lfg/c;

    iget v2, v2, Lfg/c;->m:I

    if-nez v8, :cond_eb

    goto :goto_f2

    :cond_eb
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_f2

    move-object v1, v0

    :cond_f2
    :goto_f2
    iput-object v1, p0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-nez v1, :cond_ff

    new-instance v2, Ljg/m1;

    move-object v3, p0

    invoke-direct/range {v2 .. v8}, Ljg/m1;-><init>(Lstudio/scillarium/ottnavigator/f$a;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {p1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_ff
    return-void
.end method

###### Class jg.m1 (jg.m1)
.class public final synthetic Ljg/m1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f$a;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/Integer;

.field public final synthetic d:Ljava/lang/Integer;

.field public final synthetic e:Ljava/lang/String;

.field public final synthetic f:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/f$a;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/m1;->a:Lstudio/scillarium/ottnavigator/f$a;

    iput-object p2, p0, Ljg/m1;->b:Ljava/lang/String;

    iput-object p3, p0, Ljg/m1;->c:Ljava/lang/Integer;

    iput-object p4, p0, Ljg/m1;->d:Ljava/lang/Integer;

    iput-object p5, p0, Ljg/m1;->e:Ljava/lang/String;

    iput-object p6, p0, Ljg/m1;->f:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    new-instance v1, Ljg/n1;

    iget-object v2, p0, Ljg/m1;->a:Lstudio/scillarium/ottnavigator/f$a;

    iget-object v3, p0, Ljg/m1;->b:Ljava/lang/String;

    iget-object v4, p0, Ljg/m1;->c:Ljava/lang/Integer;

    iget-object v5, p0, Ljg/m1;->d:Ljava/lang/Integer;

    iget-object v6, p0, Ljg/m1;->e:Ljava/lang/String;

    iget-object v7, p0, Ljg/m1;->f:Ljava/lang/Integer;

    invoke-direct/range {v1 .. v7}, Ljg/n1;-><init>(Lstudio/scillarium/ottnavigator/f$a;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lah/d5;->q(Lah/d5;ZLpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.f.b (studio.scillarium.ottnavigator.f$b)
.class public final Lstudio/scillarium/ottnavigator/f$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$b;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f$b;->a:Lstudio/scillarium/ottnavigator/f;

    const-wide/16 v1, 0x14d

    const/4 v3, 0x0

    :try_start_5
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v4, :cond_a

    goto :goto_b

    :cond_a
    move-object v4, v3

    :goto_b
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$a;->g:Lxg/b;

    if-eqz v4, :cond_a8

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->c()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lxg/b;->a(J)Ljava/util/ArrayList;

    move-result-object v4

    if-eqz v4, :cond_8f

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_21

    goto/16 :goto_8f

    :cond_21
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2c
    if-ge v8, v6, :cond_83

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Lxg/e;

    new-instance v10, Lr6/a$a;

    invoke-direct {v10}, Lr6/a$a;-><init>()V

    iget-object v11, v9, Lxg/e;->a:Ljava/lang/CharSequence;

    iput-object v11, v10, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iget-object v11, v9, Lxg/e;->e:Ljava/lang/Integer;

    const/4 v12, 0x1

    if-eqz v11, :cond_50

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    int-to-float v11, v11

    iput v11, v10, Lr6/a$a;->e:F

    iput v12, v10, Lr6/a$a;->f:I

    goto :goto_56

    :catch_4e
    move-exception v4

    goto :goto_ab

    :cond_50
    iget v11, v9, Lxg/e;->b:F

    iput v11, v10, Lr6/a$a;->e:F

    iput v7, v10, Lr6/a$a;->f:I

    :goto_56
    iget v11, v9, Lxg/e;->c:F

    iput v11, v10, Lr6/a$a;->h:F

    iget v9, v9, Lxg/e;->d:I

    const v11, 0x800003

    if-eq v9, v11, :cond_75

    const v11, 0x800005

    if-eq v9, v11, :cond_6d

    iput v12, v10, Lr6/a$a;->i:I

    sget-object v9, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    iput-object v9, v10, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    goto :goto_7b

    :cond_6d
    const/4 v9, 0x2

    iput v9, v10, Lr6/a$a;->i:I

    sget-object v9, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    iput-object v9, v10, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    goto :goto_7b

    :cond_75
    iput v7, v10, Lr6/a$a;->i:I

    sget-object v9, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    iput-object v9, v10, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    :goto_7b
    invoke-virtual {v10}, Lr6/a$a;->a()Lr6/a;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_83
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v4, :cond_88

    goto :goto_89

    :cond_88
    move-object v4, v3

    :goto_89
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v4, v5}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V

    goto :goto_9f

    :cond_8f
    :goto_8f
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v4, :cond_94

    goto :goto_95

    :cond_94
    move-object v4, v3

    :goto_95
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4, v5}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V

    :goto_9f
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v4, :cond_a4

    move-object v4, v3

    :cond_a4
    invoke-virtual {v4, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_a8
    iput-object v3, v0, Lstudio/scillarium/ottnavigator/f;->u:Lstudio/scillarium/ottnavigator/f$b;
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_aa} :catch_4e

    return-void

    :goto_ab
    invoke-static {v4, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v0, :cond_b3

    goto :goto_b4

    :cond_b3
    move-object v3, v0

    :goto_b4
    invoke-virtual {v3, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.c (studio.scillarium.ottnavigator.f$c)
.class public final Lstudio/scillarium/ottnavigator/f$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 18

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-boolean v3, v0, Lstudio/scillarium/ottnavigator/f;->h:Z

    if-nez v3, :cond_2f

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v3, :cond_e

    goto :goto_f

    :cond_e
    move-object v3, v2

    :goto_f
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/f;->c()J

    move-result-wide v4

    long-to-float v0, v4

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v4, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v4, v2

    :goto_1e
    iget-wide v4, v4, Lstudio/scillarium/ottnavigator/f$a;->e:J

    const-wide/16 v6, 0x1

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v4, v4

    div-float/2addr v0, v4

    invoke-virtual {v3, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    goto :goto_2f

    :catch_2c
    move-exception v0

    goto/16 :goto_256

    :cond_2f
    :goto_2f
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_36

    goto :goto_37

    :cond_36
    move-object v0, v2

    :goto_37
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_72

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-wide v3, v0, Lstudio/scillarium/ottnavigator/f;->g:J

    const-wide/16 v5, 0x1388

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v0, v3, v5

    if-gez v0, :cond_72

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_5a

    goto :goto_5b

    :cond_5a
    move-object v0, v2

    :goto_5b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_72

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_6a

    goto :goto_6b

    :cond_6a
    move-object v0, v2

    :goto_6b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_72
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    const/4 v3, 0x1

    if-eqz v0, :cond_1a1

    invoke-virtual {v0}, Lc5/n1;->k()I

    move-result v0

    const/4 v4, 0x3

    if-ne v0, v4, :cond_1a1

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_1a1

    invoke-virtual {v0}, Lc5/n1;->B()Z

    move-result v0

    if-ne v0, v3, :cond_1a1

    iget v0, v1, Lstudio/scillarium/ottnavigator/f$c;->a:I

    add-int/2addr v0, v3

    iput v0, v1, Lstudio/scillarium/ottnavigator/f$c;->a:I

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    sget-object v5, Lnh/e;->a:Ljava/util/List;

    iget-object v6, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    iget-object v7, v0, Lstudio/scillarium/ottnavigator/f;->j:Lnh/e$a;

    iget v8, v0, Lstudio/scillarium/ottnavigator/f;->o:I

    iget v9, v0, Lstudio/scillarium/ottnavigator/f;->p:I

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v5, :cond_a4

    iget-object v5, v5, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    goto :goto_a5

    :cond_a4
    move-object v5, v2

    :goto_a5
    if-eqz v5, :cond_b1

    iget v5, v5, Lcom/google/android/exoplayer2/Format;->s:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v10, v5, v10

    if-lez v10, :cond_b1

    float-to-double v10, v5

    goto :goto_b5

    :cond_b1
    sget-object v5, Lpg/p;->a:Lcc/n;

    sget-wide v10, Lpg/p;->c:D

    :goto_b5
    iget-object v5, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v5, :cond_bc

    goto :goto_bd

    :cond_bc
    move-object v5, v2

    :goto_bd
    iget-object v5, v5, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v5, :cond_ca

    invoke-virtual {v5}, Ljh/j;->d()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_c8

    goto :goto_ca

    :cond_c8
    :goto_c8
    move-object v12, v5

    goto :goto_cd

    :cond_ca
    :goto_ca
    const-string v5, ""

    goto :goto_c8

    :goto_cd
    invoke-static/range {v6 .. v12}, Lnh/e;->c(Landroid/app/Activity;Lnh/e$a;IIDLjava/lang/String;)Lnh/e$a;

    move-result-object v5

    iput-object v5, v0, Lstudio/scillarium/ottnavigator/f;->j:Lnh/e$a;

    iget v0, v1, Lstudio/scillarium/ottnavigator/f$c;->a:I

    rem-int/lit8 v5, v0, 0x3c

    const/4 v6, 0x2

    if-eqz v5, :cond_dc

    if-ne v0, v3, :cond_17e

    :cond_dc
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v5, :cond_e5

    iget-object v5, v5, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    goto :goto_e6

    :cond_e5
    move-object v5, v2

    :goto_e6
    iget v0, v0, Lstudio/scillarium/ottnavigator/f;->k:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v7, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget v7, v7, Lstudio/scillarium/ottnavigator/f;->l:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v9, Lcc/j;

    invoke-direct {v9, v0, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_10b

    iget-object v0, v0, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_10b

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->y:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object v12, v0

    goto :goto_10c

    :cond_10b
    move-object v12, v2

    :goto_10c
    if-eqz v5, :cond_11d

    iget v0, v5, Lcom/google/android/exoplayer2/Format;->h:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    if-lez v0, :cond_117

    goto :goto_118

    :cond_117
    move-object v7, v2

    :goto_118
    if-nez v7, :cond_11b

    goto :goto_11d

    :cond_11b
    :goto_11b
    move-object v10, v7

    goto :goto_122

    :cond_11d
    :goto_11d
    sget-object v0, Lpg/p;->a:Lcc/n;

    sget-object v7, Lpg/p;->d:Ljava/lang/Integer;

    goto :goto_11b

    :goto_122
    if-eqz v5, :cond_12d

    iget v0, v5, Lcom/google/android/exoplayer2/Format;->s:F

    float-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object v11, v0

    goto :goto_12e

    :cond_12d
    move-object v11, v2

    :goto_12e
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v5, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    invoke-static {v5, v0, v6}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v7, v5, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    invoke-static {v7, v5, v3}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    iget-object v7, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v8, v7, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/f;->f:Lpg/d;

    invoke-static {v8, v7, v4}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v8, Lqg/a;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x380

    invoke-direct/range {v8 .. v16}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;I)V

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v4, :cond_172

    goto :goto_173

    :cond_172
    move-object v4, v2

    :goto_173
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$d;->j:Landroid/widget/TextView;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v8, v0}, Lqg/a;->a(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_17e
    iget v0, v1, Lstudio/scillarium/ottnavigator/f$c;->a:I

    rem-int/lit8 v0, v0, 0x3c

    if-nez v0, :cond_1a1

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    new-instance v4, Ljg/f;

    invoke-direct {v4, v0, v6}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4}, Lah/d1;->b(Lpc/l;)V

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0xbd2400000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v0, v4}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a1
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->z:Ljava/lang/Integer;

    if-eqz v0, :cond_1ac

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1b3

    :cond_1ac
    sget-object v0, Lkg/g3;->i1:Lkg/g3;

    invoke-virtual {v0, v3}, Lkg/g3;->t(Z)J

    move-result-wide v4

    long-to-int v0, v4

    :goto_1b3
    if-lez v0, :cond_1d5

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-wide v4, v4, Lstudio/scillarium/ottnavigator/f;->A:J

    int-to-long v6, v0

    const-wide/32 v8, 0xea60

    mul-long v6, v6, v8

    add-long/2addr v6, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v4, v8

    cmp-long v0, v6, v4

    if-gez v0, :cond_1d5

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1d5
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_1dc

    goto :goto_1dd

    :cond_1dc
    move-object v0, v2

    :goto_1dd
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->h:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_217

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_1ec

    goto :goto_1ed

    :cond_1ec
    move-object v0, v2

    :goto_1ed
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->h:Landroid/widget/TextView;

    sget-object v4, Lkg/g3;->r3:Lkg/g3;

    invoke-virtual {v4, v3}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_205

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_214

    :cond_205
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    sget-boolean v5, Lvh/j1;->a:Z

    invoke-static {v3, v4, v5}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    :goto_214
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_217
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v3, :cond_21e

    goto :goto_21f

    :cond_21e
    move-object v3, v2

    :goto_21f
    iget-object v3, v3, Lstudio/scillarium/ottnavigator/f$a;->g:Lxg/b;

    if-eqz v3, :cond_237

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->u:Lstudio/scillarium/ottnavigator/f$b;

    if-nez v3, :cond_259

    new-instance v3, Lstudio/scillarium/ottnavigator/f$b;

    invoke-direct {v3, v0}, Lstudio/scillarium/ottnavigator/f$b;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/f;->u:Lstudio/scillarium/ottnavigator/f$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v0, :cond_233

    move-object v0, v2

    :cond_233
    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_259

    :cond_237
    iget-object v3, v0, Lstudio/scillarium/ottnavigator/f;->u:Lstudio/scillarium/ottnavigator/f$b;

    if-eqz v3, :cond_259

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v4, :cond_240

    move-object v4, v2

    :cond_240
    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f;->u:Lstudio/scillarium/ottnavigator/f$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v0, :cond_24a

    goto :goto_24b

    :cond_24a
    move-object v0, v2

    :goto_24b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v3}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V
    :try_end_255
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_255} :catch_2c

    goto :goto_259

    :goto_256
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_259
    :goto_259
    iget-object v0, v1, Lstudio/scillarium/ottnavigator/f$c;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->d:Llh/e;

    if-nez v0, :cond_260

    goto :goto_261

    :cond_260
    move-object v2, v0

    :goto_261
    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.d (studio.scillarium.ottnavigator.f$d)
.class public final Lstudio/scillarium/ottnavigator/f$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lstudio/scillarium/ottnavigator/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:Landroid/widget/FrameLayout;

.field public final b:Landroid/view/SurfaceView;

.field public final c:Lcom/google/android/exoplayer2/ui/SubtitleView;

.field public final d:Landroid/view/View;

.field public final e:Landroid/widget/TextView;

.field public final f:Lcom/ramotion/fluidslider/FluidSlider;

.field public final g:Landroidx/recyclerview/widget/RecyclerView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/FrameLayout;

.field public final j:Landroid/widget/TextView;

.field public final k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

.field public final l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

.field public final m:Landroid/view/View;

.field public final n:Z

.field public final o:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final p:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic q:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/f$d;->q:Lstudio/scillarium/ottnavigator/f;

    iget-object v8, v3, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const v1, 0x7f0a1344

    invoke-virtual {v8, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, v0, Lstudio/scillarium/ottnavigator/f$d;->a:Landroid/widget/FrameLayout;

    const v2, 0x7f0a1349

    invoke-virtual {v8, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/SurfaceView;

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f$d;->b:Landroid/view/SurfaceView;

    const v2, 0x7f0a1348

    invoke-virtual {v8, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/google/android/exoplayer2/ui/SubtitleView;

    iput-object v9, v0, Lstudio/scillarium/ottnavigator/f$d;->c:Lcom/google/android/exoplayer2/ui/SubtitleView;

    const v2, 0x7f0a1345

    invoke-virtual {v8, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f$d;->d:Landroid/view/View;

    const v2, 0x7f0a134a

    invoke-virtual {v8, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Lstudio/scillarium/ottnavigator/f$d;->e:Landroid/widget/TextView;

    const v4, 0x7f0a1347

    invoke-virtual {v8, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/ramotion/fluidslider/FluidSlider;

    iput-object v4, v0, Lstudio/scillarium/ottnavigator/f$d;->f:Lcom/ramotion/fluidslider/FluidSlider;

    const v5, 0x7f0a1346

    invoke-virtual {v8, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v5, v0, Lstudio/scillarium/ottnavigator/f$d;->g:Landroidx/recyclerview/widget/RecyclerView;

    const v5, 0x7f0a0376

    invoke-virtual {v8, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lstudio/scillarium/ottnavigator/ui/CastProxy;

    const v5, 0x7f0a05fb

    invoke-virtual {v8, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Landroid/widget/TextView;

    iput-object v11, v0, Lstudio/scillarium/ottnavigator/f$d;->h:Landroid/widget/TextView;

    const v5, 0x7f0a0fbf

    invoke-virtual {v8, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout;

    iput-object v5, v0, Lstudio/scillarium/ottnavigator/f$d;->i:Landroid/widget/FrameLayout;

    const v5, 0x7f0a114b

    invoke-virtual {v8, v5}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lstudio/scillarium/ottnavigator/f$d;->j:Landroid/widget/TextView;

    const v6, 0x7f0a0ffd

    invoke-virtual {v8, v6}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iput-object v6, v0, Lstudio/scillarium/ottnavigator/f$d;->k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    const v7, 0x7f0a0fff

    invoke-virtual {v8, v7}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iput-object v7, v0, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    new-instance v12, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    const/4 v13, 0x6

    const/4 v14, 0x0

    invoke-direct {v12, v8, v14, v13}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-boolean v13, Lvh/m1;->a:Z

    const/16 v13, 0x20

    invoke-static {v13}, Lvh/m1;->m(I)I

    move-result v13

    invoke-virtual {v12, v13}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemSizePx(I)V

    const/4 v13, 0x2

    invoke-static {v13}, Lvh/m1;->m(I)I

    move-result v15

    invoke-virtual {v12, v15}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemPaddingPx(I)V

    const v15, 0x3f19999a    # 0.6f

    invoke-virtual {v12, v15}, Landroid/view/View;->setAlpha(F)V

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v15, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const v13, 0x800033

    iput v13, v15, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v1, v12, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x2

    const/16 v16, 0x0

    const/16 v17, 0x18

    const-string v13, "lock"

    move-object v15, v14

    const/16 v14, 0x33f

    move-object/from16 v18, v15

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    move-result-object v12

    iput-object v12, v0, Lstudio/scillarium/ottnavigator/f$d;->m:Landroid/view/View;

    sget-object v12, Lkg/g3;->s1:Lkg/g3;

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Lkg/g3;->l(Z)Z

    move-result v12

    iput-boolean v12, v0, Lstudio/scillarium/ottnavigator/f$d;->n:Z

    new-instance v14, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v14, v13}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v14, v0, Lstudio/scillarium/ottnavigator/f$d;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v14, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v14, v13}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v14, v0, Lstudio/scillarium/ottnavigator/f$d;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v14, v3, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v14, :cond_f6

    goto :goto_f8

    :cond_f6
    move-object/from16 v14, v18

    :goto_f8
    iget-object v14, v14, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, ""

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-virtual {v6, v2}, Landroid/view/View;->setAlpha(F)V

    const/16 v5, 0xff

    invoke-virtual {v6, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    sget-object v5, Lvh/k;->a:Ljava/lang/Integer;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const/4 v14, 0x0

    :try_start_114
    const-string v15, "screen_brightness"

    invoke-static {v5, v15}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v5
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_11a} :catch_11b

    goto :goto_11d

    :catch_11b
    nop

    const/4 v5, 0x0

    :goto_11d
    invoke-virtual {v6, v5}, Landroid/widget/ProgressBar;->setProgress(I)V

    new-instance v5, Ljg/o1;

    invoke-direct {v5, v0, v3}, Ljg/o1;-><init>(Lstudio/scillarium/ottnavigator/f$d;Lstudio/scillarium/ottnavigator/f;)V

    invoke-virtual {v6, v5}, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->setListener(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;)V

    invoke-virtual {v6, v2}, Landroid/view/View;->setAlpha(F)V

    const/4 v15, 0x3

    if-eqz v12, :cond_142

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 v2, 0x64

    goto :goto_158

    :cond_142
    const-string v2, "audio"

    invoke-virtual {v8, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    sget-object v5, Lah/e2;->a:Lah/e2;

    new-instance v6, Lah/b1;

    invoke-direct {v6, v13, v2, v0}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v6}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    invoke-virtual {v2, v15}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    :goto_158
    invoke-virtual {v7, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    new-instance v2, Ljg/p1;

    invoke-direct {v2, v0, v3}, Ljg/p1;-><init>(Lstudio/scillarium/ottnavigator/f$d;Lstudio/scillarium/ottnavigator/f;)V

    invoke-virtual {v7, v2}, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->setListener(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;)V

    invoke-virtual {v4, v14}, Landroid/view/View;->setFocusable(Z)V

    new-instance v2, Lhh/p;

    invoke-direct {v2, v1, v3, v0}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setPositionListener(Lpc/l;)V

    new-instance v2, Lgh/k;

    invoke-direct {v2, v3, v1}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setBeginTrackingListener(Lpc/a;)V

    new-instance v2, Lah/v;

    invoke-direct {v2, v15, v3, v0}, Lah/v;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/ramotion/fluidslider/FluidSlider;->setEndTrackingListener(Lpc/a;)V

    sget v2, Lrh/k;->a:I

    new-instance v12, Leg/a;

    invoke-direct {v12, v3, v1}, Leg/a;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lstudio/scillarium/ottnavigator/f$d$a;

    const-string v6, "processAction(Lstudio/scillarium/ottnavigator/config/PlayAction;)Z"

    const/4 v7, 0x0

    const/4 v2, 0x1

    const-class v4, Lstudio/scillarium/ottnavigator/f;

    const-string v5, "processAction"

    invoke-direct/range {v1 .. v7}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v4, Lah/u1;

    invoke-direct {v4, v3, v15}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lah/y0;

    const/4 v2, 0x4

    invoke-direct {v5, v3, v2}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    const/4 v7, 0x0

    move-object v3, v1

    move-object v1, v8

    const/16 v8, 0x60

    const/4 v6, 0x0

    move-object v2, v12

    invoke-static/range {v1 .. v8}, Lrh/k;->a(Landroid/content/Context;Lpc/a;Lpc/l;Lpc/a;Lah/y0;Lah/r4;Lah/s4;I)Landroid/view/GestureDetector;

    move-result-object v2

    const v3, 0x7f0a04ec

    invoke-virtual {v1, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/unity3d/ads/adplayer/a;

    invoke-direct {v4, v2, v13}, Lcom/unity3d/ads/adplayer/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    sget-object v2, Lkg/g3;->q3:Lkg/g3;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lkg/g3;->p:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-virtual {v2, v13}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-eqz v2, :cond_1de

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_1df

    :cond_1de
    const/4 v2, 0x0

    :goto_1df
    invoke-static {v11, v2}, Lrh/m;->b(Landroid/widget/TextView;I)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v2, :cond_1e9

    goto :goto_1eb

    :cond_1e9
    move-object/from16 v3, v18

    :goto_1eb
    if-eqz v3, :cond_1f0

    invoke-virtual {v11, v14}, Landroid/view/View;->setVisibility(I)V

    :cond_1f0
    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v2

    if-nez v2, :cond_203

    invoke-static/range {v18 .. v18}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_1ff

    goto :goto_203

    :cond_1ff
    invoke-static {v1, v10}, Log/j;->b(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/CastProxy;)V

    goto :goto_20a

    :cond_203
    :goto_203
    if-eqz v10, :cond_20a

    const/16 v2, 0x8

    invoke-virtual {v10, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_20a
    :goto_20a
    invoke-static {v1, v9}, Lsg/a;->a(Landroid/app/Activity;Lcom/google/android/exoplayer2/ui/SubtitleView;)V

    return-void
.end method

.method public static a(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 7

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->clearAnimation()V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v2, Landroid/view/animation/AlphaAnimation;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v3, v4}, Landroid/view/animation/Animation;->setDuration(J)V

    new-instance v1, Lstudio/scillarium/ottnavigator/f$d$b;

    invoke-direct {v1, p1, v0, p0}, Lstudio/scillarium/ottnavigator/f$d$b;-><init>(Ljava/util/concurrent/atomic/AtomicInteger;ILstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;)V

    invoke-virtual {v2, v1}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.d.a (studio.scillarium.ottnavigator.f$d$a)
.class public final synthetic Lstudio/scillarium/ottnavigator/f$d$a;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/l<",
        "Lkg/e3;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkg/e3;

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/f;

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/f;->d(Lkg/e3;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class studio.scillarium.ottnavigator.f.d.b (studio.scillarium.ottnavigator.f$d$b)
.class public final Lstudio/scillarium/ottnavigator/f$d$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic b:I

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/atomic/AtomicInteger;ILstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$d$b;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p2, p0, Lstudio/scillarium/ottnavigator/f$d$b;->b:I

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/f$d$b;->c:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 3

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/f$d$b;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    iget v0, p0, Lstudio/scillarium/ottnavigator/f$d$b;->b:I

    if-ne p1, v0, :cond_10

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/f$d$b;->c:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_10
    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

###### Class jg.o1 (jg.o1)
.class public final synthetic Ljg/o1;
.super Ljava/lang/Object;

# interfaces
.implements Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f$d;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/f$d;Lstudio/scillarium/ottnavigator/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/o1;->a:Lstudio/scillarium/ottnavigator/f$d;

    iput-object p2, p0, Ljg/o1;->b:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final onProgress(I)V
    .registers 5

    const/16 v0, 0xff

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v1, 0x14

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v1, p0, Ljg/o1;->a:Lstudio/scillarium/ottnavigator/f$d;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/f$d;->k:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f$d;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v2, v1}, Lstudio/scillarium/ottnavigator/f$d;->a(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V

    iget-object v1, p0, Ljg/o1;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    int-to-float p1, p1

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, v2, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    sput-object p1, Llh/q;->c:Ljava/lang/Float;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

###### Class jg.p1 (jg.p1)
.class public final synthetic Ljg/p1;
.super Ljava/lang/Object;

# interfaces
.implements Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f$d;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/f$d;Lstudio/scillarium/ottnavigator/f;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/p1;->a:Lstudio/scillarium/ottnavigator/f$d;

    iput-object p2, p0, Ljg/p1;->b:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final onProgress(I)V
    .registers 7

    iget-object v0, p0, Ljg/p1;->a:Lstudio/scillarium/ottnavigator/f$d;

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/f$d;->n:Z

    iget-object v2, p0, Ljg/p1;->b:Lstudio/scillarium/ottnavigator/f;

    const/4 v3, 0x0

    if-eqz v1, :cond_36

    const/16 v1, 0x64

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "121"

    invoke-static {v3, v1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v1, :cond_50

    int-to-float p1, p1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p1, v2

    invoke-virtual {v1, p1}, Lc5/n1;->g0(F)V

    goto :goto_50

    :cond_36
    :try_start_36
    iget-object v1, v2, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v4

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v1, v2, p1, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_50
    .catch Ljava/lang/SecurityException; {:try_start_36 .. :try_end_50} :catch_50

    :catch_50
    :cond_50
    :goto_50
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/f$d;->l:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$d;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {p1, v0}, Lstudio/scillarium/ottnavigator/f$d;->a(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.e (studio.scillarium.ottnavigator.f$e)
.class public final Lstudio/scillarium/ottnavigator/f$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic b:I


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$e;->a:Lstudio/scillarium/ottnavigator/f;

    iput p2, p0, Lstudio/scillarium/ottnavigator/f$e;->b:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f$e;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_15

    iget v1, p0, Lstudio/scillarium/ottnavigator/f$e;->b:I

    add-int/lit8 v1, v1, -0x1

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long v1, v1, v3

    invoke-virtual {v0, v1, v2}, Lc5/e;->s(J)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    return-void

    :catch_13
    move-exception v0

    goto :goto_16

    :cond_15
    return-void

    :goto_16
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.RunnableC0351f (studio.scillarium.ottnavigator.f$f)
.class public final Lstudio/scillarium/ottnavigator/f$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$f;->a:Lstudio/scillarium/ottnavigator/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f$f;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.f.g (studio.scillarium.ottnavigator.f$g)
.class public final Lstudio/scillarium/ottnavigator/f$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Z


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/f;Ljh/j;Ljava/lang/String;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/f$g;->a:Lstudio/scillarium/ottnavigator/f;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/f$g;->b:Ljh/j;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/f$g;->c:Ljava/lang/String;

    iput-boolean p4, p0, Lstudio/scillarium/ottnavigator/f$g;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/f$g;->a:Lstudio/scillarium/ottnavigator/f;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v2, :cond_8

    goto :goto_9

    :cond_8
    move-object v2, v1

    :goto_9
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/f$g;->b:Ljh/j;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/f$g;->c:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v3, Ljh/j;->c:Lfg/c;

    invoke-virtual {v5}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    iput-object v4, v2, Lstudio/scillarium/ottnavigator/f$a;->b:Ljava/lang/String;

    const-wide/16 v4, 0x0

    iput-wide v4, v2, Lstudio/scillarium/ottnavigator/f$a;->e:J

    iput-object v3, v2, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    iput-object v1, v2, Lstudio/scillarium/ottnavigator/f$a;->g:Lxg/b;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/f;->b:Lstudio/scillarium/ottnavigator/f$d;

    if-eqz v2, :cond_27

    goto :goto_28

    :cond_27
    move-object v2, v1

    :goto_28
    iget-object v3, v2, Lstudio/scillarium/ottnavigator/f$d;->e:Landroid/widget/TextView;

    iget-object v4, v2, Lstudio/scillarium/ottnavigator/f$d;->q:Lstudio/scillarium/ottnavigator/f;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v4, :cond_31

    goto :goto_32

    :cond_31
    move-object v4, v1

    :goto_32
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$a;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$d;->j:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/f$g;->d:Z

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/f;->j(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/f;->g(Z)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_47} :catch_48

    return-void

    :catch_48
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class jg.k1 (jg.k1)
.class public final synthetic Ljg/k1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(Ljh/j;Lstudio/scillarium/ottnavigator/f;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/k1;->a:Ljh/j;

    iput-object p2, p0, Ljg/k1;->b:Lstudio/scillarium/ottnavigator/f;

    iput-boolean p3, p0, Ljg/k1;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Ljg/k1;->a:Ljh/j;

    invoke-static {v1}, Lah/d5;->w(Ljh/j;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljg/k1;->b:Lstudio/scillarium/ottnavigator/f;

    const-wide/16 v4, 0x0

    if-nez v2, :cond_44

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/f$f;

    invoke-direct {v2, v3}, Lstudio/scillarium/ottnavigator/f$f;-><init>(Lstudio/scillarium/ottnavigator/f;)V

    cmp-long v3, v0, v4

    if-gtz v3, :cond_36

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_41

    :cond_36
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_41
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_44
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v0, Lstudio/scillarium/ottnavigator/f$g;

    iget-boolean v8, p0, Ljg/k1;->c:Z

    invoke-direct {v0, v3, v1, v2, v8}, Lstudio/scillarium/ottnavigator/f$g;-><init>(Lstudio/scillarium/ottnavigator/f;Ljh/j;Ljava/lang/String;Z)V

    cmp-long v1, v6, v4

    if-gtz v1, :cond_61

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_6c

    :cond_61
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_6c
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.l1 (jg.l1)
.class public final synthetic Ljg/l1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/f;

.field public final synthetic b:D


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/f;D)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/l1;->a:Lstudio/scillarium/ottnavigator/f;

    iput-wide p2, p0, Ljg/l1;->b:D

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Ljg/l1;->a:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_11

    new-instance v1, Lc5/f1;

    iget-wide v2, p0, Ljg/l1;->b:D

    double-to-float v2, v2

    invoke-direct {v1, v2}, Lc5/f1;-><init>(F)V

    invoke-virtual {v0, v1}, Lc5/n1;->setPlaybackParameters(Lc5/f1;)V

    :cond_11
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.r1 (jg.r1)
.class public final synthetic Ljg/r1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/i;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/i;I)V
    .registers 3

    iput p2, p0, Ljg/r1;->a:I

    iput-object p1, p0, Ljg/r1;->b:Lstudio/scillarium/ottnavigator/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Ljg/r1;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Ljg/r1;->b:Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lc5/n1;->B()Z

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1b
    iget-object v0, p0, Ljg/r1;->b:Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_25

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v0, :cond_2c

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    :cond_2c
    if-eqz v1, :cond_30

    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method

###### Class jg.s1 (jg.s1)
.class public final synthetic Ljg/s1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/i;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/i;I)V
    .registers 3

    iput p2, p0, Ljg/s1;->a:I

    iput-object p1, p0, Ljg/s1;->b:Lstudio/scillarium/ottnavigator/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Ljg/s1;->a:I

    packed-switch v0, :pswitch_data_40

    iget-object v0, p0, Ljg/s1;->b:Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/f;->e:Lc5/n1;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lc5/n1;->B()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lc5/n1;->m(Z)V

    :cond_16
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_19
    new-instance v0, Lsh/n;

    iget-object v1, p0, Ljg/s1;->b:Lstudio/scillarium/ottnavigator/i;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    const/4 v3, 0x0

    if-eqz v2, :cond_26

    move-object v4, v2

    goto :goto_27

    :cond_26
    move-object v4, v3

    :goto_27
    iget-object v4, v4, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v2, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v2, v3

    :goto_2d
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v2, :cond_33

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    :cond_33
    const/4 v2, 0x0

    invoke-direct {v0, v4, v3, v2}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v0, v1}, Lsh/n;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method

###### Class jg.u1 (jg.u1)
.class public final synthetic Ljg/u1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/i;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/i;I)V
    .registers 3

    iput p2, p0, Ljg/u1;->a:I

    iput-object p1, p0, Ljg/u1;->b:Lstudio/scillarium/ottnavigator/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    iget v1, v0, Ljg/u1;->a:I

    iget-object v2, v0, Ljg/u1;->b:Lstudio/scillarium/ottnavigator/i;

    packed-switch v1, :pswitch_data_e2

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget v2, v1, Lstudio/scillarium/ottnavigator/f;->s:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    const/16 v4, 0x8

    if-le v2, v4, :cond_14

    goto :goto_15

    :cond_14
    move v3, v2

    :goto_15
    iput v3, v1, Lstudio/scillarium/ottnavigator/f;->s:I

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/f;->b()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1d
    new-instance v3, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130412

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-direct {v3, v1, v5, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f130411

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v1, 0x4c4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v1, Lah/l5;

    const/4 v6, 0x5

    invoke-direct {v1, v2, v6}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const v20, 0xffae

    move-object v7, v5

    const/4 v8, 0x5

    const/4 v6, 0x0

    move-object v9, v7

    const/4 v7, 0x0

    const/4 v11, 0x5

    const/4 v8, 0x1

    move-object v12, v9

    const/4 v9, 0x0

    const/4 v13, 0x5

    const/4 v11, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    const/4 v15, 0x5

    const/4 v13, 0x0

    move-object/from16 v16, v14

    const/4 v14, 0x0

    const/16 v17, 0x5

    const/4 v15, 0x0

    move-object/from16 v18, v16

    const/16 v16, 0x0

    const/16 v19, 0x5

    const/16 v17, 0x0

    move-object/from16 v21, v18

    const/16 v18, 0x0

    move-object/from16 v19, v1

    const/4 v1, 0x5

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f1302d1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xde

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v5, Lah/a1;

    invoke-direct {v5, v2, v1}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v19, v5

    const/4 v5, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    new-instance v4, Lah/r2;

    const/4 v5, 0x3

    invoke-direct {v4, v2, v5}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance v5, Lah/c1;

    const/4 v6, 0x4

    invoke-direct {v5, v2, v6}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-static {v3, v1, v4, v5}, Lvh/h0;->e(Lsh/h;Landroid/app/Activity;Lpc/a;Lpc/a;)V

    invoke-static {}, Lxg/d;->b()Z

    move-result v1

    if-eqz v1, :cond_d9

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/f;->c:Lstudio/scillarium/ottnavigator/f$a;

    if-eqz v5, :cond_ae

    goto :goto_b0

    :cond_ae
    move-object/from16 v5, v21

    :goto_b0
    iget-object v1, v5, Lstudio/scillarium/ottnavigator/f$a;->f:Ljh/j;

    if-eqz v1, :cond_d9

    const/16 v1, 0x1d9

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v1, Lah/d0;

    invoke-direct {v1, v2, v6}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const v20, 0xffae

    const-string v4, "OpenSubtitles"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_d9
    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-virtual {v3, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_e2
    .packed-switch 0x0
        :pswitch_1d
    .end packed-switch
.end method

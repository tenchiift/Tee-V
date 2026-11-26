###### Class nh.o (nh.o)
.class public final Lnh/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 37

    move-object/from16 v0, p0

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v4}, Landroid/app/Activity;->isFinishing()Z

    move-result v4

    if-eqz v4, :cond_13

    goto/16 :goto_177

    :cond_13
    iget-object v4, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v6, 0x0

    if-eqz v5, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v5, v6

    :goto_1c
    iget-object v5, v5, Lnh/u;->p:Ljava/lang/Integer;

    if-eqz v5, :cond_25

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_2c

    :cond_25
    sget-object v5, Lkg/g3;->i1:Lkg/g3;

    invoke-virtual {v5, v2}, Lkg/g3;->t(Z)J

    move-result-wide v7

    long-to-int v5, v7

    :goto_2c
    const/4 v7, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x2

    if-gez v5, :cond_35

    :goto_31
    const-wide/16 v16, 0x0

    goto/16 :goto_167

    :cond_35
    sget-object v12, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    iget-wide v14, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->m:J

    sub-long/2addr v12, v14

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v14

    div-long/2addr v12, v14

    int-to-long v14, v5

    sub-long/2addr v14, v12

    new-instance v12, La3/b;

    invoke-direct {v12, v0, v7}, La3/b;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v16, 0xa

    cmp-long v13, v14, v16

    if-nez v13, :cond_63

    iget-boolean v13, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->D:Z

    if-nez v13, :cond_63

    iput-boolean v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->D:Z

    const/16 v4, 0xa

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v12, v4}, La3/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_31

    :cond_63
    const-wide/16 v16, 0x5

    cmp-long v13, v14, v16

    if-nez v13, :cond_78

    iget-boolean v13, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->E:Z

    if-nez v13, :cond_78

    iput-boolean v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->E:Z

    const/4 v4, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v12, v4}, La3/b;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_31

    :cond_78
    const-wide/16 v12, 0x1

    cmp-long v16, v14, v12

    if-nez v16, :cond_120

    const-wide/16 v16, 0x0

    iget-boolean v8, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->F:Z

    if-nez v8, :cond_122

    iput-boolean v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->F:Z

    new-instance v8, Lsh/h;

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    const v14, 0x7f130421

    invoke-virtual {v9, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-static {v12, v13, v14}, Lvh/j1;->g(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v14

    const-string v15, " "

    invoke-static {v9, v15, v14}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v14, 0x6

    invoke-direct {v8, v9, v6, v14}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v9, 0x7f1303ff

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v14

    invoke-virtual {v14, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    new-instance v9, Lah/l5;

    const/16 v14, 0x8

    invoke-direct {v9, v0, v14}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const v35, 0xfffe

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

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object/from16 v18, v8

    move-object/from16 v34, v9

    invoke-static/range {v18 .. v35}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v8, 0x7f13049b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-static {v12, v13, v9}, Lvh/j1;->g(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v15, v9}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const/16 v8, 0x3c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    const-wide/16 v12, 0x3e8

    long-to-double v12, v12

    mul-double v8, v8, v12

    double-to-long v8, v8

    new-instance v12, Lag/a0;

    invoke-direct {v12, v8, v9}, Lag/a0;-><init>(J)V

    new-instance v8, Lnh/n;

    invoke-direct {v8, v5, v10, v0}, Lnh/n;-><init>(IILjava/lang/Object;)V

    const v35, 0xbffe

    move-object/from16 v34, v8

    move-object/from16 v32, v12

    invoke-static/range {v18 .. v35}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v5, v18

    invoke-virtual {v5, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    goto :goto_167

    :cond_120
    const-wide/16 v16, 0x0

    :cond_122
    cmp-long v8, v14, v16

    if-gez v8, :cond_167

    iget-object v3, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_12b

    move-object v6, v3

    :cond_12b
    invoke-virtual {v6}, Lnh/u;->g()Z

    move-result v3

    if-eqz v3, :cond_134

    const-string v3, "live"

    goto :goto_136

    :cond_134
    const-string v3, "archive"

    :goto_136
    const-wide v8, 0xbce600000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v8, 0xbcfd00000000L

    invoke-static {v8, v9, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v12, 0xbd0200000000L

    invoke-static {v12, v13, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v8, v9, v10

    aput-object v3, v9, v2

    aput-object v1, v9, v11

    aput-object v5, v9, v7

    invoke-static {v6, v9}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v4}, Landroid/app/Activity;->finish()V

    return-void

    :cond_167
    :goto_167
    iget-object v4, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v4, :cond_16e

    goto :goto_16f

    :cond_16e
    move-object v4, v6

    :goto_16f
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudType()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    move-result-object v4

    sget-object v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->e:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-ne v4, v5, :cond_178

    :goto_177
    return-void

    :cond_178
    sget-object v4, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v4, Lah/s4;

    invoke-direct {v4, v0, v7}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4}, Lah/d1;->b(Lpc/l;)V

    iget-object v4, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v4, :cond_18a

    move-object v5, v4

    goto :goto_18b

    :cond_18a
    move-object v5, v6

    :goto_18b
    iget-wide v8, v5, Lnh/u;->h:J

    cmp-long v5, v8, v16

    if-nez v5, :cond_1a2

    if-eqz v4, :cond_194

    goto :goto_195

    :cond_194
    move-object v4, v6

    :goto_195
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    iput-wide v8, v4, Lnh/u;->h:J

    goto/16 :goto_2a3

    :cond_1a2
    sget-object v5, Lag/g0;->c:Lcc/n;

    if-eqz v4, :cond_1a7

    goto :goto_1a8

    :cond_1a7
    move-object v4, v6

    :goto_1a8
    iget-wide v4, v4, Lnh/u;->h:J

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v8

    add-long/2addr v8, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v3, v12

    cmp-long v5, v8, v3

    if-gez v5, :cond_2a3

    iget-object v3, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_1c1

    goto :goto_1c2

    :cond_1c1
    move-object v3, v6

    :goto_1c2
    invoke-virtual {v3}, Log/i0;->m()Log/i0$c;

    move-result-object v3

    sget-object v4, Log/i0$c;->c:Log/i0$c;

    if-ne v3, v4, :cond_1e6

    iget-object v3, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_1d1

    goto :goto_1d2

    :cond_1d1
    move-object v3, v6

    :goto_1d2
    invoke-virtual {v3}, Log/i0;->q()Z

    move-result v3

    if-nez v3, :cond_1e6

    const-wide v3, 0xbd2400000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v3, v10, [Ljava/lang/Object;

    invoke-static {v1, v3}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1e6
    iget-object v1, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_1ee

    move-object v3, v1

    goto :goto_1ef

    :cond_1ee
    move-object v3, v6

    :goto_1ef
    iget v3, v3, Lnh/u;->g:I

    and-int/2addr v3, v11

    if-ne v3, v11, :cond_1f6

    goto/16 :goto_2a3

    :cond_1f6
    if-eqz v1, :cond_1fa

    move-object v3, v1

    goto :goto_1fb

    :cond_1fa
    move-object v3, v6

    :goto_1fb
    if-eqz v1, :cond_1fe

    goto :goto_1ff

    :cond_1fe
    move-object v1, v6

    :goto_1ff
    iget v1, v1, Lnh/u;->g:I

    or-int/2addr v1, v11

    iput v1, v3, Lnh/u;->g:I

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    iget-object v3, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_212

    goto :goto_213

    :cond_212
    move-object v3, v6

    :goto_213
    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/r0;->a:Lah/r0$b;

    invoke-static {v3}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v4

    if-nez v4, :cond_240

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v4, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz v5, :cond_230

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_231

    :cond_230
    const/4 v5, 0x0

    :goto_231
    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, v4, Lah/m1;->t:Ljava/lang/Integer;

    sget-object v4, Lcc/r;->a:Lcc/r;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    goto :goto_27c

    :cond_240
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_244
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_27c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-virtual {v4}, Lng/e;->q()Lah/m1;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v4, Lah/m1;->t:Ljava/lang/Integer;

    if-eqz v5, :cond_260

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_261

    :cond_260
    const/4 v5, 0x0

    :goto_261
    add-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iput-object v5, v4, Lah/m1;->t:Ljava/lang/Integer;

    sget-object v4, Lcc/r;->a:Lcc/r;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->i:Lah/v1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lag/g0;->c:Lcc/n;

    iget-object v4, v4, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v4}, Lah/v1$a;->a()V

    goto :goto_244

    :cond_27c
    :goto_27c
    iget-object v1, v3, Lng/e;->f:Lng/c;

    if-nez v1, :cond_281

    goto :goto_2a3

    :cond_281
    invoke-virtual {v1}, Lng/c;->p()Lah/r;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v1, Lah/r;->d:Ljava/lang/Integer;

    if-eqz v3, :cond_290

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v10

    :cond_290
    add-int/2addr v10, v2

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v1, Lah/r;->d:Ljava/lang/Integer;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Lah/v1;->m()V

    :cond_2a3
    :goto_2a3
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->g:Lah/q5;

    invoke-virtual {v3}, Lah/q5;->g()Lcc/j;

    move-result-object v3

    if-eqz v3, :cond_302

    iget-object v4, v3, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Lah/q5$a;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    move-object v11, v3

    check-cast v11, Lng/e;

    sget-object v3, Lah/e2;->i:Lah/v1;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11}, Lah/v1;->h(Lng/e;)Z

    move-result v3

    if-eqz v3, :cond_2cd

    sget-object v3, Lng/b;->a:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    goto :goto_2cf

    :cond_2cd
    iget-object v3, v11, Lng/e;->f:Lng/c;

    :goto_2cf
    iget-boolean v5, v4, Lah/q5$a;->b:Z

    if-nez v5, :cond_2f6

    iget-object v8, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v12, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v3, :cond_2dc

    iget-object v3, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_2e4

    :cond_2dc
    iget-object v3, v11, Lng/e;->f:Lng/c;

    if-eqz v3, :cond_2e3

    iget-object v3, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_2e4

    :cond_2e3
    move-object v3, v6

    :goto_2e4
    iget-object v4, v11, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v12, v3, v4}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v16, 0x0

    const/16 v17, 0x70

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    invoke-static/range {v8 .. v17}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_302

    :cond_2f6
    sget-object v5, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v5, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v8, Lmg/s;

    invoke-direct {v8, v2, v0, v3}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v11, v4, v8}, Lvh/h0;->f(Landroid/app/Activity;Lng/e;Lah/q5$a;Lpc/l;)V

    :cond_302
    :goto_302
    iget-object v3, v0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_309

    move-object v6, v3

    :cond_309
    new-instance v3, Lch/m;

    invoke-direct {v3, v0, v7}, Lch/m;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Llh/r;

    invoke-direct {v4, v2, v6, v3}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v4}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final run()V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lnh/o;->a()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_b

    :catch_4
    move-exception v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_b
    iget-object v0, p0, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_27
    return-void
.end method

###### Class nh.f0 (nh.f0)
.class public final Lnh/f0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final b:Lnh/u;

.field public c:J

.field public final d:J

.field public final e:Lcc/n;

.field public final f:Lcc/n;

.field public final g:Lcc/n;

.field public h:J


# direct methods
.method public constructor <init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, p0, Lnh/f0;->b:Lnh/u;

    sget-object p1, Lkg/g3;->t3:Lkg/g3;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lkg/g3;->t(Z)J

    move-result-wide p1

    long-to-int p2, p1

    int-to-long p1, p2

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    iput-wide p1, p0, Lnh/f0;->d:J

    new-instance p1, Lah/r2;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lnh/f0;->e:Lcc/n;

    new-instance p1, Lah/c1;

    const/16 p2, 0x8

    invoke-direct {p1, p0, p2}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lnh/f0;->f:Lcc/n;

    new-instance p1, Lah/d0;

    const/4 p2, 0x7

    invoke-direct {p1, p0, p2}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lnh/f0;->g:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 12

    sget-object v0, Log/i0$c;->c:Log/i0$c;

    iget-object v1, p0, Lnh/f0;->b:Lnh/u;

    iget-object v2, v1, Lnh/u;->d:Lng/h;

    const/4 v3, 0x0

    if-eqz p1, :cond_72

    iget-boolean p1, v1, Lnh/u;->o:Z

    if-nez p1, :cond_72

    if-eqz v2, :cond_72

    invoke-virtual {v1}, Lnh/u;->e()Z

    move-result p1

    if-eqz p1, :cond_72

    iget-object p1, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v3

    :goto_1d
    invoke-virtual {p1}, Log/i0;->r()Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_72

    :cond_24
    invoke-virtual {p1}, Log/i0;->q()Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_31

    :cond_2b
    invoke-virtual {p1}, Log/i0;->m()Log/i0$c;

    move-result-object p1

    if-ne p1, v0, :cond_72

    :goto_31
    iget-object p1, p0, Lnh/f0;->b:Lnh/u;

    iget-wide v4, p1, Lnh/u;->f:J

    iget-object p1, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object p1, v3

    :goto_3d
    invoke-virtual {p1}, Log/i0;->f()J

    move-result-wide v6

    add-long/2addr v6, v4

    invoke-virtual {v2}, Lng/h;->p()J

    move-result-wide v4

    cmp-long p1, v6, v4

    if-lez p1, :cond_72

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-wide v4, p0, Lnh/f0;->h:J

    const/16 p1, 0x4e20

    int-to-long v6, p1

    add-long/2addr v4, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long p1, v4, v6

    if-gez p1, :cond_72

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v3, Lag/g0;->a:J

    add-long/2addr v0, v3

    iput-wide v0, p0, Lnh/f0;->h:J

    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v0, Ljg/y0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v2, p0}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_72
    :goto_72
    iget-object p1, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz p1, :cond_79

    goto :goto_7a

    :cond_79
    move-object p1, v3

    :goto_7a
    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->p:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    if-eqz v1, :cond_8a

    iget-object v4, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v4, :cond_83

    move-object v4, v3

    :cond_83
    invoke-virtual {v4}, Lnh/u;->g()Z

    move-result v4

    invoke-virtual {v1, v2, v4}, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b(Lng/h;Z)V

    :cond_8a
    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->s:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez v1, :cond_8f

    move-object v1, v3

    :cond_8f
    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_94

    goto :goto_95

    :cond_94
    move-object v1, v3

    :goto_95
    invoke-virtual {v1}, Log/i0;->r()Z

    move-result v2

    if-nez v2, :cond_9d

    goto/16 :goto_10c

    :cond_9d
    invoke-virtual {v1}, Log/i0;->q()Z

    move-result v2

    if-eqz v2, :cond_a4

    goto :goto_aa

    :cond_a4
    invoke-virtual {v1}, Log/i0;->m()Log/i0$c;

    move-result-object v2

    if-ne v2, v0, :cond_10c

    :goto_aa
    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_af

    move-object v0, v3

    :cond_af
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_dd

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_ba

    move-object v0, v3

    :cond_ba
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    if-nez v0, :cond_10c

    iget-boolean v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->u:Z

    if-nez v0, :cond_10c

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_ca

    move-object v2, v3

    goto :goto_cb

    :cond_ca
    move-object v2, v0

    :goto_cb
    iget-boolean v2, v2, Lnh/u;->o:Z

    if-nez v2, :cond_10c

    if-nez v0, :cond_d2

    move-object v0, v3

    :cond_d2
    iget-wide v4, v0, Lnh/u;->f:J

    invoke-virtual {v1}, Log/i0;->f()J

    move-result-wide v0

    add-long/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    goto :goto_10c

    :cond_dd
    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_e2

    move-object v0, v3

    :cond_e2
    invoke-virtual {v0}, Lnh/u;->h()Z

    move-result v0

    if-eqz v0, :cond_10c

    iget-boolean v0, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->u:Z

    if-nez v0, :cond_10c

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f()V

    invoke-virtual {v1}, Log/i0;->h()J

    move-result-wide v0

    iget-object v2, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_f8

    move-object v2, v3

    :cond_f8
    iget-object v2, v2, Lnh/u;->y:Log/i0$b;

    if-eqz v2, :cond_ff

    iget-wide v4, v2, Log/i0$b;->a:J

    goto :goto_101

    :cond_ff
    const-wide/16 v4, 0x1

    :goto_101
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez p1, :cond_106

    move-object p1, v3

    :cond_106
    long-to-float v0, v0

    long-to-float v1, v4

    div-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    :cond_10c
    :goto_10c
    iget-object p1, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, p0, Lnh/f0;->b:Lnh/u;

    iget-object v1, v0, Lnh/u;->x:Lxg/b;

    if-eqz v1, :cond_12d

    iget-object v1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    if-nez v1, :cond_14d

    new-instance v1, Lnh/e0;

    invoke-direct {v1, v0, p1}, Lnh/e0;-><init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    iput-object v1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_12d
    iget-object v1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    if-eqz v1, :cond_14d

    iget-object v2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/e;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v3, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    iget-object p1, v0, Lnh/u;->z:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    invoke-virtual {p1}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    :cond_14d
    return-void
.end method

.method public final b()V
    .registers 22

    move-object/from16 v0, p0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    const-wide/16 v4, 0x3e8

    const/4 v6, 0x0

    if-eqz v3, :cond_79

    iget-wide v7, v3, Lng/f;->b:J

    add-long/2addr v7, v4

    sget-object v9, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    cmp-long v11, v7, v9

    if-gez v11, :cond_79

    iget-object v7, v0, Lnh/f0;->b:Lnh/u;

    invoke-virtual {v7}, Lnh/u;->e()Z

    move-result v7

    if-eqz v7, :cond_42

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v0, Lnh/f0;->b:Lnh/u;

    iget-wide v8, v8, Lnh/u;->f:J

    iget-object v10, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v10, :cond_33

    goto :goto_34

    :cond_33
    move-object v10, v6

    :goto_34
    invoke-virtual {v10}, Log/i0;->f()J

    move-result-wide v10

    add-long/2addr v10, v8

    invoke-static {v3}, Lng/g;->a(Lng/f;)J

    move-result-wide v8

    add-long/2addr v8, v10

    invoke-virtual {v7, v8, v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->G(J)V

    goto :goto_74

    :cond_42
    iget-object v7, v0, Lnh/f0;->b:Lnh/u;

    invoke-virtual {v7}, Lnh/u;->h()Z

    move-result v7

    if-eqz v7, :cond_74

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v7, :cond_51

    goto :goto_52

    :cond_51
    move-object v7, v6

    :goto_52
    invoke-virtual {v7}, Log/i0;->h()J

    move-result-wide v7

    iget-object v9, v0, Lnh/f0;->b:Lnh/u;

    iget-object v9, v9, Lnh/u;->y:Log/i0$b;

    if-eqz v9, :cond_60

    iget-wide v9, v9, Log/i0$b;->a:J

    :goto_5e
    move-wide v15, v9

    goto :goto_63

    :cond_60
    const-wide/16 v9, 0x1

    goto :goto_5e

    :goto_63
    invoke-static {v3}, Lng/g;->a(Lng/f;)J

    move-result-wide v9

    add-long v11, v9, v7

    const-wide/16 v13, 0x0

    invoke-static/range {v11 .. v16}, Luc/j;->r(JJJ)J

    move-result-wide v7

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v7, v8}, Lstudio/scillarium/ottnavigator/PlayerActivity;->F(J)V

    :cond_74
    :goto_74
    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v3, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    :cond_79
    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_80

    goto :goto_81

    :cond_80
    move-object v3, v6

    :goto_81
    iget-wide v7, v0, Lnh/f0;->c:J

    iget-object v9, v3, Log/i0;->a:Lnh/u;

    invoke-virtual {v3}, Log/i0;->m()Log/i0$c;

    move-result-object v10

    sget-object v11, Log/i0$c;->c:Log/i0$c;

    const-wide/16 v12, 0x0

    if-ne v10, v11, :cond_ba

    invoke-virtual {v3}, Log/i0;->q()Z

    move-result v10

    if-nez v10, :cond_ba

    const/4 v10, 0x4

    int-to-long v14, v10

    rem-long/2addr v7, v14

    cmp-long v10, v7, v12

    if-nez v10, :cond_ba

    sget-object v7, Lnh/e;->a:Ljava/util/List;

    iget-object v14, v9, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v15, v9, Lnh/u;->m:Lnh/e$a;

    iget v7, v3, Log/i0;->i:I

    iget v8, v3, Log/i0;->j:I

    invoke-virtual {v3}, Log/i0;->g()D

    move-result-wide v18

    iget-object v3, v9, Lnh/u;->b:Lng/e;

    iget-object v3, v3, Lng/e;->a:Ljava/lang/String;

    move-object/from16 v20, v3

    move/from16 v16, v7

    move/from16 v17, v8

    invoke-static/range {v14 .. v20}, Lnh/e;->c(Landroid/app/Activity;Lnh/e$a;IIDLjava/lang/String;)Lnh/e$a;

    move-result-object v3

    iput-object v3, v9, Lnh/u;->m:Lnh/e$a;

    :cond_ba
    iget-object v3, v0, Lnh/f0;->b:Lnh/u;

    iget-wide v7, v0, Lnh/f0;->c:J

    invoke-virtual {v3, v7, v8}, Lnh/u;->i(J)Z

    move-result v3

    if-eqz v3, :cond_de

    sget-object v3, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v3, v0, Lnh/f0;->b:Lnh/u;

    iget-wide v7, v0, Lnh/f0;->c:J

    const-wide v9, 0xc4b00000000L

    sget-object v14, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v9, Lah/e2;->a:Lah/e2;

    new-instance v10, Lvh/e0;

    invoke-direct {v10, v3, v7, v8}, Lvh/e0;-><init>(Lnh/u;J)V

    invoke-static {v9, v10}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_de
    iget-object v3, v0, Lnh/f0;->b:Lnh/u;

    invoke-virtual {v3}, Lnh/u;->g()Z

    move-result v3

    const/4 v7, 0x0

    if-eqz v3, :cond_152

    iget-object v3, v0, Lnh/f0;->b:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    iget-boolean v3, v3, Lng/e;->k:Z

    if-nez v3, :cond_152

    iget-wide v8, v0, Lnh/f0;->c:J

    const/4 v3, 0x3

    int-to-long v14, v3

    rem-long/2addr v8, v14

    cmp-long v3, v8, v12

    if-nez v3, :cond_152

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_ff

    goto :goto_100

    :cond_ff
    move-object v3, v6

    :goto_100
    invoke-virtual {v3}, Log/i0;->i()Log/i0$b;

    move-result-object v3

    iget-object v8, v0, Lnh/f0;->b:Lnh/u;

    iget-object v9, v8, Lnh/u;->y:Log/i0$b;

    if-nez v9, :cond_10c

    if-nez v3, :cond_118

    :cond_10c
    if-eqz v9, :cond_11a

    if-eqz v3, :cond_11a

    iget-wide v9, v9, Log/i0$b;->a:J

    iget-wide v12, v3, Log/i0$b;->a:J

    cmp-long v14, v9, v12

    if-eqz v14, :cond_11a

    :cond_118
    const/4 v9, 0x1

    goto :goto_11b

    :cond_11a
    const/4 v9, 0x0

    :goto_11b
    iput-object v3, v8, Lnh/u;->y:Log/i0$b;

    if-eqz v9, :cond_152

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_126

    goto :goto_127

    :cond_126
    move-object v3, v6

    :goto_127
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v3

    if-eqz v3, :cond_152

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_134

    goto :goto_135

    :cond_134
    move-object v3, v6

    :goto_135
    iget-object v8, v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v8, :cond_13a

    move-object v8, v6

    :cond_13a
    invoke-virtual {v8}, Lnh/u;->h()Z

    move-result v8

    if-eqz v8, :cond_152

    iget-object v8, v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f:Landroid/view/View;

    if-eqz v8, :cond_147

    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_147
    iget-object v8, v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v8, :cond_14c

    move-object v8, v6

    :cond_14c
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->f()V

    :cond_152
    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v3, :cond_159

    goto :goto_15a

    :cond_159
    move-object v3, v6

    :goto_15a
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getMarkerInPause$tv_release()Landroid/view/View;

    move-result-object v3

    iget-object v8, v0, Lnh/f0;->b:Lnh/u;

    iget-object v8, v8, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v8, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v8, :cond_167

    goto :goto_168

    :cond_167
    move-object v8, v6

    :goto_168
    invoke-virtual {v8}, Log/i0;->m()Log/i0$c;

    move-result-object v8

    const/16 v9, 0x8

    if-ne v8, v11, :cond_182

    iget-object v8, v0, Lnh/f0;->b:Lnh/u;

    iget-object v8, v8, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v8, v8, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v8, :cond_179

    goto :goto_17a

    :cond_179
    move-object v8, v6

    :goto_17a
    invoke-virtual {v8}, Log/i0;->q()Z

    move-result v8

    if-eqz v8, :cond_182

    const/4 v8, 0x0

    goto :goto_184

    :cond_182
    const/16 v8, 0x8

    :goto_184
    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v3, :cond_18e

    goto :goto_18f

    :cond_18e
    move-object v3, v6

    :goto_18f
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v8

    if-nez v8, :cond_199

    invoke-virtual {v3, v9}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1d5

    :cond_199
    sget-object v8, Lag/g0;->c:Lcc/n;

    iget-wide v12, v3, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->e:J

    sget-object v8, Lkg/g3;->t3:Lkg/g3;

    invoke-virtual {v8, v1}, Lkg/g3;->t(Z)J

    move-result-wide v14

    long-to-int v8, v14

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v14

    long-to-double v6, v4

    mul-double v14, v14, v6

    double-to-long v6, v14

    sget-object v14, Lkg/g3;->e3:Lkg/g3;

    invoke-virtual {v14, v1}, Lkg/g3;->t(Z)J

    move-result-wide v14

    long-to-int v15, v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    add-long/2addr v6, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    cmp-long v14, v6, v12

    if-gez v14, :cond_1d5

    invoke-virtual {v3, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a(Z)V

    const/4 v6, -0x1

    iput v6, v3, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    :cond_1d5
    :goto_1d5
    sget-object v3, Lkg/g3;->d1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_1e9

    iget-object v6, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v6, v2}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1e9

    const/4 v6, 0x1

    goto :goto_1ea

    :cond_1e9
    const/4 v6, 0x0

    :goto_1ea
    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v7, :cond_1f1

    goto :goto_1f2

    :cond_1f1
    const/4 v7, 0x0

    :goto_1f2
    invoke-virtual {v7}, Log/i0;->r()Z

    move-result v7

    if-eqz v7, :cond_300

    invoke-virtual {v0, v1}, Lnh/f0;->a(Z)V

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-wide v14, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    sub-long/2addr v12, v14

    iget-wide v14, v0, Lnh/f0;->d:J

    cmp-long v16, v12, v14

    if-lez v16, :cond_211

    const/4 v12, 0x1

    goto :goto_212

    :cond_211
    const/4 v12, 0x0

    :goto_212
    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v7, :cond_217

    goto :goto_218

    :cond_217
    const/4 v7, 0x0

    :goto_218
    invoke-virtual {v7}, Log/i0;->m()Log/i0$c;

    move-result-object v7

    if-ne v7, v11, :cond_220

    const/4 v7, 0x1

    goto :goto_221

    :cond_220
    const/4 v7, 0x0

    :goto_221
    iget-object v13, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v13, v13, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v13, :cond_228

    goto :goto_229

    :cond_228
    const/4 v13, 0x0

    :goto_229
    invoke-virtual {v13}, Log/i0;->q()Z

    move-result v13

    if-eqz v12, :cond_24e

    iget-object v14, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v14, v14, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v14, :cond_236

    goto :goto_237

    :cond_236
    const/4 v14, 0x0

    :goto_237
    invoke-virtual {v14}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v14

    if-eqz v14, :cond_24e

    if-nez v13, :cond_24e

    if-eqz v7, :cond_24e

    if-nez v6, :cond_24e

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v7, :cond_24a

    goto :goto_24b

    :cond_24a
    const/4 v7, 0x0

    :goto_24b
    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_24e
    if-eqz v12, :cond_252

    if-eqz v6, :cond_26d

    :cond_252
    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v7, :cond_259

    goto :goto_25a

    :cond_259
    const/4 v7, 0x0

    :goto_25a
    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v7

    if-nez v7, :cond_26d

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v7, :cond_268

    :goto_266
    const/4 v10, 0x0

    goto :goto_26a

    :cond_268
    const/4 v7, 0x0

    goto :goto_266

    :goto_26a
    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_26d
    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v7, :cond_274

    goto :goto_275

    :cond_274
    const/4 v7, 0x0

    :goto_275
    iget-object v12, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->d:Landroid/widget/TextView;

    invoke-virtual {v12}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-nez v12, :cond_2a3

    iget-object v12, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->d:Landroid/widget/TextView;

    sget-object v13, Lkg/g3;->r3:Lkg/g3;

    invoke-virtual {v13, v1}, Lkg/g3;->l(Z)Z

    move-result v13

    if-eqz v13, :cond_293

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    invoke-static {v13, v14}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v13

    goto :goto_2a0

    :cond_293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    sget-boolean v15, Lvh/j1;->a:Z

    invoke-static {v13, v14, v15}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v13

    :goto_2a0
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2a3
    iget-object v12, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    sget-object v13, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->e:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-ne v12, v13, :cond_2ad

    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c()V

    goto :goto_2e7

    :cond_2ad
    iget-object v12, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v12, :cond_2b2

    const/4 v12, 0x0

    :cond_2b2
    iget-object v12, v12, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v12, v12, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v12, :cond_2b9

    goto :goto_2ba

    :cond_2b9
    const/4 v12, 0x0

    :goto_2ba
    invoke-virtual {v12}, Log/i0;->m()Log/i0$c;

    move-result-object v12

    if-eq v12, v11, :cond_2c9

    sget-object v11, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->c:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {v7, v11}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c()V

    goto :goto_2e7

    :cond_2c9
    iget-wide v11, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->k:J

    const/16 v13, 0x7d0

    int-to-long v13, v13

    add-long/2addr v11, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    cmp-long v15, v11, v13

    if-lez v15, :cond_2e2

    iget-object v11, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-eqz v11, :cond_2e2

    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c()V

    goto :goto_2e7

    :cond_2e2
    iget-object v11, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {v11}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a()V

    :goto_2e7
    iget-object v11, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->e:Landroid/view/View;

    iget-boolean v12, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->p:Z

    if-eqz v12, :cond_2fa

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v7, :cond_2f2

    const/4 v7, 0x0

    :cond_2f2
    invoke-virtual {v7}, Lnh/u;->e()Z

    move-result v7

    if-eqz v7, :cond_2fa

    const/4 v7, 0x0

    goto :goto_2fc

    :cond_2fa
    const/16 v7, 0x8

    :goto_2fc
    invoke-virtual {v11, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_30d

    :cond_300
    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v7, :cond_308

    :goto_306
    const/4 v10, 0x0

    goto :goto_30a

    :cond_308
    const/4 v7, 0x0

    goto :goto_306

    :goto_30a
    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    :goto_30d
    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v7, :cond_314

    goto :goto_315

    :cond_314
    const/4 v7, 0x0

    :goto_315
    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudType()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    move-result-object v7

    sget-object v11, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-ne v7, v11, :cond_360

    sget-object v7, Lag/g0;->c:Lcc/n;

    iget-object v7, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v7, :cond_326

    goto :goto_327

    :cond_326
    const/4 v7, 0x0

    :goto_327
    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudRequestedAt()J

    move-result-wide v11

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    long-to-double v4, v4

    mul-double v13, v13, v4

    double-to-long v4, v13

    add-long/2addr v11, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v4, v13

    cmp-long v7, v11, v4

    if-gez v7, :cond_340

    goto :goto_360

    :cond_340
    iget-object v4, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v4, :cond_347

    goto :goto_348

    :cond_347
    const/4 v4, 0x0

    :goto_348
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v4

    if-eqz v4, :cond_360

    iget-object v4, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v4, :cond_35c

    goto :goto_35d

    :cond_35c
    const/4 v4, 0x0

    :goto_35d
    invoke-virtual {v4, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_360
    :goto_360
    if-eqz v3, :cond_469

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentSkipListSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_371

    goto :goto_372

    :cond_371
    const/4 v3, 0x0

    :goto_372
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, 0x0

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    sget-object v3, Lkg/g3;->b1:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_469

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_486

    goto/16 :goto_469

    :sswitch_38e
    const-string v3, "edget"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3ac

    goto/16 :goto_469

    :sswitch_398
    const-string v3, "edgeb"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_409

    goto/16 :goto_469

    :sswitch_3a2
    const-string v3, "edget2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3ac

    goto/16 :goto_469

    :cond_3ac
    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_3b3

    goto :goto_3b4

    :cond_3b3
    const/4 v3, 0x0

    :goto_3b4
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v4, :cond_3c1

    goto :goto_3c2

    :cond_3c1
    const/4 v4, 0x0

    :goto_3c2
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v4

    if-nez v4, :cond_3cd

    const/4 v10, 0x0

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto/16 :goto_469

    :cond_3cd
    const/4 v10, 0x0

    if-eqz v2, :cond_3d4

    iget v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-gtz v4, :cond_469

    :cond_3d4
    if-nez v2, :cond_3da

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto/16 :goto_469

    :cond_3da
    const-string v2, "2"

    invoke-static {v1, v2, v10}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3ef

    iget-object v1, v0, Lnh/f0;->f:Lcc/n;

    :goto_3e4
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_3f2

    :cond_3ef
    iget-object v1, v0, Lnh/f0;->e:Lcc/n;

    goto :goto_3e4

    :goto_3f2
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto/16 :goto_469

    :sswitch_3f6
    const-string v3, "edgeb3"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_409

    goto/16 :goto_469

    :sswitch_400
    const-string v3, "edgeb2"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_409

    goto :goto_469

    :cond_409
    iget-object v3, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_410

    goto :goto_411

    :cond_410
    const/4 v3, 0x0

    :goto_411
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v4, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v4, :cond_41e

    goto :goto_41f

    :cond_41e
    const/4 v4, 0x0

    :goto_41f
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v4

    if-nez v4, :cond_429

    const/4 v10, 0x0

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_469

    :cond_429
    const/4 v10, 0x0

    if-eqz v6, :cond_430

    iget v4, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-gtz v4, :cond_469

    :cond_430
    if-nez v2, :cond_435

    iput v10, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_469

    :cond_435
    invoke-static {v1}, Lxc/o;->p0(Ljava/lang/CharSequence;)C

    move-result v1

    const/16 v2, 0x32

    if-eq v1, v2, :cond_45b

    const/16 v2, 0x33

    if-eq v1, v2, :cond_44e

    iget-object v1, v0, Lnh/f0;->e:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_467

    :cond_44e
    iget-object v1, v0, Lnh/f0;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_467

    :cond_45b
    iget-object v1, v0, Lnh/f0;->f:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    :goto_467
    iput v1, v3, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    :cond_469
    :goto_469
    iget-object v1, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_470

    goto :goto_471

    :cond_470
    const/4 v1, 0x0

    :goto_471
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v1

    if-eqz v1, :cond_485

    iget-object v1, v0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_47f

    move-object v6, v1

    goto :goto_480

    :cond_47f
    const/4 v6, 0x0

    :goto_480
    iget-wide v1, v0, Lnh/f0;->c:J

    invoke-virtual {v6, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->d(J)V

    :cond_485
    return-void

    :sswitch_data_486
    .sparse-switch
        -0x4df50173 -> :sswitch_400
        -0x4df50172 -> :sswitch_3f6
        -0x4df4ff45 -> :sswitch_3a2
        0x5be4a45 -> :sswitch_398
        0x5be4a57 -> :sswitch_38e
    .end sparse-switch
.end method

.method public final run()V
    .registers 5

    iget-wide v0, p0, Lnh/f0;->c:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnh/f0;->c:J

    :try_start_7
    invoke-virtual {p0}, Lnh/f0;->b()V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_a} :catch_b

    goto :goto_12

    :catch_b
    move-exception v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_12
    iget-object v0, p0, Lnh/f0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_27

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    const-wide/16 v1, 0x14d

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_27
    return-void
.end method

###### Class nh.l (nh.l)
.class public final Lnh/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final b:Lnh/u;

.field public c:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p1, p0, Lnh/l;->b:Lnh/u;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-instance v0, Lcc/j;

    invoke-direct {v0, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lnh/l;->c:Lcc/j;

    return-void
.end method

.method public static a(Lnh/l;Landroid/view/Display$Mode;)Lcc/r;
    .registers 3

    iget-object p0, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getModeId()I

    move-result p1

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_1b
    sget-object p0, Lcc/r;->a:Lcc/r;

    return-object p0
.end method


# virtual methods
.method public final b(ILandroid/view/KeyEvent;)Z
    .registers 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    goto/16 :goto_fb

    :cond_d
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v4, p0, Lnh/l;->c:Lcc/j;

    sget-object v1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_41

    iget-object v3, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v3, :cond_38

    goto :goto_39

    :cond_38
    move-object v3, v4

    :goto_39
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v3

    if-eqz v3, :cond_41

    goto/16 :goto_e6

    :cond_41
    sget-object v3, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v3, p0, Lnh/l;->b:Lnh/u;

    invoke-static {p1, v3}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v3

    sget-object v6, Lkg/e3;->h:Lkg/e3;

    if-eq v3, v6, :cond_61

    iget-object v7, v3, Lkg/e3;->d:Lpc/a;

    if-eqz v7, :cond_61

    invoke-interface {v7}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-ne v7, v5, :cond_61

    invoke-virtual {p0, v3, v4}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    return v5

    :cond_61
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_230

    const/16 v1, 0x13

    if-eq p1, v1, :cond_230

    const/16 v1, 0x14

    if-eq p1, v1, :cond_230

    const/16 v1, 0x52

    if-ne p1, v1, :cond_79

    goto/16 :goto_230

    :cond_79
    const/16 v1, 0x16

    const/16 v7, 0x15

    if-eq p1, v7, :cond_81

    if-ne p1, v1, :cond_97

    :cond_81
    iget-object v8, p0, Lnh/l;->b:Lnh/u;

    invoke-virtual {v8}, Lnh/u;->g()Z

    move-result v8

    if-eqz v8, :cond_91

    iget-object v8, p0, Lnh/l;->b:Lnh/u;

    invoke-virtual {v8}, Lnh/u;->h()Z

    move-result v8

    if-eqz v8, :cond_93

    :cond_91
    if-eq v3, v6, :cond_97

    :cond_93
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    return v5

    :cond_97
    if-eq v3, v6, :cond_9a

    goto :goto_e6

    :cond_9a
    iget-object v3, p0, Lnh/l;->b:Lnh/u;

    iget-boolean v6, v3, Lnh/u;->r:Z

    if-eqz v6, :cond_a1

    goto :goto_e6

    :cond_a1
    const/16 v6, 0xf

    const/4 v8, 0x2

    if-eq p1, v7, :cond_196

    const/16 v7, 0x113

    if-eq p1, v7, :cond_196

    const/16 v7, 0x59

    if-eq p1, v7, :cond_196

    const/16 v7, 0x89

    if-eq p1, v7, :cond_196

    const/16 v7, 0x68

    if-ne p1, v7, :cond_b8

    goto/16 :goto_196

    :cond_b8
    if-eq p1, v1, :cond_fc

    const/16 v1, 0x112

    if-eq p1, v1, :cond_fc

    const/16 v1, 0x5a

    if-eq p1, v1, :cond_fc

    const/16 v1, 0x8b

    if-eq p1, v1, :cond_fc

    const/16 v1, 0x69

    if-ne p1, v1, :cond_cb

    goto :goto_fc

    :cond_cb
    const/4 p2, 0x7

    if-gt p2, p1, :cond_e7

    const/16 p2, 0x11

    if-ge p1, p2, :cond_e7

    sget-object p1, Lkg/g3;->P:Lkg/g3;

    invoke-virtual {p1, v5}, Lkg/g3;->l(Z)Z

    move-result p1

    if-nez p1, :cond_fb

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result p1

    if-eqz p1, :cond_fb

    :goto_e6
    return v5

    :cond_e7
    const/16 p2, 0x57

    if-ne p1, p2, :cond_f1

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v3, p1}, Lvh/h0;->m(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    return v5

    :cond_f1
    const/16 p2, 0x58

    if-ne p1, p2, :cond_fb

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v3, p1}, Lvh/h0;->n(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    return v5

    :cond_fb
    :goto_fb
    return v2

    :cond_fc
    :goto_fc
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_17f

    iget-object p1, p0, Lnh/l;->b:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->e()Z

    move-result p1

    if-eqz p1, :cond_149

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v6, :cond_116

    const/4 p1, 0x1

    goto :goto_121

    :cond_116
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_120

    const/4 p1, 0x3

    goto :goto_121

    :cond_120
    const/4 p1, 0x5

    :goto_121
    iget-object p2, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, p2, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    if-eqz v1, :cond_130

    iget v2, v1, Lng/f;->a:I

    :cond_130
    add-int/2addr p1, v2

    if-nez p1, :cond_135

    move-object v1, v4

    goto :goto_13a

    :cond_135
    new-instance v1, Lng/f;

    invoke-direct {v1, p1, v6, v7}, Lng/f;-><init>(IJ)V

    :goto_13a
    invoke-virtual {p2, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_144

    goto :goto_145

    :cond_144
    move-object p1, v4

    :goto_145
    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    goto :goto_17f

    :cond_149
    iget-object p1, p0, Lnh/l;->b:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->h()Z

    move-result p1

    if-eqz p1, :cond_17f

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v6, :cond_158

    const/4 v8, 0x1

    :cond_158
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v6, v9

    if-eqz p2, :cond_167

    iget v2, p2, Lng/f;->a:I

    :cond_167
    add-int/2addr v8, v2

    if-nez v8, :cond_16c

    move-object p2, v4

    goto :goto_171

    :cond_16c
    new-instance p2, Lng/f;

    invoke-direct {p2, v8, v6, v7}, Lng/f;-><init>(IJ)V

    :goto_171
    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_17b

    goto :goto_17c

    :cond_17b
    move-object p1, v4

    :goto_17c
    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    :cond_17f
    :goto_17f
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p2, :cond_186

    move-object v4, p2

    :cond_186
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result p2

    xor-int/2addr p2, v5

    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return v5

    :cond_196
    :goto_196
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_219

    iget-object p1, p0, Lnh/l;->b:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->e()Z

    move-result p1

    if-eqz p1, :cond_1d8

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v6, :cond_1af

    const/4 v8, 0x1

    :cond_1af
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    neg-int v1, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    if-eqz p2, :cond_1bf

    iget v2, p2, Lng/f;->a:I

    :cond_1bf
    add-int/2addr v1, v2

    if-nez v1, :cond_1c4

    move-object p2, v4

    goto :goto_1c9

    :cond_1c4
    new-instance p2, Lng/f;

    invoke-direct {p2, v1, v6, v7}, Lng/f;-><init>(IJ)V

    :goto_1c9
    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_1d3

    goto :goto_1d4

    :cond_1d3
    move-object p1, v4

    :goto_1d4
    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    goto :goto_219

    :cond_1d8
    iget-object p1, p0, Lnh/l;->b:Lnh/u;

    iget-object v1, p1, Lnh/u;->b:Lng/e;

    iget-boolean v1, v1, Lng/e;->k:Z

    if-eqz v1, :cond_1e4

    invoke-static {p1, v2}, Lvh/h0;->c(Lnh/u;Z)V

    goto :goto_219

    :cond_1e4
    invoke-virtual {p1}, Lnh/u;->h()Z

    move-result p1

    if-eqz p1, :cond_219

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-ge p1, v6, :cond_1f1

    const/4 v8, 0x1

    :cond_1f1
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    neg-int v1, v8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    if-eqz p2, :cond_201

    iget v2, p2, Lng/f;->a:I

    :cond_201
    add-int/2addr v1, v2

    if-nez v1, :cond_206

    move-object p2, v4

    goto :goto_20b

    :cond_206
    new-instance p2, Lng/f;

    invoke-direct {p2, v1, v6, v7}, Lng/f;-><init>(IJ)V

    :goto_20b
    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_215

    goto :goto_216

    :cond_215
    move-object p1, v4

    :goto_216
    invoke-virtual {p1, v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    :cond_219
    :goto_219
    iget-object p1, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p2, :cond_220

    move-object v4, p2

    :cond_220
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result p2

    xor-int/2addr p2, v5

    invoke-virtual {p1, p2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return v5

    :cond_230
    :goto_230
    invoke-virtual {p2}, Landroid/view/KeyEvent;->startTracking()V

    return v5
.end method

.method public final c(ILandroid/view/KeyEvent;)Z
    .registers 12
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    goto/16 :goto_116

    :cond_b
    iget-object v0, p0, Lnh/l;->c:Lcc/j;

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, p1, :cond_113

    iget-object v0, p0, Lnh/l;->c:Lcc/j;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    const/16 v0, 0x7d0

    int-to-long v5, v0

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v0, v3, v5

    if-gez v0, :cond_33

    goto/16 :goto_113

    :cond_33
    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    iget-object v3, p0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v4, 0x0

    if-eqz v0, :cond_63

    iget-object v0, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_47

    goto :goto_48

    :cond_47
    move-object v0, v4

    :goto_48
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v0

    if-eqz v0, :cond_63

    iget-object v0, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_53

    goto :goto_54

    :cond_53
    move-object v0, v4

    :goto_54
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v5

    if-nez v5, :cond_5b

    goto :goto_63

    :cond_5b
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    if-eqz p1, :cond_117

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;->run()V

    return v2

    :cond_63
    :goto_63
    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, p0, Lnh/l;->b:Lnh/u;

    invoke-static {p1, v0}, Lvh/h0;->d(ILnh/u;)Lkg/e3;

    move-result-object v5

    sget-object v6, Lkg/e3;->h:Lkg/e3;

    if-eq v5, v6, :cond_86

    iget-object p1, v5, Lkg/e3;->d:Lpc/a;

    if-eqz p1, :cond_81

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, v2, :cond_81

    goto/16 :goto_117

    :cond_81
    invoke-virtual {p0, v5, v4}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    move-result p1

    return p1

    :cond_86
    const/16 v5, 0x4c

    if-ne p1, v5, :cond_a2

    invoke-virtual {p2, v2}, Landroid/view/KeyEvent;->hasModifiers(I)Z

    move-result p1

    if-eqz p1, :cond_99

    new-instance p1, Lsh/q1;

    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1}, Lsh/q1;->y()V

    return v2

    :cond_99
    new-instance p1, Lsh/q1;

    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v4}, Lsh/q1;->E(Lpc/a;)V

    return v2

    :cond_a2
    const/16 p2, 0xde

    if-ne p1, p2, :cond_af

    new-instance p1, Lsh/q1;

    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v4}, Lsh/q1;->D(Lpc/a;)V

    return v1

    :cond_af
    const/16 p2, 0xaf

    if-ne p1, p2, :cond_bc

    new-instance p1, Lsh/q1;

    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v4}, Lsh/q1;->D(Lpc/a;)V

    return v1

    :cond_bc
    const/16 p2, 0xf1

    if-ne p1, p2, :cond_c9

    new-instance p1, Lsh/q1;

    invoke-direct {p1, v0}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {p1, v4}, Lsh/q1;->u(Lpc/a;)V

    return v1

    :cond_c9
    const/4 p2, 0x7

    if-gt p2, p1, :cond_116

    const/16 v5, 0x11

    if-ge p1, v5, :cond_116

    sget-object v5, Lkg/g3;->P:Lkg/g3;

    invoke-virtual {v5, v2}, Lkg/g3;->l(Z)Z

    move-result v5

    if-nez v5, :cond_116

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_100

    iget-object v1, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_ee

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v1

    if-nez v1, :cond_f2

    :cond_ee
    iget-object v1, v0, Lnh/u;->b:Lng/e;

    iget-object v1, v1, Lng/e;->f:Lng/c;

    :cond_f2
    new-instance v3, Lsh/m;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sub-int/2addr p1, p2

    new-instance p2, Ljh/r;

    invoke-direct {p2, v1, p0, v2}, Ljh/r;-><init>(Lng/c;Ljava/lang/Object;I)V

    invoke-direct {v3, v0, v1, p1, p2}, Lsh/m;-><init>(Landroid/app/Activity;Lng/c;ILpc/l;)V

    return v2

    :cond_100
    sget-boolean p1, Lvh/m1;->a:Z

    const p1, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return v2

    :cond_113
    :goto_113
    const/4 p2, 0x4

    if-eq p1, p2, :cond_117

    :cond_116
    :goto_116
    return v1

    :cond_117
    :goto_117
    return v2
.end method

.method public final d(I)Z
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    sget-object p1, Lkg/g3;->l2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_16
    const/16 v0, 0x15

    if-ne p1, v0, :cond_21

    sget-object p1, Lkg/g3;->g2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_21
    const/16 v0, 0x16

    if-ne p1, v0, :cond_2c

    sget-object p1, Lkg/g3;->v2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_2c
    const/16 v0, 0x13

    if-ne p1, v0, :cond_37

    sget-object p1, Lkg/g3;->C2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_37
    const/16 v0, 0x14

    if-ne p1, v0, :cond_42

    sget-object p1, Lkg/g3;->d2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_42
    const/16 v0, 0x52

    if-ne p1, v0, :cond_4d

    sget-object p1, Lkg/g3;->i2:Lkg/g3;

    invoke-virtual {p1}, Lkg/g3;->u()Lkg/e3;

    move-result-object p1

    goto :goto_4e

    :cond_4d
    move-object p1, v1

    :goto_4e
    if-nez p1, :cond_52

    const/4 p1, 0x0

    return p1

    :cond_52
    invoke-virtual {p0, p1, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public final e(Lkg/e3;Ljava/lang/Integer;)Z
    .registers 35

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    sget-object v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    sget-object v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    iget-object v4, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v1, Lnh/l;->b:Lnh/u;

    sget-object v6, Lkg/e3;->h:Lkg/e3;

    const/4 v7, 0x0

    if-ne v0, v6, :cond_13

    goto/16 :goto_87e

    :cond_13
    iget-boolean v6, v0, Lkg/e3;->c:Z

    const v8, 0x7f1301de

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v6, :cond_41

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-nez v6, :cond_41

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lah/e2;->c:Z

    if-nez v0, :cond_40

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_40
    return v9

    :cond_41
    iget-boolean v6, v5, Lnh/u;->r:Z

    const v11, 0x7f13046e

    if-eqz v6, :cond_5e

    sget-object v6, Lkg/e3;->W:Lkg/e3;

    if-eq v0, v6, :cond_5e

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return v9

    :cond_5e
    sget-object v6, Lag/g0;->c:Lcc/n;

    iget-boolean v6, v0, Lkg/e3;->e:Z

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v15, 0x3

    const/4 v12, 0x4

    const/4 v8, -0x1

    const-wide/16 v22, 0x0

    const/4 v13, 0x2

    packed-switch v0, :pswitch_data_c72

    goto/16 :goto_87e

    :pswitch_71
    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lkg/n;

    invoke-direct {v3, v0, v7}, Lkg/n;-><init>(Landroid/app/Activity;I)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_81
    iget-object v0, v5, Lnh/u;->b:Lng/e;

    iget-boolean v0, v0, Lng/e;->k:Z

    if-eqz v0, :cond_8c

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v5, v4}, Lvh/h0;->n(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    :cond_8c
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_90
    iget-object v0, v5, Lnh/u;->b:Lng/e;

    iget-boolean v0, v0, Lng/e;->k:Z

    if-eqz v0, :cond_9b

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v5, v4}, Lvh/h0;->m(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    :cond_9b
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_9f
    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v7, v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v2, Lah/g0;

    invoke-direct {v2, v15}, Lah/g0;-><init>(I)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v3, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_c3
    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v7, v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v2, Lfh/a0;

    invoke-direct {v2, v13}, Lfh/a0;-><init>(I)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v3, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_e7
    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v7, v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v2, Lfh/z;

    invoke-direct {v2, v12}, Lfh/z;-><init>(I)V

    new-instance v3, Lcc/j;

    invoke-direct {v3, v0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v3, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_10b
    invoke-virtual {v5}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_127

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_116

    goto :goto_117

    :cond_116
    move-object v0, v10

    :goto_117
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, v0, Lrg/g;

    if-nez v0, :cond_127

    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0}, Lsh/q1;->x()V

    goto :goto_13b

    :cond_127
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130195

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_13b
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_13f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lnh/l$a;

    invoke-direct {v0, v1}, Lnh/l$a;-><init>(Lnh/l;)V

    cmp-long v5, v2, v22

    if-gtz v5, :cond_15e

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_169

    :cond_15e
    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/Handler;

    invoke-virtual {v5, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_169
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_16d
    new-instance v0, Lsh/i0;

    if-eqz p2, :cond_176

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_178

    :cond_176
    const/16 v14, 0x11

    :goto_178
    invoke-direct {v0, v14, v5}, Lsh/i0;-><init>(ILnh/u;)V

    new-instance v2, Landroid/app/Dialog;

    iget-object v3, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-direct {v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_18b

    invoke-virtual {v3, v13}, Landroid/view/Window;->clearFlags(I)V

    :cond_18b
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_199

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_199
    invoke-virtual {v2, v9}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v2, v9}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v3, 0x7f0d0177

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setContentView(I)V

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1ae

    invoke-virtual {v3, v8, v8}, Landroid/view/Window;->setLayout(II)V

    :cond_1ae
    const v3, 0x7f0a04ec

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1bf

    new-instance v5, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;

    invoke-direct {v5, v2, v15}, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1bf
    const v3, 0x7f0a0678

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1db

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    iput v14, v5, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lsh/f0;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1db
    const v3, 0x7f0a036b

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1ec

    new-instance v5, Loh/r2;

    invoke-direct {v5, v0, v13}, Loh/r2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1ec
    const v3, 0x7f0a0367

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1fd

    new-instance v5, Lsh/g0;

    invoke-direct {v5, v7, v2, v0}, Lsh/g0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1fd
    const v3, 0x7f0a0368

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_20e

    new-instance v5, Lcom/applovin/impl/ya;

    invoke-direct {v5, v0, v12}, Lcom/applovin/impl/ya;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20e
    const v3, 0x7f0a0374

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_21f

    new-instance v5, Lcom/applovin/impl/za;

    invoke-direct {v5, v0, v13}, Lcom/applovin/impl/za;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_21f
    const v3, 0x7f0a037a

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_230

    new-instance v5, Lsh/h0;

    invoke-direct {v5, v7, v2, v0}, Lsh/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_230
    const v3, 0x7f0a0375

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_241

    new-instance v5, Lsh/e;

    invoke-direct {v5, v0, v9}, Lsh/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_241
    :try_start_241
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    new-instance v0, Lgh/k;

    const/16 v3, 0xb

    invoke-direct {v0, v2, v3}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lvh/e;->b(Lpc/a;)V
    :try_end_24e
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_241 .. :try_end_24e} :catch_24f

    goto :goto_253

    :catch_24f
    move-exception v0

    invoke-static {v0, v10}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_253
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_257
    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/16 v2, 0xe

    invoke-static {v2, v0, v10}, Lsh/f2;->b(ILandroid/app/Activity;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_262
    new-instance v14, Lsh/h;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13012d

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v14, v0, v10, v13}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lkg/g3;->t:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_289
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lpc/a;

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Ljava/lang/CharSequence;

    new-instance v2, Ljg/q0;

    invoke-direct {v2, v13, v1, v3}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v31, 0xfffe

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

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

    move-object/from16 v30, v2

    invoke-static/range {v14 .. v31}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_289

    :cond_2d2
    invoke-virtual {v14, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_2d9
    new-instance v0, Lsh/w;

    new-instance v2, Lth/p;

    new-instance v3, Lag/e0;

    const/16 v5, 0x11

    invoke-direct {v3, v5}, Lag/e0;-><init>(I)V

    invoke-direct {v2, v4, v3}, Lth/p;-><init>(Landroid/app/Activity;Lpc/a;)V

    new-instance v3, Lcom/unity3d/services/core/configuration/a;

    invoke-direct {v3, v1, v13}, Lcom/unity3d/services/core/configuration/a;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v2, v3, v10, v12}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v4}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_2f6
    new-instance v0, Lsh/w;

    new-instance v2, Lth/h;

    invoke-direct {v2, v4}, Lth/h;-><init>(Landroid/app/Activity;)V

    new-instance v3, Lnh/k;

    invoke-direct {v3, v1, v7}, Lnh/k;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, v2, v10, v3, v13}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {v0, v4}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_30c
    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-static {v0, v2, v10, v10, v10}, Loh/c1;->d(Landroid/app/Activity;Lng/e;Lpc/a;Lpc/l;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_317
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_3ce

    invoke-static {v4}, Lnh/e;->b(Landroid/app/Activity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v2, v13, :cond_33d

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1303a7

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_3ce

    :cond_33d
    new-instance v13, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13050f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {v13, v2, v10, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    check-cast v0, Ljava/lang/Iterable;

    new-instance v2, Lnh/l$b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-static {v0, v2}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_367
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3cb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Landroidx/appcompat/view/menu/r;->e(Ljava/lang/Object;)Landroid/view/Display$Mode;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    invoke-virtual {v2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "\u00d7"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, " fps"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v3, Lah/m4;

    invoke-direct {v3, v12, v1, v2}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v30, 0xfffe

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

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

    move-object/from16 v29, v3

    invoke-static/range {v13 .. v30}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_367

    :cond_3cb
    invoke-virtual {v13, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    :cond_3ce
    :goto_3ce
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_3d2
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0}, Lsh/q1;->q()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_3de
    invoke-virtual {v5, v9}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v0

    if-eqz v0, :cond_c6d

    new-instance v2, Lsh/n;

    sget-boolean v3, Lkg/a;->k:Z

    invoke-direct {v2, v0, v0, v3}, Lsh/n;-><init>(Ljava/lang/Object;Lfg/c;Z)V

    invoke-virtual {v2, v4}, Lsh/n;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_3f2
    sget-object v0, Log/a0;->c:Ljava/util/List;

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/a0$a;

    if-eqz v0, :cond_c6d

    new-instance v2, Lsh/a;

    const/16 v3, 0xc

    invoke-direct {v2, v0, v10, v10, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v2, v4}, Lsh/a;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_40a
    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_413
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0, v5}, Lsh/q1;->B(Lnh/u;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_41f
    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->x:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_426

    goto :goto_427

    :cond_426
    move-object v2, v10

    :goto_427
    invoke-static {v0, v2, v10}, Llh/q;->d(Landroid/app/Activity;Landroid/widget/FrameLayout;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_42e
    sget-object v0, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v0, v9}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-ltz v0, :cond_4b4

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lah/v1;->h(Lng/e;)Z

    move-result v2

    const-string v3, ": "

    if-eqz v2, :cond_480

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v7}, Lah/v1;->i(Lng/e;Z)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130409

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_4b4

    :cond_480
    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v9}, Lah/v1;->i(Lng/e;Z)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f13040a

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_4b4
    :goto_4b4
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_4b8
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_533

    iget-object v0, v5, Lnh/u;->b:Lng/e;

    iget-object v0, v0, Lng/e;->f:Lng/c;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    sget-object v3, Lng/b;->a:Lcc/n;

    sget-object v3, Lng/b;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    const/16 v5, 0x3e

    invoke-static {v2, v3, v7, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4ea
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4fc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    iget-object v5, v5, Lng/e;->f:Lng/c;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4ea

    :cond_4fc
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_500
    if-ge v7, v2, :cond_512

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v7, v7, 0x1

    move-object v8, v5

    check-cast v8, Lng/c;

    invoke-static {v8, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_500

    move-object v10, v5

    :cond_512
    check-cast v10, Lng/c;

    new-instance v11, Lsh/o0;

    iget-object v12, v1, Lnh/l;->b:Lnh/u;

    if-nez v10, :cond_528

    if-nez v0, :cond_526

    sget-object v0, Lng/b;->a:Lcc/n;

    sget-object v0, Lng/b;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/c;

    :cond_526
    move-object v14, v0

    goto :goto_529

    :cond_528
    move-object v14, v10

    :goto_529
    const/4 v15, 0x0

    const/16 v16, 0x14

    const/4 v13, 0x1

    invoke-direct/range {v11 .. v16}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v11, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_533
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_537
    iget-boolean v0, v5, Lnh/u;->r:Z

    xor-int/lit8 v2, v0, 0x1

    iput-boolean v2, v5, Lnh/u;->r:Z

    if-nez v0, :cond_550

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_550
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v0, :cond_555

    move-object v10, v0

    :cond_555
    invoke-virtual {v10}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getMarkerLocked$tv_release()Landroid/view/View;

    move-result-object v0

    iget-boolean v2, v5, Lnh/u;->r:Z

    if-eqz v2, :cond_55e

    goto :goto_560

    :cond_55e
    const/16 v7, 0x8

    :goto_560
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_567
    new-instance v0, Lsh/g2;

    invoke-direct {v0, v4, v10}, Lsh/g2;-><init>(Landroid/app/Activity;Lpc/a;)V

    goto/16 :goto_c6d

    :pswitch_56e
    new-instance v11, Lsh/r2;

    iget-object v12, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v15, 0x0

    const/16 v16, 0x76

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto/16 :goto_c6d

    :pswitch_57c
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_brightness()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_brightness()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_brightness()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_c6d

    :pswitch_5a1
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_5a5
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->e()Z

    move-result v0

    if-eqz v0, :cond_5dc

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_5c6

    new-instance v10, Lsh/r2;

    iget-object v11, v1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v14, 0x0

    const/16 v15, 0x66

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lsh/r2;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lah/q;I)V

    goto :goto_5dc

    :cond_5c6
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f1301de

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lvh/m1;->D(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_5dc
    :goto_5dc
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_5e0
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    invoke-virtual {v0}, Log/i0;->q()Z

    move-result v0

    if-eqz v0, :cond_741

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    iget-object v2, v0, Log/i0;->a:Lnh/u;

    invoke-virtual {v2}, Lnh/u;->g()Z

    move-result v3

    iget-object v5, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v3, :cond_675

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    iget-boolean v3, v3, Lng/e;->k:Z

    if-eqz v3, :cond_675

    sget-object v3, Lkg/g3;->A:Lkg/g3;

    invoke-virtual {v3, v9}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_675

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v0, Log/i0;->q:Ljava/lang/Long;

    if-eqz v3, :cond_619

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    goto :goto_620

    :cond_619
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    :goto_620
    const v3, 0x1d4c0

    int-to-long v13, v3

    add-long/2addr v11, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v18, Lag/g0;->a:J

    add-long v13, v13, v18

    cmp-long v3, v11, v13

    if-gez v3, :cond_675

    invoke-virtual {v2, v7}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v3

    if-eqz v3, :cond_675

    iget-object v0, v0, Log/i0;->q:Ljava/lang/Long;

    if-eqz v0, :cond_640

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_647

    :cond_640
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v7, v10

    :goto_647
    iget-wide v10, v3, Lfg/c;->g:J

    sub-long v22, v7, v10

    iget-wide v7, v3, Lfg/c;->h:J

    sub-long/2addr v7, v10

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v7

    cmp-long v0, v22, v7

    if-gez v0, :cond_74c

    iget-object v0, v2, Lnh/u;->b:Lng/e;

    iget-object v0, v0, Lng/e;->c:Ljava/lang/String;

    invoke-static {v0}, Log/b0;->f(Ljava/lang/String;)V

    iget-object v0, v2, Lnh/u;->b:Lng/e;

    new-instance v7, Lng/h;

    invoke-direct {v7, v3}, Lng/h;-><init>(Lfg/c;)V

    iget-object v2, v2, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/16 v24, 0x1

    move-object/from16 v19, v0

    move-object/from16 v21, v2

    move-object/from16 v18, v5

    move-object/from16 v20, v7

    invoke-virtual/range {v18 .. v24}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V

    goto/16 :goto_74c

    :cond_675
    move-object/from16 v18, v5

    invoke-virtual {v2}, Lnh/u;->g()Z

    move-result v3

    if-eqz v3, :cond_680

    :cond_67d
    :goto_67d
    const/4 v3, 0x1

    goto/16 :goto_712

    :cond_680
    sget-object v3, Lkg/g3;->B:Lkg/g3;

    invoke-virtual {v3, v9}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v3, v11

    if-ne v3, v8, :cond_68a

    goto :goto_67d

    :cond_68a
    if-nez v3, :cond_6e5

    sget-object v3, Log/a0;->a:Log/a0;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    invoke-static {v3}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object v3

    if-eqz v3, :cond_67d

    iget-object v3, v3, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_69b

    goto :goto_69c

    :cond_69b
    move-object v3, v10

    :goto_69c
    if-eqz v3, :cond_67d

    iget-object v3, v3, Log/a0$a;->l:Log/v;

    if-eqz v3, :cond_6a3

    move-object v10, v3

    :cond_6a3
    if-eqz v10, :cond_67d

    iget-object v3, v10, Log/v;->o:[Ljava/lang/String;

    if-eqz v3, :cond_67d

    array-length v3, v3

    if-nez v3, :cond_6ae

    const/4 v3, 0x1

    goto :goto_6af

    :cond_6ae
    const/4 v3, 0x0

    :goto_6af
    xor-int/2addr v3, v9

    if-ne v3, v9, :cond_67d

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v0, Log/i0;->q:Ljava/lang/Long;

    if-eqz v3, :cond_6bd

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    goto :goto_6c4

    :cond_6bd
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    :goto_6c4
    const/16 v3, 0x14

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    const-wide/16 v14, 0x3e8

    long-to-double v14, v14

    mul-double v12, v12, v14

    double-to-long v12, v12

    add-long/2addr v10, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    cmp-long v3, v10, v12

    if-gez v3, :cond_6e2

    :goto_6e0
    const/4 v3, 0x1

    goto :goto_6e3

    :cond_6e2
    const/4 v3, 0x0

    :goto_6e3
    xor-int/2addr v3, v9

    goto :goto_712

    :cond_6e5
    sget-object v5, Lag/g0;->c:Lcc/n;

    iget-object v5, v0, Log/i0;->q:Ljava/lang/Long;

    if-eqz v5, :cond_6f0

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    goto :goto_6f7

    :cond_6f0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    :goto_6f7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    const-wide/16 v14, 0x3e8

    long-to-double v14, v14

    mul-double v12, v12, v14

    double-to-long v12, v12

    add-long/2addr v10, v12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    cmp-long v3, v10, v12

    if-gez v3, :cond_6e2

    goto :goto_6e0

    :goto_712
    if-eqz v3, :cond_71a

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0, v7}, Log/i0;->z(Z)V

    goto :goto_74c

    :cond_71a
    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v3, v2, Lnh/u;->b:Lng/e;

    iget-object v5, v2, Lnh/u;->d:Lng/h;

    if-nez v5, :cond_72b

    new-instance v5, Lng/h;

    invoke-virtual {v2, v7}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v7

    invoke-direct {v5, v7}, Lng/h;-><init>(Lfg/c;)V

    :cond_72b
    move-object/from16 v20, v5

    iget-object v5, v2, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget-wide v7, v2, Lnh/u;->f:J

    invoke-virtual {v0}, Log/i0;->f()J

    move-result-wide v10

    add-long v22, v10, v7

    const/16 v24, 0x10

    move-object/from16 v19, v3

    move-object/from16 v21, v5

    invoke-static/range {v18 .. v24}, Lstudio/scillarium/ottnavigator/PlayerActivity;->D(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JI)V

    goto :goto_74c

    :cond_741
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    invoke-virtual {v0, v9}, Log/i0;->z(Z)V

    :cond_74c
    :goto_74c
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_750
    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v5}, Lvh/h0;->l(Lnh/u;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_759
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_762

    invoke-virtual {v4, v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->E(Z)V

    :cond_762
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_766
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_76f

    invoke-virtual {v4, v7}, Lstudio/scillarium/ottnavigator/PlayerActivity;->E(Z)V

    :cond_76f
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_773
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0, v4}, Lsh/q1;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_77f
    invoke-virtual {v5}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_796

    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v0

    invoke-virtual {v0}, Lng/e;->k()Z

    move-result v0

    if-eqz v0, :cond_796

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    invoke-static {v0, v7}, Lvh/h0;->c(Lnh/u;Z)V

    :cond_796
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_79a
    invoke-virtual {v5}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_7b1

    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v0

    invoke-virtual {v0}, Lng/e;->k()Z

    move-result v0

    if-eqz v0, :cond_7b1

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    invoke-static {v0, v9}, Lvh/h0;->c(Lnh/u;Z)V

    :cond_7b1
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_7b5
    invoke-virtual {v5}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_7d1

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v10

    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v13

    const/16 v18, 0x0

    const/16 v19, 0x70

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    invoke-static/range {v10 .. v19}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_7e6

    :cond_7d1
    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v0

    invoke-virtual {v0}, Lng/e;->k()Z

    move-result v0

    if-eqz v0, :cond_7e6

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/d0;

    const/4 v3, 0x6

    invoke-direct {v2, v1, v3}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :cond_7e6
    :goto_7e6
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_7ea
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_813

    sget-object v0, Lkg/g3;->h4:Lkg/g3;

    invoke-static {v0}, Lkg/g3;->m(Lkg/g3;)Z

    move-result v0

    if-eqz v0, :cond_801

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    const/4 v3, 0x6

    invoke-static {v0, v10, v3}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    goto :goto_813

    :cond_801
    new-instance v11, Lsh/o0;

    iget-object v12, v1, Lnh/l;->b:Lnh/u;

    invoke-virtual {v12}, Lnh/u;->b()Lng/e;

    move-result-object v15

    const/16 v16, 0xc

    const/4 v13, 0x5

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v11, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_813
    :goto_813
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_817
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    invoke-static {v0}, Lvh/k;->e(Log/i0;)Z

    move-result v0

    if-nez v0, :cond_826

    goto :goto_87e

    :cond_826
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_831
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_volume()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_volume()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getSeek_bar_volume()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_c6d

    :pswitch_856
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    invoke-static {v9, v0}, Lvh/k;->a(ILog/i0;)Z

    move-result v0

    if-nez v0, :cond_865

    goto :goto_87e

    :cond_865
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_870
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    invoke-static {v8, v0}, Lvh/k;->a(ILog/i0;)Z

    move-result v0

    if-nez v0, :cond_87f

    :goto_87e
    return v7

    :cond_87f
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0, v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_88a
    invoke-virtual {v5}, Lnh/u;->e()Z

    move-result v0

    if-nez v0, :cond_896

    invoke-virtual {v5}, Lnh/u;->h()Z

    move-result v0

    if-eqz v0, :cond_8db

    :cond_896
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v13, v11

    if-eqz v0, :cond_8a6

    iget v0, v0, Lng/f;->a:I

    goto :goto_8a7

    :cond_8a6
    const/4 v0, 0x0

    :goto_8a7
    add-int/2addr v0, v9

    if-nez v0, :cond_8ac

    move-object v3, v10

    goto :goto_8b1

    :cond_8ac
    new-instance v3, Lng/f;

    invoke-direct {v3, v0, v13, v14}, Lng/f;-><init>(IJ)V

    :goto_8b1
    invoke-virtual {v4, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v0

    if-eqz v0, :cond_8db

    move-wide/from16 v2, v22

    iput-wide v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v0, :cond_8d5

    move-object v10, v0

    :cond_8d5
    const/16 v0, 0x8

    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_8dc

    :cond_8db
    move v7, v6

    :goto_8dc
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_8de
    move v6, v7

    goto/16 :goto_c6d

    :pswitch_8e1
    invoke-virtual {v5}, Lnh/u;->e()Z

    move-result v0

    if-nez v0, :cond_913

    invoke-virtual {v5}, Lnh/u;->h()Z

    move-result v0

    if-eqz v0, :cond_8ee

    goto :goto_913

    :cond_8ee
    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v0

    invoke-virtual {v0}, Lng/e;->k()Z

    move-result v0

    if-eqz v0, :cond_958

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    sget-object v0, Lkg/g3;->o3:Lkg/g3;

    invoke-virtual {v0, v9}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v14, 0x3e8

    long-to-double v10, v14

    mul-double v2, v2, v10

    double-to-long v2, v2

    invoke-static {v5, v7, v2, v3}, Lvh/h0;->b(Lnh/u;ZJ)V

    goto :goto_958

    :cond_913
    :goto_913
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v13, v11

    if-eqz v0, :cond_923

    iget v0, v0, Lng/f;->a:I

    goto :goto_924

    :cond_923
    const/4 v0, 0x0

    :goto_924
    add-int/2addr v8, v0

    if-nez v8, :cond_929

    move-object v0, v10

    goto :goto_92e

    :cond_929
    new-instance v0, Lng/f;

    invoke-direct {v0, v8, v13, v14}, Lng/f;-><init>(IJ)V

    :goto_92e
    invoke-virtual {v4, v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v0

    if-eqz v0, :cond_958

    const-wide/16 v2, 0x0

    iput-wide v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v0, :cond_952

    move-object v10, v0

    :cond_952
    const/16 v0, 0x8

    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_959

    :cond_958
    :goto_958
    move v7, v6

    :goto_959
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_8de

    :pswitch_95c
    new-instance v0, Lsh/b0;

    invoke-direct {v0}, Lsh/b0;-><init>()V

    new-instance v2, Ljh/e;

    invoke-direct {v2, v1, v13}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4, v2}, Lsh/b0;->b(Landroid/app/Activity;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_96d
    sget-object v0, Lsh/q1;->j:Lsh/q1$c;

    invoke-virtual {v5, v7}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v0

    invoke-static {v4, v0}, Lsh/q1$a;->b(Landroid/app/Activity;Lfg/c;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_97a
    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v10

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v11

    const/4 v14, 0x0

    const/16 v15, 0x1c

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_98e
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0, v10}, Lsh/q1;->u(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_99a
    const/16 v0, 0x8

    iget-boolean v2, v5, Lnh/u;->s:Z

    xor-int/lit8 v3, v2, 0x1

    iput-boolean v3, v5, Lnh/u;->s:Z

    if-nez v2, :cond_9a6

    const/16 v7, 0x8

    :cond_9a6
    iget-object v0, v5, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v5, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz v0, :cond_9c4

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_9c4
    iget-object v0, v5, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    invoke-virtual {v0}, Lnh/u$b;->a()Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_9d7
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130327

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v15, v2, v7}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_9f0
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130326

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v9, v2, v7}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_a09
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130328

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v13, v2, v7}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_a22
    new-instance v0, Lsh/q1;

    invoke-direct {v0, v5}, Lsh/q1;-><init>(Lnh/u;)V

    invoke-virtual {v0}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_a2e
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->c()Z

    move-result v0

    if-eqz v0, :cond_a47

    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->i()V

    :cond_a47
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_a4b
    iget-object v0, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    iget-boolean v2, v0, Llh/v;->i:Z

    if-eqz v2, :cond_a5a

    invoke-virtual {v0}, Llh/v;->j()V

    :cond_a5a
    invoke-virtual {v0}, Llh/v;->h()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_a61
    iget-object v0, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    new-instance v0, Landroid/content/Intent;

    iget-object v2, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-class v3, Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    iget-object v2, v2, Lng/e;->a:Ljava/lang/String;

    const-string v3, "channel"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/v;

    invoke-virtual {v2}, Llh/v;->b()Lng/e;

    move-result-object v2

    if-eqz v2, :cond_a95

    iget-object v3, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v2, v3}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a95

    const-string v3, "channel2"

    iget-object v2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_a95
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_aa0
    sget-object v0, Lstudio/scillarium/ottnavigator/a;->h:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_aac

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    if-nez v0, :cond_ab6

    :cond_aac
    iget-object v0, v5, Lnh/u;->i:Lcc/j;

    if-eqz v0, :cond_ab5

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Lng/e;

    goto :goto_ab6

    :cond_ab5
    move-object v0, v10

    :cond_ab6
    :goto_ab6
    if-eqz v0, :cond_ac1

    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v0, v2}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ac1

    goto :goto_ac2

    :cond_ac1
    move-object v0, v10

    :goto_ac2
    iget-object v2, v5, Lnh/u;->b:Lng/e;

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-static {v4, v0, v2}, Lfh/i;->a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;

    move-result-object v0

    if-eqz v0, :cond_ada

    iget-object v2, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/v;

    invoke-virtual {v2, v0}, Llh/v;->g(Lng/e;)V

    goto :goto_afb

    :cond_ada
    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->g()Z

    move-result v0

    if-eqz v0, :cond_afb

    new-instance v0, Lkotlin/jvm/internal/a0;

    invoke-direct {v0}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v2, Lnh/j;

    invoke-direct {v2, v1, v0}, Lnh/j;-><init>(Lnh/l;Lkotlin/jvm/internal/a0;)V

    iput-object v2, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iget-object v0, v5, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_af6

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v10

    :cond_af6
    iget-object v0, v5, Lnh/u;->b:Lng/e;

    invoke-virtual {v2, v10, v0}, Lnh/j;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_afb
    :goto_afb
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_aff
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_b0e

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->I()V

    goto/16 :goto_c6d

    :cond_b0e
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13018d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lvh/m1;->D(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_b28
    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v0

    iget v0, v0, Log/i0;->n:I

    new-instance v2, Luc/f;

    invoke-direct {v2}, Luc/f;-><init>()V

    iget v3, v2, Luc/d;->a:I

    iget v2, v2, Luc/d;->b:I

    add-int/2addr v0, v9

    if-gt v3, v0, :cond_b41

    if-gt v0, v2, :cond_b41

    goto :goto_b42

    :cond_b41
    const/4 v0, 0x1

    :goto_b42
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    invoke-virtual {v5}, Lnh/u;->b()Lng/e;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v7}, Lng/e;->q()Lah/m1;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->h()Ljava/util/Map;

    move-result-object v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_b84

    invoke-static {}, Lkg/g3$a;->h()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    :cond_b84
    iput-object v7, v3, Lah/m1;->n:Ljava/lang/String;

    sget-object v3, Lcc/r;->a:Lcc/r;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v2}, Lah/v1$a;->a()V

    invoke-virtual {v5}, Lnh/u;->a()Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->u()Log/i0;

    move-result-object v2

    iput v0, v2, Log/i0;->n:I

    invoke-virtual {v2}, Log/i0;->a()V

    goto/16 :goto_c6d

    :pswitch_ba4
    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    const/4 v3, 0x6

    invoke-static {v0, v10, v3}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_bb0
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_bc5

    new-instance v10, Lsh/o0;

    iget-object v11, v1, Lnh/l;->b:Lnh/u;

    const/4 v14, 0x0

    const/16 v15, 0x18

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v10, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_bc5
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto/16 :goto_c6d

    :pswitch_bc9
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_c04

    sget-object v0, Lkg/g3;->h4:Lkg/g3;

    invoke-static {v0}, Lkg/g3;->m(Lkg/g3;)Z

    move-result v0

    if-eqz v0, :cond_be9

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    sget-object v2, Lng/b;->a:Lcc/n;

    sget-object v2, Lng/b;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    invoke-static {v0, v2, v12}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    goto :goto_c04

    :cond_be9
    new-instance v13, Lsh/o0;

    iget-object v14, v1, Lnh/l;->b:Lnh/u;

    sget-object v0, Lng/b;->a:Lcc/n;

    sget-object v0, Lng/b;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lng/c;

    const/16 v17, 0x0

    const/16 v18, 0x14

    const/4 v15, 0x1

    invoke-direct/range {v13 .. v18}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v13, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_c04
    :goto_c04
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_c6d

    :pswitch_c07
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_c42

    sget-object v0, Lkg/g3;->h4:Lkg/g3;

    invoke-static {v0}, Lkg/g3;->m(Lkg/g3;)Z

    move-result v0

    if-eqz v0, :cond_c27

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    sget-object v2, Lng/b;->a:Lcc/n;

    sget-object v2, Lng/b;->a:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lng/c;

    invoke-static {v0, v2, v12}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    goto :goto_c42

    :cond_c27
    new-instance v13, Lsh/o0;

    iget-object v14, v1, Lnh/l;->b:Lnh/u;

    sget-object v0, Lng/b;->a:Lcc/n;

    sget-object v0, Lng/b;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Lng/c;

    const/16 v17, 0x0

    const/16 v18, 0x14

    const/4 v15, 0x1

    invoke-direct/range {v13 .. v18}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v13, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_c42
    :goto_c42
    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_c6d

    :pswitch_c45
    invoke-virtual {v4}, Lstudio/scillarium/ottnavigator/PlayerActivity;->x()Z

    move-result v0

    if-eqz v0, :cond_c6b

    sget-object v0, Lkg/g3;->h4:Lkg/g3;

    invoke-static {v0}, Lkg/g3;->m(Lkg/g3;)Z

    move-result v0

    if-eqz v0, :cond_c5c

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lnh/l;->b:Lnh/u;

    const/4 v3, 0x6

    invoke-static {v0, v10, v3}, Lvh/h0;->j(Lnh/u;Lng/c;I)V

    goto :goto_c6b

    :cond_c5c
    new-instance v11, Lsh/o0;

    iget-object v12, v1, Lnh/l;->b:Lnh/u;

    const/4 v15, 0x0

    const/16 v16, 0x1e

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    invoke-virtual {v11, v4}, Lsh/o0;->a(Landroid/app/Activity;)V

    :cond_c6b
    :goto_c6b
    sget-object v0, Lcc/r;->a:Lcc/r;

    :cond_c6d
    :goto_c6d
    invoke-virtual {v4, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    return v9

    nop

    :pswitch_data_c72
    .packed-switch 0x1
        :pswitch_c45
        :pswitch_c07
        :pswitch_bc9
        :pswitch_bb0
        :pswitch_ba4
        :pswitch_b28
        :pswitch_aff
        :pswitch_aa0
        :pswitch_a61
        :pswitch_a4b
        :pswitch_a2e
        :pswitch_a22
        :pswitch_a09
        :pswitch_9f0
        :pswitch_9d7
        :pswitch_99a
        :pswitch_98e
        :pswitch_97a
        :pswitch_96d
        :pswitch_95c
        :pswitch_8e1
        :pswitch_88a
        :pswitch_870
        :pswitch_856
        :pswitch_831
        :pswitch_817
        :pswitch_7ea
        :pswitch_7b5
        :pswitch_79a
        :pswitch_77f
        :pswitch_773
        :pswitch_766
        :pswitch_759
        :pswitch_750
        :pswitch_5e0
        :pswitch_5a5
        :pswitch_5a1
        :pswitch_57c
        :pswitch_56e
        :pswitch_567
        :pswitch_537
        :pswitch_4b8
        :pswitch_42e
        :pswitch_41f
        :pswitch_413
        :pswitch_40a
        :pswitch_3f2
        :pswitch_3de
        :pswitch_3d2
        :pswitch_317
        :pswitch_30c
        :pswitch_2f6
        :pswitch_2d9
        :pswitch_262
        :pswitch_257
        :pswitch_16d
        :pswitch_13f
        :pswitch_10b
        :pswitch_e7
        :pswitch_c3
        :pswitch_9f
        :pswitch_90
        :pswitch_81
        :pswitch_71
    .end packed-switch
.end method

###### Class nh.l.a (nh.l$a)
.class public final Lnh/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lnh/l;


# direct methods
.method public constructor <init>(Lnh/l;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/l$a;->a:Lnh/l;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    :try_start_0
    iget-object v0, p0, Lnh/l$a;->a:Lnh/l;

    iget-object v1, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lnh/l;->b:Lnh/u;

    iget-object v4, v0, Lnh/u;->b:Lng/e;

    iget-object v5, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v9, 0x0

    const/16 v10, 0x60

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x7

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class nh.l.b (nh.l$b)
.class public final Lnh/l$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    invoke-static {p1}, Landroidx/appcompat/view/menu/r;->e(Ljava/lang/Object;)Landroid/view/Display$Mode;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    mul-int v1, v1, v0

    int-to-float v0, v1

    invoke-virtual {p1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p1

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Landroidx/appcompat/view/menu/r;->e(Ljava/lang/Object;)Landroid/view/Display$Mode;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v1

    mul-int v1, v1, v0

    int-to-float v0, v1

    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result p2

    mul-float p2, p2, v0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class nh.j (nh.j)
.class public final synthetic Lnh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lnh/l;

.field public final synthetic b:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lnh/l;Lkotlin/jvm/internal/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/j;->a:Lnh/l;

    iput-object p2, p0, Lnh/j;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    move-object v1, p1

    check-cast v1, Lng/c;

    move-object v3, p2

    check-cast v3, Lng/e;

    new-instance v0, Lsh/c4;

    new-instance v4, Lnh/i;

    iget-object p1, p0, Lnh/j;->a:Lnh/l;

    iget-object p2, p0, Lnh/j;->b:Lkotlin/jvm/internal/a0;

    invoke-direct {v4, p1, p2}, Lnh/i;-><init>(Lnh/l;Lkotlin/jvm/internal/a0;)V

    const/4 v7, 0x0

    const/16 v8, 0xe6

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v0 .. v8}, Lsh/c4;-><init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V

    iget-object p1, p1, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0, p1}, Lsh/c4;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class nh.i (nh.i)
.class public final synthetic Lnh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lnh/l;

.field public final synthetic b:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lnh/l;Lkotlin/jvm/internal/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnh/i;->a:Lnh/l;

    iput-object p2, p0, Lnh/i;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    iget-object v0, p0, Lnh/i;->a:Lnh/l;

    iget-object v1, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lnh/l;->b:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v1, p2, v0}, Lfh/i;->a(Landroid/app/Activity;Lng/e;Ljava/util/List;)Lng/e;

    move-result-object v0

    if-eqz v0, :cond_22

    iget-object p1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llh/v;

    invoke-virtual {p1, v0}, Llh/v;->g(Lng/e;)V

    goto :goto_2b

    :cond_22
    iget-object v0, p0, Lnh/i;->b:Lkotlin/jvm/internal/a0;

    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Lpc/p;

    invoke-interface {v0, p1, p2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

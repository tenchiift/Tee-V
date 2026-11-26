###### Class studio.scillarium.ottnavigator.PlayerActivity (studio.scillarium.ottnavigator.PlayerActivity)
.class public final Lstudio/scillarium/ottnavigator/PlayerActivity;
.super Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# static fields
.field public static final synthetic O:I


# instance fields
.field public final A:Lcc/n;

.field public final B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

.field public volatile C:Z

.field public D:Z

.field public E:Z

.field public F:Z

.field public volatile G:Lng/f;

.field public H:Lnh/l;

.field public I:Lnh/f0;

.field public J:I

.field public K:J

.field public L:Lnh/m;

.field public M:J

.field public N:J

.field public m:J

.field public n:J

.field public o:Lnh/u;

.field public p:Z

.field public final q:Lcc/n;

.field public r:Lnh/e0;

.field public volatile s:Log/i0;

.field public t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

.field public u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

.field public v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

.field public w:Landroid/view/View;

.field public x:Landroid/widget/FrameLayout;

.field public y:J

.field public final z:Lcc/n;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->p:Z

    new-instance v0, Lah/l5;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    new-instance v0, Lah/a1;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->z:Lcc/n;

    new-instance v0, Lah/r2;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    new-instance v0, Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    invoke-direct {v0, p0}, Lstudio/scillarium/ottnavigator/PlayerActivity$a;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    return-void
.end method

.method public static synthetic B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V
    .registers 12

    and-int/lit8 v0, p9, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p5, 0x0

    :cond_6
    and-int/lit8 v0, p9, 0x20

    if-eqz v0, :cond_c

    const-wide/16 p6, 0x0

    :cond_c
    and-int/lit8 p9, p9, 0x40

    if-eqz p9, :cond_11

    const/4 p8, 0x0

    :cond_11
    invoke-virtual/range {p0 .. p8}, Lstudio/scillarium/ottnavigator/PlayerActivity;->A(ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZ)V

    return-void
.end method

.method public static synthetic D(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JI)V
    .registers 14

    and-int/lit8 v0, p6, 0x4

    if-eqz v0, :cond_5

    const/4 p3, 0x0

    :cond_5
    move-object v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_c

    const-wide/16 p4, 0x0

    :cond_c
    move-wide v4, p4

    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_17

    const/4 p3, 0x0

    const/4 v6, 0x0

    :goto_13
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    goto :goto_1a

    :cond_17
    const/4 p3, 0x1

    const/4 v6, 0x1

    goto :goto_13

    :goto_1a
    invoke-virtual/range {v0 .. v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V

    return-void
.end method

.method public static final p(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/e;Lng/h;)V
    .registers 14

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    sget-object v0, Lkg/g3;->O:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    const-wide/16 v3, 0x0

    const/4 v5, -0x1

    if-eqz v0, :cond_52

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v0, Ljg/i0;

    invoke-direct {v0, p0}, Ljg/i0;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v8

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_37

    invoke-virtual {v0}, Ljg/i0;->run()V

    goto :goto_52

    :cond_37
    cmp-long v8, v6, v3

    if-gtz v8, :cond_47

    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Handler;

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_52

    :cond_47
    sget-object v8, Lag/g0;->c:Lcc/n;

    invoke-virtual {v8}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/os/Handler;

    invoke-virtual {v8, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_52
    :goto_52
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_58

    move-object v6, v0

    goto :goto_59

    :cond_58
    move-object v6, v1

    :goto_59
    iget-wide v6, v6, Lnh/u;->h:J

    cmp-long v8, v6, v3

    if-eqz v8, :cond_c5

    sget-object v3, Lag/g0;->c:Lcc/n;

    if-eqz v0, :cond_64

    goto :goto_65

    :cond_64
    move-object v0, v1

    :goto_65
    iget-wide v3, v0, Lnh/u;->h:J

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    long-to-double v8, v8

    mul-double v6, v6, v8

    double-to-long v6, v6

    add-long/2addr v3, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v0, v3, v6

    if-gez v0, :cond_c5

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_86

    goto :goto_87

    :cond_86
    move-object v0, v1

    :goto_87
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_b8

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_95

    move-object v3, v0

    goto :goto_96

    :cond_95
    move-object v3, v1

    :goto_96
    iget-object v3, v3, Lnh/u;->b:Lng/e;

    if-eqz v0, :cond_9c

    move-object v4, v0

    goto :goto_9d

    :cond_9c
    move-object v4, v1

    :goto_9d
    iget-object v4, v4, Lnh/u;->d:Lng/h;

    if-eqz v0, :cond_a2

    goto :goto_a3

    :cond_a2
    move-object v0, v1

    :goto_a3
    iget-wide v6, v0, Lnh/u;->f:J

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_aa

    goto :goto_ab

    :cond_aa
    move-object v0, v1

    :goto_ab
    invoke-virtual {v0}, Log/i0;->f()J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v3, v4, v0}, Lah/d1;->c(Lng/e;Lng/h;Ljava/lang/Long;)V

    goto :goto_c5

    :cond_b8
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_bf

    goto :goto_c0

    :cond_bf
    move-object v0, v1

    :goto_c0
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Lah/d1;->f(Lng/e;)V

    :cond_c5
    :goto_c5
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_ca

    goto :goto_cb

    :cond_ca
    move-object v0, v1

    :goto_cb
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v0

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_d6

    goto :goto_d7

    :cond_d6
    move-object v0, v1

    :goto_d7
    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a(Z)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_df

    goto :goto_e0

    :cond_df
    move-object v0, v1

    :goto_e0
    iput v5, v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    :cond_e2
    invoke-virtual {p0, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->H(Lng/f;)V

    iget-object p0, p2, Lng/e;->a:Ljava/lang/String;

    if-eqz p3, :cond_f1

    iget p3, p3, Lng/h;->c:I

    int-to-long v2, p3

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    goto :goto_f3

    :cond_f1
    const-string p3, ""

    :goto_f3
    invoke-static {p2}, Log/a0;->a(Lng/e;)Log/m;

    move-result-object p2

    if-eqz p2, :cond_104

    iget-object p2, p2, Log/m;->a:Log/a0$a;

    if-eqz p2, :cond_fe

    move-object v1, p2

    :cond_fe
    if-eqz v1, :cond_104

    iget-object p2, v1, Log/a0$a;->c:Ljava/lang/String;

    if-nez p2, :cond_106

    :cond_104
    const-string p2, "?"

    :cond_106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "stream"

    invoke-static {p1, p0}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final q(Lstudio/scillarium/ottnavigator/PlayerActivity;Z)V
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->I:Lnh/f0;

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    goto :goto_9

    :cond_8
    move-object v1, v2

    :goto_9
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lnh/f0;->a(Z)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_12

    goto :goto_13

    :cond_12
    move-object v1, v2

    :goto_13
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->e()V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v1, v2

    :goto_1c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v4, 0x3e8

    if-eqz p1, :cond_10a

    sget-object v6, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v6, :cond_2c

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    goto :goto_39

    :cond_2c
    sget-object v6, Lkg/g3;->e0:Lkg/g3;

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Lkg/g3;->l(Z)Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    sput-object v7, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_39
    if-nez v6, :cond_10a

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v6

    iget-boolean v6, v6, Ldh/j;->a:Z

    if-eqz v6, :cond_10a

    sget-object v6, Lag/g0;->c:Lcc/n;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->i:Lah/v1;

    iget-wide v6, v6, Lah/v1;->d:J

    const/16 v8, 0x2d

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v6, v10

    cmp-long v10, v8, v6

    if-gez v10, :cond_10a

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v6, :cond_6b

    move-object v6, v2

    :cond_6b
    iget-object v6, v6, Lnh/u;->i:Lcc/j;

    if-eqz v6, :cond_10a

    sget-object v6, Lkg/f3;->c:Lcg/z;

    invoke-virtual {v6}, Lcg/z;->d()I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v4

    const/16 v8, 0xa

    invoke-static {v8, v6, v7}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    cmp-long v10, v6, v8

    if-gez v10, :cond_10a

    invoke-static {v2}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v6

    if-eqz v6, :cond_10a

    sget-object v6, Lvf/a;->a:Lag/w;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_96

    move-object v1, v2

    :cond_96
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v6, Lvf/a;->c:Lvf/b;

    if-nez v6, :cond_9d

    goto :goto_10a

    :cond_9d
    iget-object v7, v6, Lvf/b;->b:Lcc/n;

    iget-object v6, v6, Lvf/b;->a:Ljava/lang/String;

    const-wide v8, 0xa00000000L

    sget-object v10, Lxa/b;->a:[Ljava/lang/String;

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/SharedPreferences;

    invoke-interface {v8, v6, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8

    int-to-long v8, v8

    const-wide/32 v11, 0xea60

    mul-long v8, v8, v11

    invoke-static {v6, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_cb

    const-wide v13, 0x417650e400000000L    # 2.34E7

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    goto :goto_d2

    :cond_cb
    const-wide/32 v13, 0x124f80

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    :goto_d2
    invoke-virtual {v13}, Ljava/lang/Number;->longValue()J

    move-result-wide v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    add-long/2addr v8, v13

    cmp-long v13, v15, v8

    if-lez v13, :cond_10a

    sget-object v8, Lvf/a;->d:Lvf/a$a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v8, 0xe00000000L

    invoke-static {v8, v9, v10}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    div-long/2addr v8, v11

    long-to-int v9, v8

    invoke-interface {v7, v6, v9}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v6, Lvf/a;->a:Lag/w;

    invoke-virtual {v6, v1}, Lag/w;->r(Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :cond_10a
    :goto_10a
    if-eqz p1, :cond_14b

    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_113

    move-object v2, v0

    :cond_113
    const-wide v0, 0xc8b00000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v0

    if-nez v0, :cond_126

    goto :goto_14b

    :cond_126
    sget-object v0, Ldc/u;->a:Ldc/u;

    iput-object v0, v2, Lnh/u;->t:Ljava/util/List;

    invoke-virtual {v2, v3}, Lnh/u;->m(Z)Lfg/c;

    move-result-object v0

    if-nez v0, :cond_131

    goto :goto_14b

    :cond_131
    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    long-to-double v3, v4

    mul-double v6, v6, v3

    double-to-long v3, v6

    new-instance v1, Lah/z0;

    const/16 v5, 0xd

    invoke-direct {v1, v5, v2, v0}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4, v1}, Lag/g0;->c(JLpc/a;)V

    :cond_14b
    :goto_14b
    return-void
.end method

.method public static t(Ljava/lang/String;)I
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "RtlHardcoded"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x62

    if-eq v0, v1, :cond_79

    const/16 v1, 0x6c

    if-eq v0, v1, :cond_6d

    const/16 v1, 0x72

    if-eq v0, v1, :cond_61

    const/16 v1, 0x74

    if-eq v0, v1, :cond_55

    const/16 v1, 0xc4a

    if-eq v0, v1, :cond_49

    const/16 v1, 0xc50

    if-eq v0, v1, :cond_3d

    const/16 v1, 0xe78

    if-eq v0, v1, :cond_31

    const/16 v1, 0xe7e

    if-eq v0, v1, :cond_25

    goto :goto_81

    :cond_25
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2e

    goto :goto_81

    :cond_2e
    const/16 p0, 0x35

    return p0

    :cond_31
    const-string v0, "tl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    goto :goto_81

    :cond_3a
    const/16 p0, 0x33

    return p0

    :cond_3d
    const-string v0, "br"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_46

    goto :goto_81

    :cond_46
    const/16 p0, 0x55

    return p0

    :cond_49
    const-string v0, "bl"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_52

    goto :goto_81

    :cond_52
    const/16 p0, 0x53

    return p0

    :cond_55
    const-string v0, "t"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5e

    goto :goto_81

    :cond_5e
    const/16 p0, 0x31

    return p0

    :cond_61
    const-string v0, "r"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6a

    goto :goto_81

    :cond_6a
    const/16 p0, 0x15

    return p0

    :cond_6d
    const-string v0, "l"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_76

    goto :goto_81

    :cond_76
    const/16 p0, 0x13

    return p0

    :cond_79
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_84

    :goto_81
    const/16 p0, 0x11

    return p0

    :cond_84
    const/16 p0, 0x51

    return p0
.end method


# virtual methods
.method public final A(ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZ)V
    .registers 21

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/PlayerActivity$b;

    move-object v4, p0

    move v5, p1

    move-object v6, p2

    move-object v3, p3

    move-object/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v10, p6

    move/from16 v9, p8

    invoke-direct/range {v2 .. v11}, Lstudio/scillarium/ottnavigator/PlayerActivity$b;-><init>(Lng/e;Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IZJ)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->run()V

    return-void

    :cond_2e
    const-wide/16 p1, 0x0

    cmp-long p3, v0, p1

    if-gtz p3, :cond_40

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_40
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final C(Lng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JZ)V
    .registers 17

    if-nez p2, :cond_3

    return-void

    :cond_3
    if-eqz p6, :cond_8

    const/4 v0, 0x3

    const/4 v5, 0x3

    goto :goto_a

    :cond_8
    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_a
    if-nez p3, :cond_22

    iget-object v0, p1, Lng/e;->f:Lng/c;

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_15

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_1b

    :cond_15
    if-eqz v0, :cond_1a

    iget-object v0, v0, Lng/c;->c:Ljava/lang/String;

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    iget-object v2, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v4, v1

    goto :goto_23

    :cond_22
    move-object v4, p3

    :goto_23
    const/4 v8, 0x0

    const/16 v9, 0x40

    const/4 v1, 0x1

    move-object v0, p0

    move-object v3, p1

    move-object v2, p2

    move-wide v6, p4

    invoke-static/range {v0 .. v9}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    return-void
.end method

.method public final E(Z)V
    .registers 24

    move-object/from16 v0, p0

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    goto :goto_9

    :cond_8
    move-object v1, v2

    :goto_9
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a(Z)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v1, :cond_12

    goto :goto_13

    :cond_12
    move-object v1, v2

    :goto_13
    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d:Lcc/n;

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    iput-wide v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->e:J

    move/from16 v5, p1

    invoke-virtual {v1, v5}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c(Z)Lcc/o;

    move-result-object v5

    if-nez v5, :cond_29

    return-void

    :cond_29
    iget-object v6, v5, Lcc/o;->a:Ljava/lang/Object;

    move-object v8, v6

    check-cast v8, Lng/e;

    iget-object v6, v5, Lcc/o;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v5, v5, Lcc/o;->c:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iput v6, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->b:I

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    const/4 v13, 0x1

    const/4 v9, 0x3

    if-gt v7, v9, :cond_46

    move-object v15, v2

    goto :goto_6d

    :cond_46
    if-le v6, v13, :cond_52

    add-int/lit8 v7, v6, -0x2

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    :goto_50
    move-object v15, v7

    goto :goto_6d

    :cond_52
    if-ne v6, v13, :cond_60

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v13

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    goto :goto_50

    :cond_60
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x2

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    goto :goto_50

    :goto_6d
    if-lez v6, :cond_72

    add-int/lit8 v7, v6, -0x1

    goto :goto_77

    :cond_72
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v13

    :goto_77
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lng/e;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v13

    if-lt v6, v10, :cond_86

    const/4 v10, 0x0

    goto :goto_88

    :cond_86
    add-int/lit8 v10, v6, 0x1

    :goto_88
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/e;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v11

    if-gt v11, v9, :cond_96

    move-object v5, v2

    goto :goto_be

    :cond_96
    move-object v9, v5

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v9

    add-int/lit8 v11, v6, 0x2

    if-ltz v11, :cond_aa

    if-ge v11, v9, :cond_aa

    invoke-interface {v5, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    goto :goto_be

    :cond_aa
    add-int/2addr v6, v13

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-ne v6, v9, :cond_b8

    invoke-interface {v5, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    goto :goto_be

    :cond_b8
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lng/e;

    :goto_be
    const/16 v6, 0x8

    if-nez v15, :cond_d0

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v9, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_11d

    :cond_d0
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v9, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v9, v15}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->c:Landroid/widget/TextView;

    invoke-virtual {v15}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->f:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->d:Landroid/widget/TextView;

    sget-object v11, Lah/e2;->a:Lah/e2;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lah/e2;->e:Lah/i0;

    const-wide/16 v17, 0x0

    const/16 v19, 0x6

    const/16 v16, 0x0

    invoke-static/range {v14 .. v19}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v11

    invoke-virtual {v11}, Lng/h;->r()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_11d
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v9, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v9, v7}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->c:Landroid/widget/TextView;

    invoke-virtual {v7}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->g:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->d:Landroid/widget/TextView;

    sget-object v11, Lah/e2;->a:Lah/e2;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v16, Lah/e2;->e:Lah/i0;

    const-wide/16 v19, 0x0

    const/16 v21, 0x6

    const/16 v18, 0x0

    move-object/from16 v17, v7

    invoke-static/range {v16 .. v21}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v7

    invoke-virtual {v7}, Lng/h;->r()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->c:Landroid/view/View;

    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v7, v8}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->d:Landroid/widget/TextView;

    invoke-virtual {v8}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v17, v10

    const-wide/16 v10, 0x0

    const/4 v12, 0x6

    const/4 v9, 0x0

    move-object/from16 v7, v16

    move-object/from16 v14, v17

    invoke-static/range {v7 .. v12}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v9

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->e:Landroid/widget/TextView;

    invoke-virtual {v9}, Lng/h;->r()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v7, Lkg/g3;->w0:Lkg/g3;

    invoke-virtual {v7, v13}, Lkg/g3;->l(Z)Z

    move-result v7

    if-eqz v7, :cond_1b8

    :cond_1b6
    move-object v7, v2

    goto :goto_1c4

    :cond_1b8
    iget-object v7, v9, Lng/h;->k:Lfg/c;

    if-eqz v7, :cond_1b6

    iget-object v7, v7, Lfg/c;->p:Ljava/lang/String;

    if-eqz v7, :cond_1b6

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_1c4
    if-nez v7, :cond_1dd

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v7, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_21f

    :cond_1dd
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->a:Landroid/widget/ImageView;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v10

    new-instance v11, Lh3/g$a;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v7, v11, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v11, v9}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v11, v13}, Lh3/g$a;->b(Z)V

    new-instance v7, Llh/c;

    invoke-direct {v7}, Llh/c;-><init>()V

    new-array v9, v13, [Lk3/b;

    aput-object v7, v9, v3

    invoke-static {v9}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-static {v7}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v7

    iput-object v7, v11, Lh3/g$a;->f:Ljava/util/List;

    new-instance v7, Lrh/d;

    invoke-direct {v7, v1}, Lrh/d;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;)V

    iput-object v7, v11, Lh3/g$a;->e:Lh3/g$b;

    invoke-virtual {v11}, Lh3/g$a;->a()Lh3/g;

    move-result-object v7

    invoke-interface {v10, v7}, Ly2/d;->a(Lh3/g;)Lh3/d;

    :goto_21f
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v7, v14}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->c:Landroid/widget/TextView;

    invoke-virtual {v14}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->d:Landroid/widget/TextView;

    const-wide/16 v19, 0x0

    const/16 v21, 0x6

    const/16 v18, 0x0

    move-object/from16 v17, v14

    invoke-static/range {v16 .. v21}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v9

    invoke-virtual {v9}, Lng/h;->r()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez v5, :cond_277

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2bf

    :cond_277
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->a:Landroid/view/ViewGroup;

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v6, v5}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v6, v6, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->c:Landroid/widget/TextView;

    invoke-virtual {v5}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->i:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$a;->d:Landroid/widget/TextView;

    const-wide/16 v19, 0x0

    const/16 v21, 0x6

    const/16 v18, 0x0

    move-object/from16 v17, v5

    invoke-static/range {v16 .. v21}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v5

    invoke-virtual {v5}, Lng/h;->r()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2bf
    new-instance v4, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    invoke-direct {v4, v1, v8}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Lng/e;)V

    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    if-nez v5, :cond_2c9

    goto :goto_2ca

    :cond_2c9
    move-object v2, v5

    :goto_2ca
    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/e;

    sget-object v5, Lkg/g3;->e3:Lkg/g3;

    invoke-virtual {v5, v13}, Lkg/g3;->t(Z)J

    move-result-wide v5

    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$b;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final F(J)V
    .registers 13

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-object v0, v0, Lnh/u;->y:Log/i0$b;

    if-nez v0, :cond_c

    goto :goto_3f

    :cond_c
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->y:J

    const-wide/16 v6, 0x0

    iget-wide v8, v0, Log/i0$b;->a:J

    move-wide v4, p1

    invoke-static/range {v4 .. v9}, Luc/j;->r(JJJ)J

    move-result-wide p1

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_25

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    invoke-virtual {v0, p1, p2}, Log/i0;->A(J)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_2e

    move-object v1, p1

    :cond_2e
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result p1

    if-nez p1, :cond_3f

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method public final G(J)V
    .registers 16

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->y:J

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    move-object v2, v0

    goto :goto_13

    :cond_12
    move-object v2, v1

    :goto_13
    iget-object v5, v2, Lnh/u;->d:Lng/h;

    if-eqz v5, :cond_29

    const-wide/16 v2, 0x0

    cmp-long v4, p1, v2

    if-gez v4, :cond_29

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Ljg/g0;

    invoke-direct {v2, p0, v5, p1, p2}, Ljg/g0;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;J)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    move-object v3, p0

    goto :goto_7f

    :cond_29
    if-eqz v5, :cond_60

    if-eqz v0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, v1

    :goto_2f
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-virtual {v5}, Lng/h;->u()J

    move-result-wide v2

    add-long/2addr v2, p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v0, v2, v6

    if-lez v0, :cond_60

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz p1, :cond_4b

    move-object p2, p1

    goto :goto_4c

    :cond_4b
    move-object p2, v1

    :goto_4c
    iget-object v6, p2, Lnh/u;->b:Lng/e;

    if-eqz p1, :cond_51

    goto :goto_52

    :cond_51
    move-object p1, v1

    :goto_52
    iget-object v7, p1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    const/4 v11, 0x0

    const/16 v12, 0x60

    const/4 v4, 0x0

    const/4 v8, 0x1

    const-wide/16 v9, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    goto :goto_7f

    :cond_60
    move-object v3, p0

    if-eqz v5, :cond_76

    invoke-virtual {v5}, Lng/h;->p()J

    move-result-wide v6

    cmp-long v0, p1, v6

    if-lez v0, :cond_76

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v2, Ljg/h0;

    invoke-direct {v2, p0, v5, p1, p2}, Ljg/h0;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;J)V

    invoke-static {v0, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_7f

    :cond_76
    iget-object v0, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_7b

    goto :goto_7c

    :cond_7b
    move-object v0, v1

    :goto_7c
    invoke-virtual {v0, p1, p2}, Log/i0;->C(J)V

    :goto_7f
    iget-object p1, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz p1, :cond_84

    move-object v1, p1

    :cond_84
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result p1

    if-nez p1, :cond_95

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    :cond_95
    return-void
.end method

.method public final H(Lng/f;)V
    .registers 3

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v0

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->setSeekingCurrently(Z)V

    return-void
.end method

.method public final I()V
    .registers 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_a2

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_a2

    :cond_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.software.picture_in_picture"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto/16 :goto_a2

    :cond_1c
    const/4 v1, 0x0

    :try_start_1d
    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_22

    goto :goto_23

    :cond_22
    move-object v2, v1

    :goto_23
    iget v2, v2, Log/i0;->g:I

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v3, v1

    :goto_2b
    iget v3, v3, Log/i0;->h:I

    new-instance v4, Landroid/app/PictureInPictureParams$Builder;

    new-instance v4, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v4}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    if-lez v2, :cond_40

    if-lez v3, :cond_40

    new-instance v5, Landroid/util/Rational;

    invoke-direct {v5, v2, v3}, Landroid/util/Rational;-><init>(II)V

    goto :goto_49

    :catch_3e
    move-exception v0

    goto :goto_9f

    :cond_40
    new-instance v5, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v5, v2, v3}, Landroid/util/Rational;-><init>(II)V

    :goto_49
    invoke-virtual {v4, v5}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v2

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_52

    goto :goto_53

    :cond_52
    move-object v3, v1

    :goto_53
    invoke-virtual {v3}, Lnh/u;->g()Z

    move-result v3

    if-eqz v3, :cond_90

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->r()Ljava/util/List;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_90

    invoke-virtual {v2, v3}, Landroid/app/PictureInPictureParams$Builder;->setActions(Ljava/util/List;)Landroid/app/PictureInPictureParams$Builder;

    iget-boolean v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    if-eqz v3, :cond_6e

    goto :goto_90

    :cond_6e
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    const-string v4, "ottnav.PIP_PREV_CHANNEL"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v4, "ottnav.PIP_NEXT_CHANNEL"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const/16 v4, 0x21

    if-lt v0, v4, :cond_88

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    const/4 v5, 0x4

    invoke-virtual {p0, v4, v3, v5}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_8d

    :cond_88
    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_8d
    const/4 v3, 0x1

    iput-boolean v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    :cond_90
    :goto_90
    invoke-virtual {v2}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v2

    const/16 v3, 0x1f

    if-lt v0, v3, :cond_9b

    invoke-virtual {p0, v2}, Landroid/app/Activity;->setPictureInPictureParams(Landroid/app/PictureInPictureParams;)V

    :cond_9b
    invoke-virtual {p0, v2}, Landroid/app/Activity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z
    :try_end_9e
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_9e} :catch_3e

    return-void

    :goto_9f
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_a2
    :goto_a2
    return-void
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    sget-object v0, Lvh/f1;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final onBackPressed()V
    .registers 12

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    iget-boolean v0, v0, Lnh/u;->r:Z

    if-eqz v0, :cond_1e

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f13046e

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_1e
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v0, :cond_23

    goto :goto_24

    :cond_23
    move-object v0, v1

    :goto_24
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->getShown()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_56

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    sget-object v0, Lkg/g3;->t3:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    long-to-double v7, v7

    mul-double v5, v5, v7

    double-to-long v5, v5

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v0, v3, v5

    if-gez v0, :cond_51

    goto :goto_56

    :cond_51
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    return-void

    :cond_56
    :goto_56
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    const v3, 0x7f130432

    const/16 v4, 0x7d0

    if-eqz v0, :cond_a3

    sget-object v0, Lkg/g3;->z:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_a3

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->N:J

    int-to-long v7, v4

    add-long/2addr v5, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v0, v5, v7

    if-gez v0, :cond_a3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_85

    goto :goto_86

    :cond_85
    move-object v0, v1

    :goto_86
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_a3

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->N:J

    return-void

    :cond_a3
    sget-boolean v0, Lkg/v0$a;->a:Z

    sget-object v0, Lkg/g3;->n1:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_d5

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->M:J

    int-to-long v7, v4

    add-long/2addr v5, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v7, v9

    cmp-long v0, v5, v7

    if-gez v0, :cond_d5

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->M:J

    return-void

    :cond_d5
    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Le/u;

    move-result-object v0

    invoke-virtual {v0}, Le/u;->c()V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->p:Z

    if-eqz v0, :cond_8

    goto :goto_3b

    :cond_8
    :try_start_8
    iget v0, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    const/4 v1, 0x0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v1

    :goto_13
    sget-boolean v2, Lvh/m1;->a:Z

    iget v2, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {v2}, Lvh/m1;->m(I)I

    move-result v2

    int-to-double v2, v2

    iput-wide v2, v0, Log/i0;->e:D

    :cond_1e
    iget v0, p1, Landroid/content/res/Configuration;->screenHeightDp:I

    if-eqz v0, :cond_33

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_27

    goto :goto_28

    :cond_27
    move-object v0, v1

    :goto_28
    sget-boolean v2, Lvh/m1;->a:Z

    iget p1, p1, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-static {p1}, Lvh/m1;->m(I)I

    move-result p1

    int-to-double v2, p1

    iput-wide v2, v0, Log/i0;->f:D

    :cond_33
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_38

    move-object v1, p1

    :cond_38
    invoke-virtual {v1}, Log/i0;->a()V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_3b} :catch_3b

    :catch_3b
    :goto_3b
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 16

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onCreate(Landroid/os/Bundle;)V

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "channel"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1e
    const/4 v2, 0x0

    iput-boolean v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->p:Z

    new-instance v3, Lnh/u;

    invoke-direct {v3, p0, v1}, Lnh/u;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/e;)V

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Lnh/u;->l(Landroid/content/Intent;Lng/e;)Z

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v3, 0x0

    if-eqz v1, :cond_35

    goto :goto_36

    :cond_35
    move-object v1, v3

    :goto_36
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Log/j;->c:Ljava/lang/ref/WeakReference;

    new-instance v1, Lnh/l;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v4, :cond_44

    goto :goto_45

    :cond_44
    move-object v4, v3

    :goto_45
    invoke-direct {v1, v4, p0}, Lnh/l;-><init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    iput-wide v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->m:J

    iput-wide v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    const v1, 0x7f0d0191

    invoke-virtual {p0, v1}, Landroidx/activity/ComponentActivity;->setContentView(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_62

    goto :goto_63

    :cond_62
    move-object v1, v3

    :goto_63
    invoke-static {v1, v3}, Log/i0$a;->a(Lnh/u;Log/i0;)Log/i0;

    move-result-object v1

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const v1, 0x7f0a1304

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v4, :cond_79

    goto :goto_7a

    :cond_79
    move-object v4, v3

    :goto_7a
    invoke-virtual {v1, v4, p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->b(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    const v1, 0x7f0a1303

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v4, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object v4, v3

    :goto_8e
    iget-object v5, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c:Landroid/view/View;

    iget-object v6, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iget-object v7, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iput-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v4, :cond_99

    move-object v4, v3

    :cond_99
    iget-object v4, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string v8, "audio"

    invoke-virtual {v4, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/AudioManager;

    iput-object v4, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    const/16 v4, 0xff

    invoke-virtual {v7, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    sget-object v4, Lvh/k;->a:Ljava/lang/Integer;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    :try_start_b2
    const-string v8, "screen_brightness"

    invoke-static {v4, v8}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v2
    :try_end_b8
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_b8} :catch_b9

    goto :goto_ba

    :catch_b9
    nop

    :goto_ba
    invoke-virtual {v7, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    new-instance v2, Lc5/r;

    invoke-direct {v2, v1}, Lc5/r;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v7, v2}, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->setListener(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;)V

    iget-boolean v2, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->o:Z

    const/16 v4, 0x64

    if-eqz v2, :cond_da

    sget-object p1, Lah/e2;->d:Lah/p2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result p1

    invoke-virtual {v6, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    const/16 p1, 0x64

    goto :goto_ee

    :cond_da
    new-instance v2, Ldh/g;

    const/16 v7, 0xb

    invoke-direct {v2, v1, v7}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    iget-object p1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez p1, :cond_e9

    move-object p1, v3

    :cond_e9
    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result p1

    :goto_ee
    invoke-virtual {v6, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    new-instance p1, Landroidx/mediarouter/media/r0;

    invoke-direct {p1, v1}, Landroidx/mediarouter/media/r0;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v6, p1}, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->setListener(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;)V

    sget p1, Lrh/k;->a:I

    iget-object p1, v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_100

    move-object p1, v3

    :cond_100
    iget-object v6, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v7, Ldh/i;

    const/16 p1, 0x9

    invoke-direct {v7, v1, p1}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    new-instance v8, Ljg/f;

    const/4 p1, 0x6

    invoke-direct {v8, v1, p1}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Lah/q1;

    const/4 v2, 0x7

    invoke-direct {v9, v1, v2}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v11, Lah/r4;

    invoke-direct {v11, v1, p1}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    new-instance v12, Lah/s4;

    invoke-direct {v12, v1, p1}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    const/16 v13, 0x10

    const/4 v10, 0x0

    invoke-static/range {v6 .. v13}, Lrh/k;->a(Landroid/content/Context;Lpc/a;Lpc/l;Lpc/a;Lah/y0;Lah/r4;Lah/s4;I)Landroid/view/GestureDetector;

    move-result-object p1

    new-instance v2, Lrh/i;

    invoke-direct {v2, p1}, Lrh/i;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v5, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance p1, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;

    const/4 v2, 0x2

    invoke-direct {p1, v1, v2}, Lcom/applovin/impl/mediation/debugger/ui/testmode/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v5, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a0f0e

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_147

    goto :goto_148

    :cond_147
    move-object v1, v3

    :goto_148
    iput-object v1, p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a:Lnh/u;

    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView$c;->b:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    sget-object v1, Lkg/g3;->e3:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v1, v5

    if-gt v1, v4, :cond_165

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_165
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "channel2"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_182

    invoke-static {v0, p1}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object p1

    if-eqz p1, :cond_182

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0, p1}, Llh/v;->g(Lng/e;)V

    :cond_182
    const p1, 0x7f0a0fbf

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->x:Landroid/widget/FrameLayout;

    sget-object p1, Lkg/g3;->q4:Lkg/g3;

    invoke-virtual {p1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->s(Ljava/lang/String;)V

    const p1, 0x7f0a06d3

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    new-instance p1, Lnh/f0;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_1a6

    goto :goto_1a7

    :cond_1a6
    move-object v0, v3

    :goto_1a7
    invoke-direct {p1, v0, p0}, Lnh/f0;-><init>(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->I:Lnh/f0;

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llh/e;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->I:Lnh/f0;

    if-eqz v0, :cond_1b9

    move-object v3, v0

    :cond_1b9
    const-wide/16 v0, 0x14d

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llh/e;

    new-instance v0, Lnh/o;

    invoke-direct {v0, p0}, Lnh/o;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    new-instance p1, Lnh/m;

    invoke-direct {p1, p0}, Lnh/m;-><init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->L:Lnh/m;

    return-void
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getSource()I

    move-result v3

    and-int/lit16 v3, v3, 0x2002

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_60

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/16 v6, 0x9

    if-ne v3, v6, :cond_60

    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v3

    const/4 v6, 0x0

    cmpg-float v7, v3, v6

    if-gez v7, :cond_41

    iget-object v3, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v3, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v3, v1

    :goto_2f
    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    iget-object v0, v0, Lnh/l;->b:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_3b

    move-object v1, v0

    :cond_3b
    const/4 v0, -0x1

    invoke-static {v0, v1}, Lvh/k;->a(ILog/i0;)Z

    move-result v0

    goto :goto_61

    :cond_41
    cmpl-float v3, v3, v6

    if-lez v3, :cond_5e

    iget-object v3, v0, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v3, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object v3, v1

    :goto_4d
    invoke-virtual {v3, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    iget-object v0, v0, Lnh/l;->b:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_59

    move-object v1, v0

    :cond_59
    invoke-static {v5, v1}, Lvh/k;->a(ILog/i0;)Z

    move-result v0

    goto :goto_61

    :cond_5e
    const/4 v0, 0x1

    goto :goto_61

    :cond_60
    const/4 v0, 0x0

    :goto_61
    if-nez v0, :cond_6b

    invoke-super {p0, p1}, Landroid/app/Activity;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_6a

    goto :goto_6b

    :cond_6a
    return v4

    :cond_6b
    :goto_6b
    return v5
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v1, :cond_e

    goto :goto_f

    :cond_e
    move-object v1, v0

    :goto_f
    invoke-virtual {v1, p1, p2}, Lnh/l;->b(ILandroid/view/KeyEvent;)Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_13} :catch_17

    if-eqz v0, :cond_1b

    const/4 p1, 0x1

    return p1

    :catch_17
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1b
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v1, :cond_e

    goto :goto_f

    :cond_e
    move-object v1, v0

    :goto_f
    invoke-virtual {v1, p1}, Lnh/l;->d(I)Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_13} :catch_17

    if-eqz v0, :cond_1b

    const/4 p1, 0x1

    return p1

    :catch_17
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1b
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v1, :cond_e

    goto :goto_f

    :cond_e
    move-object v1, v0

    :goto_f
    invoke-virtual {v1, p1, p2}, Lnh/l;->c(ILandroid/view/KeyEvent;)Z

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_13} :catch_17

    if-eqz v0, :cond_1b

    const/4 p1, 0x1

    return p1

    :catch_17
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_1b
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .registers 14

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onNewIntent(Landroid/content/Intent;)V

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->p:Z

    if-nez v0, :cond_40

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    move-object v0, v1

    :goto_e
    invoke-virtual {v0, p1, v1}, Lnh/u;->l(Landroid/content/Intent;Lng/e;)Z

    move-result p1

    if-eqz p1, :cond_40

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz p1, :cond_1a

    move-object v0, p1

    goto :goto_1b

    :cond_1a
    move-object v0, v1

    :goto_1b
    iget v3, v0, Lnh/u;->c:I

    if-eqz p1, :cond_21

    move-object v0, p1

    goto :goto_22

    :cond_21
    move-object v0, v1

    :goto_22
    iget-object v4, v0, Lnh/u;->d:Lng/h;

    if-eqz p1, :cond_28

    move-object v0, p1

    goto :goto_29

    :cond_28
    move-object v0, v1

    :goto_29
    iget-object v5, v0, Lnh/u;->b:Lng/e;

    if-eqz p1, :cond_2f

    move-object v0, p1

    goto :goto_30

    :cond_2f
    move-object v0, v1

    :goto_30
    iget-object v6, v0, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_35

    move-object v1, p1

    :cond_35
    iget v7, v1, Lnh/u;->g:I

    const/4 v10, 0x0

    const/16 v11, 0x60

    const-wide/16 v8, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v11}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :cond_40
    return-void
.end method

.method public final onPause()V
    .registers 10

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onPause()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->a(Z)V

    sget-object v0, Lvh/k;->a:Ljava/lang/Integer;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    const/4 v4, 0x0

    if-lt v0, v3, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v3

    goto :goto_1d

    :cond_1c
    const/4 v3, 0x0

    :goto_1d
    const/16 v5, 0x1a

    if-lt v0, v5, :cond_28

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v4, 0x1

    :cond_28
    if-nez v3, :cond_a8

    if-nez v4, :cond_a8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_31

    goto :goto_32

    :cond_31
    move-object v0, v1

    :goto_32
    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_63

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_40

    move-object v3, v0

    goto :goto_41

    :cond_40
    move-object v3, v1

    :goto_41
    iget-object v3, v3, Lnh/u;->b:Lng/e;

    if-eqz v0, :cond_47

    move-object v4, v0

    goto :goto_48

    :cond_47
    move-object v4, v1

    :goto_48
    iget-object v4, v4, Lnh/u;->d:Lng/h;

    if-eqz v0, :cond_4d

    goto :goto_4e

    :cond_4d
    move-object v0, v1

    :goto_4e
    iget-wide v5, v0, Lnh/u;->f:J

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_55

    goto :goto_56

    :cond_55
    move-object v0, v1

    :goto_56
    invoke-virtual {v0}, Log/i0;->f()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v3, v4, v0}, Lah/d1;->c(Lng/e;Lng/h;Ljava/lang/Long;)V

    goto :goto_70

    :cond_63
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_6a

    goto :goto_6b

    :cond_6a
    move-object v0, v1

    :goto_6b
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v0}, Lah/d1;->f(Lng/e;)V

    :goto_70
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    invoke-virtual {v0, v2}, Llh/e;->b(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_86

    move-object v1, v0

    :cond_86
    invoke-virtual {v1}, Log/i0;->x()V

    goto :goto_92

    :cond_8a
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_8f

    move-object v1, v0

    :cond_8f
    invoke-virtual {v1}, Log/i0;->t()V

    :goto_92
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->c()Z

    move-result v1

    if-nez v1, :cond_a1

    goto :goto_a8

    :cond_a1
    iget-object v0, v0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_a8

    invoke-virtual {v0}, Ltg/h;->e()V

    :cond_a8
    :goto_a8
    return-void
.end method

.method public final onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V
    .registers 6

    invoke-super {p0, p1, p2}, Landroidx/activity/ComponentActivity;->onPictureInPictureModeChanged(ZLandroid/content/res/Configuration;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_27

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_b

    goto :goto_c

    :cond_b
    move-object p1, v0

    :goto_c
    sget-boolean v1, Lvh/m1;->a:Z

    iget v1, p2, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    int-to-double v1, v1

    iput-wide v1, p1, Log/i0;->e:D

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object p1, v0

    :goto_1d
    iget p2, p2, Landroid/content/res/Configuration;->screenHeightDp:I

    invoke-static {p2}, Lvh/m1;->m(I)I

    move-result p2

    int-to-double v1, p2

    iput-wide v1, p1, Log/i0;->f:D

    goto :goto_64

    :cond_27
    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz p1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object p1, v0

    :goto_2f
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {p1}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object p1

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p2, :cond_3a

    goto :goto_3b

    :cond_3a
    move-object p2, v0

    :goto_3b
    iget-object v1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    int-to-double v1, v1

    iput-wide v1, p2, Log/i0;->e:D

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p2, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object p2, v0

    :goto_4c
    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    int-to-double v1, p1

    iput-wide v1, p2, Log/i0;->f:D

    iget-boolean p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    if-nez p1, :cond_5c

    goto :goto_64

    :cond_5c
    :try_start_5c
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_61} :catch_61

    :catch_61
    const/4 p1, 0x0

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    :goto_64
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_69

    move-object v0, p1

    :cond_69
    invoke-virtual {v0}, Log/i0;->a()V

    return-void
.end method

.method public final onResume()V
    .registers 7

    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onResume()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->x:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    sget-object v2, Llh/q;->c:Ljava/lang/Float;

    if-eqz v2, :cond_23

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    iput v2, v3, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    :cond_23
    sget-object v2, Llh/q;->b:Ljava/lang/Float;

    if-eqz v2, :cond_35

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_32

    goto :goto_35

    :cond_32
    invoke-static {p0, v0, v2}, Llh/q;->b(Landroid/app/Activity;Landroid/widget/FrameLayout;F)V

    :cond_35
    :goto_35
    sget-object v0, Lvh/k;->a:Ljava/lang/Integer;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    const/4 v3, 0x0

    if-lt v0, v2, :cond_43

    invoke-virtual {p0}, Landroid/app/Activity;->isInMultiWindowMode()Z

    move-result v2

    goto :goto_44

    :cond_43
    const/4 v2, 0x0

    :goto_44
    const/16 v4, 0x1a

    const/4 v5, 0x1

    if-lt v0, v4, :cond_51

    invoke-virtual {p0}, Landroid/app/Activity;->isInPictureInPictureMode()Z

    move-result v0

    if-eqz v0, :cond_51

    const/4 v0, 0x1

    goto :goto_52

    :cond_51
    const/4 v0, 0x0

    :goto_52
    if-nez v2, :cond_74

    if-nez v0, :cond_74

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_5b

    move-object v1, v0

    :cond_5b
    invoke-virtual {v1, v3}, Log/i0;->w(Z)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->c()Z

    move-result v1

    if-nez v1, :cond_6d

    goto :goto_74

    :cond_6d
    iget-object v0, v0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_74

    invoke-virtual {v0}, Ltg/h;->f()V

    :cond_74
    :goto_74
    invoke-virtual {p0, v5}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    invoke-virtual {v0, v3}, Llh/e;->b(Z)V

    return-void
.end method

.method public final onStop()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Llh/e;->b(Z)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    goto :goto_13

    :cond_12
    move-object v0, v1

    :goto_13
    invoke-virtual {v0}, Log/i0;->x()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llh/v;

    invoke-virtual {v0}, Llh/v;->c()Z

    move-result v2

    if-nez v2, :cond_25

    goto :goto_2c

    :cond_25
    iget-object v0, v0, Llh/v;->e:Ltg/h;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ltg/h;->d()V

    :cond_2c
    :goto_2c
    invoke-static {p0}, Lnh/e;->d(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    if-eqz v0, :cond_40

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->q:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llh/e;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->r:Lnh/e0;

    :cond_40
    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    if-nez v0, :cond_45

    goto :goto_4d

    :cond_45
    :try_start_45
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->B:Lstudio/scillarium/ottnavigator/PlayerActivity$a;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_4a} :catch_4a

    :catch_4a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->C:Z

    :goto_4d
    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onStop()V

    return-void
.end method

.method public final onUserLeaveHint()V
    .registers 7

    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onUserLeaveHint()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3f

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_3f

    sget-object v0, Lkg/g3;->M:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_3f

    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-wide v2, Lstudio/scillarium/ottnavigator/a;->j:J

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v0, v0, v4

    double-to-long v0, v0

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_3f

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->I()V

    :cond_3f
    return-void
.end method

.method public final r()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/RemoteAction;",
            ">;"
        }
    .end annotation

    new-instance v0, Landroid/content/Intent;

    const-string v1, "ottnav.PIP_PREV_CHANNEL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3e9

    const/high16 v2, 0x4000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v3, "ottnav.PIP_NEXT_CHANNEL"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x3ea

    invoke-static {p0, v3, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {}, Ljg/f0;->a()V

    const v2, 0x1080025

    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    const v3, 0x7f1300fd

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v4, v3, v0}, Ljg/e0;->a(Landroid/graphics/drawable/Icon;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/RemoteAction;

    move-result-object v0

    invoke-static {}, Ljg/f0;->a()V

    const v2, 0x1080022

    invoke-static {p0, v2}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v2

    const v3, 0x7f1300fb

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v4, v3, v1}, Ljg/e0;->a(Landroid/graphics/drawable/Icon;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/RemoteAction;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Landroid/app/RemoteAction;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final s(Ljava/lang/String;)V
    .registers 8

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->z:Lcc/n;

    if-eqz p1, :cond_c0

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x35f183

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_89

    const v2, 0x5e0c07b

    if-eq v1, v2, :cond_53

    const v2, 0x72d0b2fa

    if-eq v1, v2, :cond_1b

    goto/16 :goto_c0

    :cond_1b
    const-string v1, "scratch"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    goto/16 :goto_c0

    :cond_25
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-static {v1}, Lvh/f1;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v1

    new-instance v2, Lh3/g$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v2, v4}, Lh3/g$a;->b(Z)V

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v1, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_53
    const-string v1, "grain"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c0

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-static {v1}, Lvh/f1;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v1

    new-instance v2, Lh3/g$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v2, v4}, Lh3/g$a;->b(Z)V

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v1, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_89
    const-string v1, "snow"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92

    goto :goto_c0

    :cond_92
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    invoke-static {v1}, Lvh/f1;->a(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v1

    new-instance v2, Lh3/g$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v2, p1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v2, v4}, Lh3/g$a;->b(Z)V

    invoke-virtual {v2}, Lh3/g$a;->a()Lh3/g;

    move-result-object v0

    invoke-interface {v1, v0}, Ly2/d;->a(Lh3/g;)Lh3/d;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_c0
    :goto_c0
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final setViewEffectBlack$tv_release(Landroid/view/View;)V
    .registers 2

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    return-void
.end method

.method public final u()Log/i0;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public final v()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    return-object v0
.end method

.method public final w(Z)V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->m:J

    if-eqz p1, :cond_f

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    :cond_f
    const/4 p1, 0x0

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->D:Z

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->E:Z

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->F:Z

    return-void
.end method

.method public final x()Z
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final y(Ljava/lang/String;Z)V
    .registers 22

    move-object/from16 v0, p1

    new-instance v1, Lnh/d0;

    move-object/from16 v2, p0

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v4, 0x0

    if-eqz v3, :cond_c

    goto :goto_d

    :cond_c
    move-object v3, v4

    :goto_d
    invoke-direct {v1, v3}, Lnh/d0;-><init>(Lnh/u;)V

    sget-object v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->e:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    iget v6, v1, Lnh/d0;->b:I

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget-object v9, Lag/g0;->c:Lcc/n;

    const/4 v9, 0x1

    const/4 v10, 0x3

    if-eqz p2, :cond_80

    iget-object v0, v3, Lnh/u;->d:Lng/h;

    iget v5, v3, Lnh/u;->c:I

    if-eqz v5, :cond_7c

    if-eq v5, v9, :cond_28

    goto :goto_7b

    :cond_28
    if-eqz v0, :cond_7b

    iget-wide v5, v3, Lnh/u;->f:J

    iget-object v7, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v7, v7, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v7, :cond_33

    move-object v4, v7

    :cond_33
    invoke-virtual {v4}, Log/i0;->f()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    cmp-long v6, v4, v9

    if-ltz v6, :cond_5e

    invoke-virtual {v0}, Lng/h;->u()J

    move-result-wide v4

    add-long/2addr v4, v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    const-wide/16 v11, 0x7530

    sub-long/2addr v9, v11

    cmp-long v6, v4, v9

    if-gez v6, :cond_5e

    invoke-static {v1, v0, v7, v8}, Lnh/d0;->c(Lnh/d0;Lng/h;J)V

    return-void

    :cond_5e
    invoke-virtual {v0}, Lng/h;->v()J

    move-result-wide v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    cmp-long v0, v4, v6

    if-ltz v0, :cond_74

    iget-object v0, v3, Lnh/u;->b:Lng/e;

    const/4 v3, 0x2

    invoke-static {v1, v0, v3}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V

    return-void

    :cond_74
    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v3, v0}, Lvh/h0;->m(Lnh/u;Lstudio/scillarium/ottnavigator/PlayerActivity;)V

    :cond_7b
    :goto_7b
    return-void

    :cond_7c
    invoke-static {v1, v4, v10}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V

    return-void

    :cond_80
    if-nez v0, :cond_84

    move-object v0, v4

    goto :goto_aa

    :cond_84
    sget-object v11, Lfh/m;->a:Ljava/lang/Integer;

    if-nez v11, :cond_8c

    sget-boolean v11, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v11, :cond_aa

    :cond_8c
    const-string v11, "Unable to resolve host"

    invoke-static {v0, v11, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_aa

    const/16 v11, 0x22

    invoke-static {v0, v11}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v0, v0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_aa
    :goto_aa
    if-eqz v0, :cond_b3

    sget-boolean v11, Lvh/m1;->a:Z

    iget-object v11, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {v11, v0, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_b3
    const/4 v11, -0x1

    if-ne v6, v11, :cond_c4

    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v3, :cond_bd

    move-object v4, v3

    :cond_bd
    invoke-virtual {v4, v5}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    invoke-virtual {v1, v0}, Lnh/d0;->a(Ljava/lang/String;)V

    return-void

    :cond_c4
    iget-object v11, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-wide v12, v11, Lstudio/scillarium/ottnavigator/PlayerActivity;->K:J

    const v14, 0xea60

    int-to-long v14, v14

    add-long/2addr v12, v14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-wide v16, Lag/g0;->a:J

    add-long v14, v14, v16

    cmp-long v16, v12, v14

    if-gez v16, :cond_db

    iput v7, v11, Lstudio/scillarium/ottnavigator/PlayerActivity;->J:I

    :cond_db
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sget-wide v14, Lag/g0;->a:J

    add-long/2addr v12, v14

    iput-wide v12, v11, Lstudio/scillarium/ottnavigator/PlayerActivity;->K:J

    sget-object v11, Lah/e2;->a:Lah/e2;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lah/e2;->e:Lah/i0;

    iget-object v12, v11, Lah/i0;->f:Lnh/f;

    iget-object v13, v3, Lnh/u;->b:Lng/e;

    iget-object v12, v12, Lnh/f;->a:Lag/z;

    iget-object v13, v13, Lng/e;->a:Ljava/lang/String;

    new-instance v14, Lah/x1;

    const/16 v15, 0x9

    invoke-direct {v14, v15}, Lah/x1;-><init>(I)V

    invoke-virtual {v12, v13, v14}, Lag/z;->f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lnh/f$a;

    iget-wide v13, v12, Lnh/f$a;->b:J

    const-wide/32 v15, 0x36ee80

    add-long/2addr v13, v15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    sget-wide v17, Lag/g0;->a:J

    add-long v15, v15, v17

    cmp-long v17, v13, v15

    if-gez v17, :cond_115

    iput v9, v12, Lnh/f$a;->a:I

    goto :goto_11a

    :cond_115
    iget v13, v12, Lnh/f$a;->a:I

    add-int/2addr v13, v9

    iput v13, v12, Lnh/f$a;->a:I

    :goto_11a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    iput-wide v13, v12, Lnh/f$a;->b:J

    iget-object v12, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v13, v12, Lstudio/scillarium/ottnavigator/PlayerActivity;->J:I

    if-lt v13, v6, :cond_1ac

    invoke-virtual {v3}, Lnh/u;->e()Z

    move-result v13

    if-eqz v13, :cond_133

    invoke-static {v1, v4, v10}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V

    return-void

    :cond_133
    if-nez v6, :cond_189

    iget-object v0, v3, Lnh/u;->i:Lcc/j;

    if-eqz v0, :cond_14d

    iget-object v5, v0, Lcc/j;->a:Ljava/lang/Object;

    iget-object v6, v3, Lnh/u;->b:Lng/e;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_144

    goto :goto_145

    :cond_144
    move-object v0, v4

    :goto_145
    if-eqz v0, :cond_14d

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Lng/e;

    if-nez v0, :cond_176

    :cond_14d
    iget-object v0, v3, Lnh/u;->b:Lng/e;

    iget-object v0, v0, Lng/e;->f:Lng/c;

    const/16 v5, 0x3e

    invoke-static {v11, v0, v7, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_173

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/e;

    iget-object v7, v3, Lnh/u;->b:Lng/e;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_15d

    move-object v4, v5

    :cond_173
    move-object v0, v4

    check-cast v0, Lng/e;

    :cond_176
    if-eqz v0, :cond_185

    invoke-virtual {v1, v8}, Lnh/d0;->b(Ljava/lang/Integer;)V

    iget-object v3, v3, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-static {v0, v3}, Lstudio/scillarium/ottnavigator/ui/Bread$b;->a(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)Lstudio/scillarium/ottnavigator/ui/Bread;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lnh/d0;->d(Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;)V

    return-void

    :cond_185
    invoke-virtual {v12}, Landroid/app/Activity;->finish()V

    return-void

    :cond_189
    const/4 v3, -0x2

    if-ne v6, v3, :cond_19d

    iget-object v0, v12, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v0, :cond_191

    move-object v4, v0

    :cond_191
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lrh/c;

    invoke-direct {v0, v4, v9}, Lrh/c;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Z)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void

    :cond_19d
    invoke-virtual {v1, v8}, Lnh/d0;->b(Ljava/lang/Integer;)V

    iget-object v3, v12, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v3, :cond_1a5

    move-object v4, v3

    :cond_1a5
    invoke-virtual {v4, v5}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    invoke-virtual {v1, v0}, Lnh/d0;->a(Ljava/lang/String;)V

    return-void

    :cond_1ac
    invoke-virtual {v1, v4}, Lnh/d0;->b(Ljava/lang/Integer;)V

    iget-object v0, v3, Lnh/u;->b:Lng/e;

    sget-object v3, Lag/g0;->c:Lcc/n;

    sget-object v3, Lkg/g3;->c3:Lkg/g3;

    invoke-virtual {v3, v9}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v4, v3

    new-instance v3, Luc/f;

    invoke-direct {v3, v9, v10, v9}, Luc/d;-><init>(III)V

    sget-object v5, Lsc/d;->a:Lsc/d$a;

    invoke-static {v5, v3}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v3

    mul-int v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v5, Lkg/k1;

    invoke-direct {v5, v9, v1, v0}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v4, v5}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

.method public final z()V
    .registers 9

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    goto :goto_7

    :cond_6
    move-object v0, v1

    :goto_7
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Log/i0;->u(Z)V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    move-object v0, v1

    :goto_11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, v0, Lrg/g;

    if-nez v0, :cond_38

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v0, v1

    :goto_1e
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_23

    goto :goto_24

    :cond_23
    move-object v3, v1

    :goto_24
    invoke-virtual {v3}, Lnh/u;->e()Z

    move-result v3

    if-eqz v3, :cond_33

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v3, v1

    :goto_30
    iget-wide v3, v3, Lnh/u;->n:D

    goto :goto_35

    :cond_33
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    :goto_35
    invoke-virtual {v0, v3, v4}, Log/i0;->G(D)V

    :cond_38
    sget-object v0, Lkg/g3;->W1:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_80

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->y:J

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    long-to-double v6, v6

    mul-double v4, v4, v6

    double-to-long v4, v4

    add-long/2addr v2, v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long v0, v2, v4

    if-gez v0, :cond_60

    goto :goto_77

    :cond_60
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->t:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    if-eqz v0, :cond_65

    move-object v1, v0

    :cond_65
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v0

    if-eqz v0, :cond_77

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->y:J

    goto :goto_80

    :cond_77
    :goto_77
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->n:J

    :cond_80
    :goto_80
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v0, :cond_89

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_89
    return-void
.end method

###### Class studio.scillarium.ottnavigator.PlayerActivity.a (studio.scillarium.ottnavigator.PlayerActivity$a)
.class public final Lstudio/scillarium/ottnavigator/PlayerActivity$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;)V
    .registers 2

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$a;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    if-eqz p1, :cond_35

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x69c5db87

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$a;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eq p2, v0, :cond_28

    const v0, 0x3c4ffbb9

    if-eq p2, v0, :cond_1b

    goto :goto_35

    :cond_1b
    const-string p2, "ottnav.PIP_PREV_CHANNEL"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->E(Z)V

    return-void

    :cond_28
    const-string p2, "ottnav.PIP_NEXT_CHANNEL"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    goto :goto_35

    :cond_31
    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->E(Z)V

    :cond_35
    :goto_35
    return-void
.end method

###### Class studio.scillarium.ottnavigator.PlayerActivity.b (studio.scillarium.ottnavigator.PlayerActivity$b)
.class public final Lstudio/scillarium/ottnavigator/PlayerActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lng/e;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic c:I

.field public final synthetic d:Lng/h;

.field public final synthetic e:Lstudio/scillarium/ottnavigator/ui/Bread;

.field public final synthetic f:I

.field public final synthetic g:Z

.field public final synthetic h:J


# direct methods
.method public constructor <init>(Lng/e;Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IZJ)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->a:Lng/e;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput p3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->c:I

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->d:Lng/h;

    iput-object p5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iput p6, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->f:I

    iput-boolean p7, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->g:Z

    iput-wide p8, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->h:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    const/4 v1, 0x0

    :try_start_1
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->a:Lng/e;

    invoke-static {v0}, Lah/r0;->a(Lng/e;)Lng/e;

    move-result-object v4

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->c:I

    move-object v5, v4

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->d:Lng/h;

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    iget v7, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->f:I

    iget-boolean v8, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->g:Z

    invoke-static/range {v2 .. v8}, Lnh/z;->a(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IZ)Z

    move-result v0

    if-nez v0, :cond_101

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->c:I

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->d:Lng/h;

    invoke-static {v0, v2, v5, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->p(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/e;Lng/h;)V

    iget-wide v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->h:J

    const-wide/16 v6, 0x0

    cmp-long v0, v2, v6

    if-eqz v0, :cond_44

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_36

    goto :goto_37

    :cond_36
    move-object v0, v1

    :goto_37
    invoke-virtual {v0}, Log/i0;->j()Z

    move-result v0

    if-nez v0, :cond_44

    iget-wide v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->h:J

    move-wide v11, v2

    goto :goto_45

    :catch_41
    move-exception v0

    goto/16 :goto_102

    :cond_44
    move-wide v11, v6

    :goto_45
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_4d

    move-object v2, v0

    goto :goto_4e

    :cond_4d
    move-object v2, v1

    :goto_4e
    iget v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->c:I

    move-object v4, v5

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->d:Lng/h;

    move-wide v7, v6

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    move-wide v8, v7

    iget v7, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->f:I

    cmp-long v0, v11, v8

    if-lez v0, :cond_5e

    goto :goto_60

    :cond_5e
    iget-wide v8, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->h:J

    :goto_60
    invoke-virtual/range {v2 .. v9}, Lnh/u;->k(ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;IJ)Z

    move-result v6

    move-object v5, v4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v0, :cond_6c

    goto :goto_6d

    :cond_6c
    move-object v0, v1

    :goto_6d
    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v2, :cond_72

    move-object v2, v1

    :cond_72
    iget-object v2, v2, Lnh/u;->d:Lng/h;

    if-eqz v2, :cond_9c

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v3, :cond_7b

    move-object v3, v1

    :cond_7b
    invoke-virtual {v2}, Lng/h;->p()J

    move-result-wide v7

    invoke-static {v7, v8}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/ramotion/fluidslider/FluidSlider;->setEndText(Ljava/lang/String;)V

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g:Lcom/ramotion/fluidslider/FluidSlider;

    if-nez v3, :cond_8b

    move-object v3, v1

    :cond_8b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->t:Lnh/u;

    if-nez v0, :cond_90

    move-object v0, v1

    :cond_90
    iget-wide v7, v0, Lnh/u;->f:J

    long-to-float v0, v7

    invoke-virtual {v2}, Lng/h;->p()J

    move-result-wide v7

    long-to-float v2, v7

    div-float/2addr v0, v2

    invoke-virtual {v3, v0}, Lcom/ramotion/fluidslider/FluidSlider;->setPosition(F)V

    :cond_9c
    const/4 v0, 0x1

    if-eqz v6, :cond_aa

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_a6

    goto :goto_a7

    :cond_a6
    move-object v2, v1

    :goto_a7
    invoke-static {v2, v0}, Log/j;->d(Lnh/u;Z)Z

    :cond_aa
    iget-boolean v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->g:Z

    if-eqz v2, :cond_cb

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_b5

    goto :goto_b6

    :cond_b5
    move-object v2, v1

    :goto_b6
    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_bd

    goto :goto_be

    :cond_bd
    move-object v3, v1

    :goto_be
    sget-object v4, Lpg/p;->a:Lcc/n;

    sput-object v1, Lpg/p;->e:Ljava/lang/String;

    if-eqz v2, :cond_cb

    invoke-virtual {v2, v3}, Log/i0;->K(Lnh/u;)Z

    move-result v3

    if-ne v3, v0, :cond_cb

    goto :goto_cc

    :cond_cb
    move-object v2, v1

    :goto_cc
    if-nez v2, :cond_e0

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_d5

    goto :goto_d6

    :cond_d5
    move-object v2, v1

    :goto_d6
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_db

    goto :goto_dc

    :cond_db
    move-object v0, v1

    :goto_dc
    invoke-static {v2, v0}, Log/i0$a;->a(Lnh/u;Log/i0;)Log/i0;

    move-result-object v2

    :cond_e0
    move-object v3, v2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object v3, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    new-instance v2, Lstudio/scillarium/ottnavigator/PlayerActivity$c;

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-object v7, v5

    iget v5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->c:I

    iget-object v8, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->d:Lng/h;

    iget-wide v9, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$b;->h:J

    invoke-direct/range {v2 .. v12}, Lstudio/scillarium/ottnavigator/PlayerActivity$c;-><init>(Log/i0;Lstudio/scillarium/ottnavigator/PlayerActivity;IZLng/e;Lng/h;JJ)V

    const/4 v0, 0x0

    iput-boolean v0, v3, Log/i0;->p:Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v4, Lah/z3;

    const/4 v5, 0x4

    invoke-direct {v4, v5, v3, v2}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v4}, Lah/e2;->f(Lah/e2;Lpc/a;)V
    :try_end_101
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_101} :catch_41

    :cond_101
    return-void

    :goto_102
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.PlayerActivity.c (studio.scillarium.ottnavigator.PlayerActivity$c)
.class public final Lstudio/scillarium/ottnavigator/PlayerActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Log/i0;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic c:I

.field public final synthetic d:Z

.field public final synthetic e:Lng/e;

.field public final synthetic f:Lng/h;

.field public final synthetic g:J

.field public final synthetic h:J


# direct methods
.method public constructor <init>(Log/i0;Lstudio/scillarium/ottnavigator/PlayerActivity;IZLng/e;Lng/h;JJ)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->a:Log/i0;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput p3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->c:I

    iput-boolean p4, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->d:Z

    iput-object p5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->e:Lng/e;

    iput-object p6, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->f:Lng/h;

    iput-wide p7, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->g:J

    iput-wide p9, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->h:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->b:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v4, 0x0

    if-eqz v3, :cond_f

    goto :goto_10

    :cond_f
    move-object v3, v4

    :goto_10
    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v3}, Lng/e;->q()Lah/m1;

    move-result-object v3

    iget-object v3, v3, Lah/m1;->n:Ljava/lang/String;

    const/4 v5, 0x1

    if-nez v3, :cond_26

    sget-object v3, Lkg/g3;->g3:Lkg/g3;

    invoke-virtual {v3, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    :cond_26
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lkg/g3$a;->l(Ljava/lang/String;)I

    move-result v1

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->a:Log/i0;

    iput v1, v3, Log/i0;->n:I

    invoke-virtual {v3}, Log/i0;->a()V

    iget v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->c:I

    iget-object v6, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->e:Lng/e;

    iget-boolean v7, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->d:Z

    const-wide/16 v8, 0x0

    if-ne v1, v5, :cond_b7

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->f:Lng/h;

    if-eqz v7, :cond_5c

    invoke-static {}, Log/b0;->d()V

    sget-object v10, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v10, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v10, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object v10, v4

    :goto_4d
    iget-object v10, v10, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v10, :cond_57

    invoke-virtual {v10}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v10

    if-nez v10, :cond_59

    :cond_57
    iget-object v10, v6, Lng/e;->f:Lng/c;

    :cond_59
    invoke-static {v6, v10, v1}, Lah/d1;->d(Lng/e;Lng/c;Lng/h;)V

    :cond_5c
    sget-object v6, Lag/g0;->c:Lcc/n;

    if-nez v7, :cond_6a

    iget-object v6, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v6, :cond_65

    goto :goto_66

    :cond_65
    move-object v6, v4

    :goto_66
    iget v6, v6, Lnh/u;->j:I

    if-ne v6, v5, :cond_d4

    :cond_6a
    iget-wide v10, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->g:J

    if-eqz v1, :cond_87

    cmp-long v6, v10, v8

    if-nez v6, :cond_87

    iget-object v6, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v6, :cond_77

    goto :goto_78

    :cond_77
    move-object v6, v4

    :goto_78
    iget v6, v6, Lnh/u;->g:I

    and-int/2addr v6, v5

    if-ne v6, v5, :cond_7e

    goto :goto_87

    :cond_7e
    new-instance v5, Lstudio/scillarium/ottnavigator/e;

    invoke-direct {v5, v1, v3}, Lstudio/scillarium/ottnavigator/e;-><init>(Lng/h;Log/i0;)V

    invoke-static {v0, v5}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_d4

    :cond_87
    :goto_87
    iget-wide v5, p0, Lstudio/scillarium/ottnavigator/PlayerActivity$c;->h:J

    cmp-long v1, v5, v8

    if-lez v1, :cond_d4

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v1, Ljg/k0;

    invoke-direct {v1, v3, v10, v11}, Ljg/k0;-><init>(Log/i0;J)V

    cmp-long v3, v5, v8

    if-gtz v3, :cond_ab

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_d4

    :cond_ab
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v1, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_d4

    :cond_b7
    if-eqz v7, :cond_d4

    invoke-static {}, Log/b0;->g()V

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_c3

    goto :goto_c4

    :cond_c3
    move-object v1, v4

    :goto_c4
    iget-object v1, v1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_ce

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v1

    if-nez v1, :cond_d0

    :cond_ce
    iget-object v1, v6, Lng/e;->f:Lng/c;

    :cond_d0
    const/4 v3, 0x4

    invoke-static {v3, v1, v6}, Lah/d1;->e(ILng/c;Lng/e;)V

    :cond_d4
    :goto_d4
    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v1, :cond_db

    goto :goto_dc

    :cond_db
    move-object v1, v4

    :goto_dc
    const-wide v5, 0xc4b00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v3, Lvh/e0;

    const-wide/16 v5, -0x1

    invoke-direct {v3, v1, v5, v6}, Lvh/e0;-><init>(Lnh/u;J)V

    invoke-static {v0, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0xc8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-object v3, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_101

    goto :goto_102

    :cond_101
    move-object v3, v4

    :goto_102
    if-eqz v3, :cond_109

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_109
    new-instance v3, Ljg/l0;

    invoke-direct {v3, v4, v2, v7}, Ljg/l0;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/PlayerActivity;Z)V

    cmp-long v2, v0, v8

    if-gtz v2, :cond_11e

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_129

    :cond_11e
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_129
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.g0 (jg.g0)
.class public final synthetic Ljg/g0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic b:Lng/h;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/g0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p2, p0, Ljg/g0;->b:Lng/h;

    iput-wide p3, p0, Ljg/g0;->c:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    iget-object v1, p0, Ljg/g0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    goto :goto_12

    :cond_11
    move-object v2, v3

    :goto_12
    iget-object v2, v2, Lnh/u;->b:Lng/e;

    iget-object v4, p0, Ljg/g0;->b:Lng/h;

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v5

    iget-wide v7, p0, Ljg/g0;->c:J

    add-long/2addr v5, v7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v2, v5, v6, v0}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object v0

    if-nez v0, :cond_39

    invoke-virtual {v4}, Lng/h;->u()J

    move-result-wide v4

    add-long/2addr v4, v7

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_31

    goto :goto_32

    :cond_31
    move-object v0, v3

    :goto_32
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-static {v4, v5, v0}, Lah/v0;->o(JLng/e;)Lng/h;

    move-result-object v0

    goto :goto_3f

    :cond_39
    new-instance v2, Lng/h;

    invoke-direct {v2, v0}, Lng/h;-><init>(Lfg/c;)V

    move-object v0, v2

    :goto_3f
    iget-object v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_45

    move-object v4, v2

    goto :goto_46

    :cond_45
    move-object v4, v3

    :goto_46
    iget-object v4, v4, Lnh/u;->b:Lng/e;

    if-eqz v2, :cond_4b

    move-object v3, v2

    :cond_4b
    iget-object v5, v3, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-virtual {v0}, Lng/h;->p()J

    move-result-wide v2

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    sub-long/2addr v2, v6

    const/4 v9, 0x0

    const/16 v10, 0x40

    move-wide v7, v2

    const/4 v2, 0x1

    const/4 v6, 0x1

    move-object v3, v0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class jg.h0 (jg.h0)
.class public final synthetic Ljg/h0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/PlayerActivity;

.field public final synthetic b:Lng/h;

.field public final synthetic c:J


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/PlayerActivity;Lng/h;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/h0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iput-object p2, p0, Ljg/h0;->b:Lng/h;

    iput-wide p3, p0, Ljg/h0;->c:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    sget v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->O:I

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->f:Lah/v0;

    iget-object v1, p0, Ljg/h0;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    goto :goto_12

    :cond_11
    move-object v2, v3

    :goto_12
    iget-object v2, v2, Lnh/u;->b:Lng/e;

    iget-object v4, p0, Ljg/h0;->b:Lng/h;

    invoke-virtual {v4}, Lng/h;->v()J

    move-result-wide v5

    const/16 v7, 0x3e8

    int-to-long v7, v7

    sub-long/2addr v5, v7

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    invoke-static {v2, v5, v6, v0}, Lah/v0;->g(Lng/e;JZ)Lfg/c;

    move-result-object v0

    if-nez v0, :cond_3b

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v0, :cond_2f

    goto :goto_30

    :cond_2f
    move-object v0, v3

    :goto_30
    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v4}, Lng/h;->v()J

    move-result-wide v5

    invoke-static {v5, v6, v0}, Lvh/h0;->a(JLng/e;)Lng/h;

    move-result-object v0

    goto :goto_41

    :cond_3b
    new-instance v2, Lng/h;

    invoke-direct {v2, v0}, Lng/h;-><init>(Lfg/c;)V

    move-object v0, v2

    :goto_41
    iget-object v2, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v2, :cond_47

    move-object v5, v2

    goto :goto_48

    :cond_47
    move-object v5, v3

    :goto_48
    iget-object v5, v5, Lnh/u;->b:Lng/e;

    if-eqz v2, :cond_4d

    move-object v3, v2

    :cond_4d
    iget-object v2, v3, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    invoke-virtual {v4}, Lng/h;->p()J

    move-result-wide v3

    iget-wide v6, p0, Ljg/h0;->c:J

    sub-long/2addr v6, v3

    const/4 v9, 0x0

    const/16 v10, 0x40

    move-object v4, v5

    move-object v5, v2

    const/4 v2, 0x1

    move-wide v7, v6

    const/4 v6, 0x1

    move-object v3, v0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class rh.i (rh.i)
.class public final synthetic Lrh/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic a:Landroid/view/GestureDetector;


# direct methods
.method public synthetic constructor <init>(Landroid/view/GestureDetector;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/i;->a:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    sget p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->u:I

    iget-object p1, p0, Lrh/i;->a:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

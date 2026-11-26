###### Class pg.m (pg.m)
.class public final Lpg/m;
.super Log/i0;


# instance fields
.field public A:Lcom/google/android/exoplayer2/ui/d;

.field public B:Ljava/lang/Long;

.field public C:Lpg/m$a;

.field public r:Lc5/n1;

.field public s:Lpg/d;

.field public t:Lpg/c;

.field public u:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public v:Z

.field public w:Ljava/lang/Boolean;

.field public final x:Lcom/google/android/exoplayer2/ui/SubtitleView;

.field public y:Landroid/support/v4/media/session/MediaSessionCompat;

.field public z:Lj5/a;


# direct methods
.method public constructor <init>(Lnh/u;)V
    .registers 7

    iget-object v0, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnh/u$b;

    iget-object v0, v0, Lnh/u$b;->b:Landroid/widget/FrameLayout;

    iget-object v1, p1, Lnh/u;->z:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnh/u$b;

    invoke-virtual {v2}, Lnh/u$b;->b()Landroid/view/SurfaceView;

    move-result-object v2

    invoke-direct {p0, p1, v0, v2}, Log/i0;-><init>(Lnh/u;Landroid/widget/FrameLayout;Landroid/view/SurfaceView;)V

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    iget-object v0, p1, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {p1}, Lnh/u$b;->c()V

    iget-object v2, p1, Lnh/u$b;->g:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const/16 v3, 0x8

    if-eqz v2, :cond_2d

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_2d
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p1, Lnh/u$b;->h:Lcom/google/android/exoplayer/text/SubtitleLayout;

    if-eqz p1, :cond_3c

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_3c
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnh/u$b;

    iget-object p1, p1, Lnh/u$b;->e:Lcom/google/android/exoplayer2/ui/SubtitleView;

    iput-object p1, p0, Lpg/m;->x:Lcom/google/android/exoplayer2/ui/SubtitleView;

    new-instance p1, Lpg/m$a;

    const/4 v0, 0x3

    invoke-direct {p1, v2, v0}, Lpg/m$a;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lpg/m;->C:Lpg/m$a;

    return-void
.end method


# virtual methods
.method public final A(J)V
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lc5/e;->s(J)V

    :cond_7
    return-void
.end method

.method public final B(Ljava/lang/String;)V
    .registers 13

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/m;->B:Ljava/lang/Long;

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_b
    sget-object v0, Lpg/p;->a:Lcc/n;

    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v2, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v0, Lnh/u;->b:Lng/e;

    const/4 v8, 0x0

    const/16 v10, 0x70

    const-string v4, "?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v9, p0

    move-object v3, p1

    invoke-static/range {v2 .. v10}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object p1

    iget-object v2, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v2, :cond_27

    invoke-virtual {v2, v1}, Lc5/n1;->m(Z)V

    :cond_27
    invoke-virtual {p0, p1}, Lpg/m;->L(Lg6/a;)V

    invoke-virtual {v0}, Lnh/u;->e()Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_3f

    invoke-virtual {v0, p1}, Lc5/n1;->b0(Lg6/q;)V

    goto :goto_3f

    :cond_38
    iget-object v0, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_3f

    invoke-virtual {v0, p1}, Lc5/n1;->a0(Lg6/q;)V

    :cond_3f
    :goto_3f
    iget-object p1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_46

    invoke-virtual {p1}, Lc5/n1;->j()V

    :cond_46
    iget-object p1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_4e

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lc5/n1;->m(Z)V

    :cond_4e
    return-void
.end method

.method public final E(II)V
    .registers 13

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    iget-object v1, p0, Lpg/m;->s:Lpg/d;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2b

    iget-object v1, v1, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    if-nez v1, :cond_d

    goto :goto_2b

    :cond_d
    iget v4, v1, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v4, :cond_2b

    iget-object v6, v1, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v6, v6, v5

    iget v7, v6, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-eqz v7, :cond_28

    if-eqz v0, :cond_28

    invoke-virtual {v0, v5}, Lc5/n1;->V(I)I

    move-result v7

    if-ne v7, p1, :cond_28

    new-instance v3, Lpg/e$c;

    invoke-direct {v3, v6}, Lpg/e$c;-><init>(Lcom/google/android/exoplayer2/source/TrackGroupArray;)V

    goto :goto_2b

    :cond_28
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_2b
    :goto_2b
    if-nez v3, :cond_2e

    goto :goto_87

    :cond_2e
    iget-object v0, v3, Lpg/e$c;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v1, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    const/4 v3, 0x0

    :goto_33
    if-ge v3, v1, :cond_87

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v4, v4, v3

    iget v4, v4, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-eqz v4, :cond_84

    const/4 v5, 0x0

    :goto_3e
    if-ge v5, v4, :cond_84

    mul-int/lit8 v6, v3, 0x64

    add-int/2addr v6, v5

    if-ne v6, p2, :cond_81

    iget-object v6, p0, Lpg/m;->s:Lpg/d;

    if-eqz v6, :cond_81

    iget-object v7, v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;

    invoke-direct {v8, v7}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    iget-object v7, v8, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->H:Landroid/util/SparseArray;

    invoke-virtual {v7, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    if-eqz v9, :cond_6d

    invoke-interface {v9}, Ljava/util/Map;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6a

    goto :goto_6d

    :cond_6a
    invoke-virtual {v7, p1}, Landroid/util/SparseArray;->remove(I)V

    :cond_6d
    :goto_6d
    new-instance v7, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    filled-new-array {v5}, [I

    move-result-object v9

    invoke-direct {v7, v3, v9}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;-><init>(I[I)V

    invoke-virtual {v8, p1, v0, v7}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->d(ILcom/google/android/exoplayer2/source/TrackGroupArray;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;)V

    new-instance v7, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-direct {v7, v8}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;)V

    invoke-virtual {v6, v7}, Lpg/d;->j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    :cond_81
    add-int/lit8 v5, v5, 0x1

    goto :goto_3e

    :cond_84
    add-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_87
    :goto_87
    return-void
.end method

.method public final F(J)V
    .registers 10

    iget-object v0, p0, Lpg/m;->t:Lpg/c;

    if-eqz v0, :cond_f

    const-wide/16 v3, -0x1388

    const-wide/16 v5, 0x1388

    move-wide v1, p1

    invoke-static/range {v1 .. v6}, Luc/j;->r(JJJ)J

    move-result-wide p1

    iput-wide p1, v0, Lpg/c;->b:J

    :cond_f
    return-void
.end method

.method public final G(D)V
    .registers 5

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_d

    new-instance v1, Lc5/f1;

    double-to-float p1, p1

    invoke-direct {v1, p1}, Lc5/f1;-><init>(F)V

    invoke-virtual {v0, v1}, Lc5/n1;->setPlaybackParameters(Lc5/f1;)V

    :cond_d
    return-void
.end method

.method public final H()V
    .registers 3

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->D(Z)V

    :cond_8
    return-void
.end method

.method public final I()Lqg/a;
    .registers 19

    move-object/from16 v0, p0

    iget-object v1, v0, Lpg/m;->r:Lc5/n1;

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    iget-object v3, v1, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    goto :goto_b

    :cond_a
    move-object v3, v2

    :goto_b
    if-eqz v1, :cond_10

    iget-object v1, v1, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    goto :goto_11

    :cond_10
    move-object v1, v2

    :goto_11
    if-nez v3, :cond_15

    move-object v8, v2

    goto :goto_27

    :cond_15
    iget v4, v3, Lcom/google/android/exoplayer2/Format;->q:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v3, Lcom/google/android/exoplayer2/Format;->r:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v6, Lcc/j;

    invoke-direct {v6, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v8, v6

    :goto_27
    iget-object v4, v0, Lpg/m;->r:Lc5/n1;

    if-eqz v4, :cond_37

    iget-object v4, v4, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    if-eqz v4, :cond_37

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->y:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move-object v11, v4

    goto :goto_38

    :cond_37
    move-object v11, v2

    :goto_38
    if-eqz v3, :cond_4d

    iget v4, v3, Lcom/google/android/exoplayer2/Format;->h:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lez v5, :cond_47

    goto :goto_48

    :cond_47
    move-object v4, v2

    :goto_48
    if-nez v4, :cond_4b

    goto :goto_4d

    :cond_4b
    :goto_4b
    move-object v9, v4

    goto :goto_52

    :cond_4d
    :goto_4d
    sget-object v4, Lpg/p;->a:Lcc/n;

    sget-object v4, Lpg/p;->d:Ljava/lang/Integer;

    goto :goto_4b

    :goto_52
    if-eqz v3, :cond_5d

    iget v4, v3, Lcom/google/android/exoplayer2/Format;->s:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    :goto_5b
    move-object v10, v4

    goto :goto_71

    :cond_5d
    sget-object v4, Lpg/p;->a:Lcc/n;

    sget-wide v4, Lpg/p;->c:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    const-wide/high16 v12, 0x4038000000000000L    # 24.0

    cmpl-double v7, v5, v12

    if-ltz v7, :cond_70

    goto :goto_5b

    :cond_70
    move-object v10, v2

    :goto_71
    iget-object v4, v0, Log/i0;->a:Lnh/u;

    iget v5, v4, Lnh/u;->w:I

    iget v6, v4, Lnh/u;->v:I

    iget v4, v4, Lnh/u;->u:I

    if-eqz v3, :cond_86

    iget-object v3, v3, Lcom/google/android/exoplayer2/Format;->x:Lcom/google/android/exoplayer2/video/ColorInfo;

    if-eqz v3, :cond_86

    iget v3, v3, Lcom/google/android/exoplayer2/video/ColorInfo;->c:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_87

    :cond_86
    move-object v3, v2

    :goto_87
    const/4 v7, 0x3

    if-nez v3, :cond_8b

    goto :goto_95

    :cond_8b
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ne v12, v7, :cond_95

    const-string v3, "SDR"

    :goto_93
    move-object v15, v3

    goto :goto_b0

    :cond_95
    :goto_95
    if-nez v3, :cond_98

    goto :goto_a2

    :cond_98
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const/4 v13, 0x6

    if-ne v12, v13, :cond_a2

    const-string v3, "HDR"

    goto :goto_93

    :cond_a2
    :goto_a2
    if-nez v3, :cond_a5

    goto :goto_af

    :cond_a5
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v12, 0x7

    if-ne v3, v12, :cond_af

    const-string v3, "HGL"

    goto :goto_93

    :cond_af
    :goto_af
    move-object v15, v2

    :goto_b0
    if-eqz v1, :cond_b9

    iget v1, v1, Lcom/google/android/exoplayer2/Format;->A:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_ba

    :cond_b9
    move-object v1, v2

    :goto_ba
    if-nez v1, :cond_bd

    goto :goto_c8

    :cond_bd
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v7, :cond_c8

    const-string v1, "pcm8"

    :goto_c5
    move-object/from16 v16, v1

    goto :goto_e4

    :cond_c8
    :goto_c8
    if-nez v1, :cond_cb

    goto :goto_d5

    :cond_cb
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v7, 0x2

    if-ne v3, v7, :cond_d5

    const-string v1, "pcm16"

    goto :goto_c5

    :cond_d5
    :goto_d5
    if-nez v1, :cond_d8

    goto :goto_e2

    :cond_d8
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_e2

    const-string v1, "pcmf"

    goto :goto_c5

    :cond_e2
    :goto_e2
    move-object/from16 v16, v2

    :goto_e4
    iget-object v1, v0, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->y:Log/i0$b;

    if-eqz v1, :cond_f0

    iget-wide v1, v1, Log/i0$b;->a:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    :cond_f0
    move-object/from16 v17, v2

    new-instance v7, Lqg/a;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-direct/range {v7 .. v17}, Lqg/a;-><init>(Lcc/j;Ljava/lang/Integer;Ljava/lang/Double;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;)V

    return-object v7
.end method

.method public final J()V
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget v1, v0, Lc5/n1;->D:F

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_12

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lc5/n1;->g0(F)V

    return-void

    :cond_12
    invoke-virtual {v0, v2}, Lc5/n1;->g0(F)V

    return-void
.end method

.method public final K(Lnh/u;)Z
    .registers 7

    iget-object v0, p1, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v1, v0, Lah/m1;->k:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-boolean v2, p0, Lpg/m;->v:Z

    const/4 v3, 0x0

    if-eq v1, v2, :cond_14

    goto :goto_5f

    :cond_14
    const-string v1, "tun"

    iget-object v0, v0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    :goto_26
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v1, v2

    :goto_2f
    const/4 v0, 0x1

    if-eqz v1, :cond_40

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_3a

    const/4 v1, 0x1

    goto :goto_3b

    :cond_3a
    const/4 v1, 0x0

    :goto_3b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    goto :goto_41

    :cond_40
    move-object v1, v2

    :goto_41
    iget-object v4, p0, Lpg/m;->w:Ljava/lang/Boolean;

    invoke-static {v1, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_5f

    :cond_4a
    iget-object v1, p1, Lnh/u;->b:Lng/e;

    const-string v4, "at"

    invoke-virtual {v1, v4}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_55

    goto :goto_5f

    :cond_55
    iget-object p1, p1, Lnh/u;->b:Lng/e;

    const-string v1, "vt"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_60

    :goto_5f
    return v3

    :cond_60
    iput-object v2, p0, Lpg/m;->B:Ljava/lang/Long;

    sget-object p1, Lpg/p;->a:Lcc/n;

    const-wide/16 v1, 0x0

    sput-wide v1, Lpg/p;->c:D

    return v0
.end method

.method public final L(Lg6/a;)V
    .registers 4

    new-instance v0, Lpg/m$a;

    instance-of v1, p1, Lcom/google/android/exoplayer2/source/hls/HlsMediaSource;

    if-eqz v1, :cond_9

    const-string p1, "hls"

    goto :goto_18

    :cond_9
    instance-of v1, p1, Lg6/x;

    if-eqz v1, :cond_10

    const-string p1, "ts"

    goto :goto_18

    :cond_10
    instance-of p1, p1, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    if-eqz p1, :cond_17

    const-string p1, "mpd"

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    const/4 v1, 0x2

    invoke-direct {v0, p1, v1}, Lpg/m$a;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lpg/m;->C:Lpg/m$a;

    return-void
.end method

.method public final M(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p2, :cond_1a

    sget-object v1, Lkg/g3;->X1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_1a

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, p0, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v2, 0x0

    invoke-static {v1, p2, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_1a
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Lc5/n1;->D(Z)V

    sget-object p2, Lah/e2;->a:Lah/e2;

    new-instance v1, Lag/i;

    const/4 v2, 0x6

    invoke-direct {v1, p0, p1, v0, v2}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p2, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final b()V
    .registers 13

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_6

    goto/16 :goto_14a

    :cond_6
    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, p0, Lpg/m;->x:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-static {v0, v1}, Lsg/a;->a(Landroid/app/Activity;Lcom/google/android/exoplayer2/ui/SubtitleView;)V

    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->b:Lng/e;

    invoke-virtual {v0}, Lng/e;->q()Lah/m1;

    move-result-object v0

    iget-object v1, v0, Lah/m1;->k:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lpg/m;->v:Z

    const-string v1, "tun"

    iget-object v2, v0, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_34

    :cond_33
    const/4 v1, 0x0

    :goto_34
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v1, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v3, v4

    :goto_3d
    const/4 v1, 0x1

    if-eqz v3, :cond_4e

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v1, :cond_48

    const/4 v3, 0x1

    goto :goto_49

    :cond_48
    const/4 v3, 0x0

    :goto_49
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_4f

    :cond_4e
    move-object v3, v4

    :goto_4f
    iput-object v3, p0, Lpg/m;->w:Ljava/lang/Boolean;

    sget-object v3, Lpg/p;->a:Lcc/n;

    const-wide/16 v5, 0x0

    sput-wide v5, Lpg/p;->c:D

    iget-object v0, v0, Lah/m1;->c:Ljava/lang/Integer;

    if-eqz v0, :cond_5c

    goto :goto_60

    :cond_5c
    iget-boolean v0, p0, Lpg/m;->v:Z

    if-eqz v0, :cond_62

    :goto_60
    const/4 v9, 0x1

    goto :goto_63

    :cond_62
    const/4 v9, 0x0

    :goto_63
    iget-object v0, p0, Log/i0;->a:Lnh/u;

    iget-object v5, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v6, v0, Lnh/u;->b:Lng/e;

    const/4 v8, 0x0

    const/16 v10, 0x1c

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lpg/e;->a(Landroid/content/Context;Lng/e;ZLjava/lang/String;ZI)Lpg/e$a;

    move-result-object v0

    iget-object v3, v0, Lpg/e$a;->a:Lc5/n1;

    iput-object v3, p0, Lpg/m;->r:Lc5/n1;

    iget-object v5, v0, Lpg/e$a;->b:Lpg/d;

    iput-object v5, p0, Lpg/m;->s:Lpg/d;

    iget-object v0, v0, Lpg/e$a;->c:Lpg/c;

    iput-object v0, p0, Lpg/m;->t:Lpg/c;

    new-instance v0, Lpg/m$b;

    invoke-direct {v0, p0, v3}, Lpg/m$b;-><init>(Lpg/m;Lc5/n1;)V

    iget-object v5, v3, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v5, v0}, Lc5/i0;->T(Lc5/g1$b;)V

    new-instance v0, Lpg/m$c;

    invoke-direct {v0, p0}, Lpg/m$c;-><init>(Lpg/m;)V

    invoke-virtual {v3, v0}, Lc5/n1;->d(Lc5/g1$d;)V

    iget-object v0, p0, Log/i0;->d:Landroid/view/SurfaceHolder;

    invoke-virtual {v3, v0}, Lc5/n1;->e0(Landroid/view/SurfaceHolder;)V

    sget-object v0, Lkg/g3;->y1:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_14a

    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v5, p0, Log/i0;->a:Lnh/u;

    iget-object v6, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v6, v7, v4, v4}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;Landroid/app/PendingIntent;)V

    new-instance v6, Lj5/a;

    invoke-direct {v6, v0}, Lj5/a;-><init>(Landroid/support/v4/media/session/MediaSessionCompat;)V

    iget-wide v7, v6, Lj5/a;->k:J

    const-wide/16 v9, 0x5

    cmp-long v11, v7, v9

    if-eqz v11, :cond_c1

    iput-wide v9, v6, Lj5/a;->k:J

    invoke-virtual {v6}, Lj5/a;->c()V

    :cond_c1
    new-instance v7, Lc5/u;

    invoke-direct {v7, p0}, Lc5/u;-><init>(Ljava/lang/Object;)V

    iget-object v8, v6, Lj5/a;->i:Lj5/a$e;

    if-eq v8, v7, :cond_cf

    iput-object v7, v6, Lj5/a;->i:Lj5/a$e;

    invoke-virtual {v6}, Lj5/a;->b()V

    :cond_cf
    iput-object v0, p0, Lpg/m;->y:Landroid/support/v4/media/session/MediaSessionCompat;

    iput-object v6, p0, Lpg/m;->z:Lj5/a;

    sget-object v6, Lkg/g3;->z1:Lkg/g3;

    invoke-virtual {v6, v1}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_14a

    iget-object v1, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lpg/n;

    invoke-direct {v7, p0}, Lpg/n;-><init>(Lpg/m;)V

    invoke-static {v1, v6}, Ld7/v;->a(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v8, Lcom/google/android/exoplayer2/ui/d;

    invoke-direct {v8, v1, v6, v7}, Lcom/google/android/exoplayer2/ui/d;-><init>(Landroid/content/Context;Ljava/lang/String;Lpg/n;)V

    new-instance v1, Lc5/h;

    invoke-direct {v1, v2}, Lc5/h;-><init>(I)V

    iget-object v6, v8, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    if-eq v6, v1, :cond_100

    iput-object v1, v8, Lcom/google/android/exoplayer2/ui/d;->q:Lc5/h;

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/ui/d;->b()V

    :cond_100
    iget-object v1, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->logo:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v1, :cond_113

    move-object v4, v5

    :cond_113
    if-eqz v4, :cond_122

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget v4, v8, Lcom/google/android/exoplayer2/ui/d;->B:I

    if-eq v4, v1, :cond_122

    iput v1, v8, Lcom/google/android/exoplayer2/ui/d;->B:I

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/ui/d;->b()V

    :cond_122
    iget-boolean v1, v8, Lcom/google/android/exoplayer2/ui/d;->u:Z

    if-eqz v1, :cond_12b

    iput-boolean v2, v8, Lcom/google/android/exoplayer2/ui/d;->u:Z

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/ui/d;->b()V

    :cond_12b
    iget-boolean v1, v8, Lcom/google/android/exoplayer2/ui/d;->v:Z

    if-eqz v1, :cond_134

    iput-boolean v2, v8, Lcom/google/android/exoplayer2/ui/d;->v:Z

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/ui/d;->b()V

    :cond_134
    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat;->a:Landroid/support/v4/media/session/MediaSessionCompat$c;

    iget-object v0, v0, Landroid/support/v4/media/session/MediaSessionCompat$c;->b:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    iget-object v1, v8, Lcom/google/android/exoplayer2/ui/d;->t:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    invoke-static {v1, v0}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_145

    iput-object v0, v8, Lcom/google/android/exoplayer2/ui/d;->t:Landroid/support/v4/media/session/MediaSessionCompat$Token;

    invoke-virtual {v8}, Lcom/google/android/exoplayer2/ui/d;->b()V

    :cond_145
    invoke-virtual {v8, v3}, Lcom/google/android/exoplayer2/ui/d;->c(Lc5/n1;)V

    iput-object v8, p0, Lpg/m;->A:Lcom/google/android/exoplayer2/ui/d;

    :cond_14a
    :goto_14a
    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_34

    iget-object v0, p0, Lpg/m;->A:Lcom/google/android/exoplayer2/ui/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/ui/d;->c(Lc5/n1;)V

    :cond_c
    iget-object v0, p0, Lpg/m;->y:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0, v2}, Landroid/support/v4/media/session/MediaSessionCompat;->d(Z)V

    :cond_14
    iget-object v0, p0, Lpg/m;->z:Lj5/a;

    if-eqz v0, :cond_1b

    invoke-virtual {v0, v1}, Lj5/a;->d(Lc5/g1;)V

    :cond_1b
    iget-object v0, p0, Lpg/m;->y:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->c()V

    :cond_22
    iput-object v1, p0, Lpg/m;->s:Lpg/d;

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_2b

    invoke-virtual {v0, v2}, Lc5/n1;->D(Z)V

    :cond_2b
    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_32

    invoke-virtual {v0}, Lc5/n1;->X()V

    :cond_32
    iput-object v1, p0, Lpg/m;->r:Lc5/n1;

    :cond_34
    return-void
.end method

.method public final d()J
    .registers 3

    iget-object v0, p0, Lpg/m;->t:Lpg/c;

    if-eqz v0, :cond_7

    iget-wide v0, v0, Lpg/c;->b:J

    return-wide v0

    :cond_7
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final e()I
    .registers 10

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lc5/n1;->K()J

    move-result-wide v2

    invoke-virtual {v0}, Lc5/n1;->getDuration()J

    move-result-wide v4

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v6

    if-eqz v0, :cond_2f

    cmp-long v0, v4, v6

    if-nez v0, :cond_1b

    goto :goto_2f

    :cond_1b
    const-wide/16 v6, 0x0

    const/16 v0, 0x64

    cmp-long v8, v4, v6

    if-nez v8, :cond_24

    return v0

    :cond_24
    const-wide/16 v6, 0x64

    mul-long v2, v2, v6

    div-long/2addr v2, v4

    long-to-int v3, v2

    invoke-static {v3, v1, v0}, Ld7/j0;->k(III)I

    move-result v0

    return v0

    :cond_2f
    :goto_2f
    return v1
.end method

.method public final f()J
    .registers 11

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lc5/n1;->getCurrentPosition()J

    move-result-wide v3

    goto :goto_c

    :cond_b
    move-wide v3, v1

    :goto_c
    iget-object v0, p0, Lpg/m;->B:Ljava/lang/Long;

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Log/i0;->j()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lpg/m;->B:Ljava/lang/Long;

    :cond_1c
    iget-object v0, p0, Lpg/m;->B:Ljava/lang/Long;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    goto :goto_26

    :cond_25
    move-wide v5, v1

    :goto_26
    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lc5/n1;->t()Lc5/q1;

    move-result-object v0

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    :goto_30
    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v7

    if-nez v7, :cond_62

    invoke-virtual {v0}, Lc5/q1;->h()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_62

    new-instance v7, Lc5/q1$b;

    invoke-direct {v7}, Lc5/q1$b;-><init>()V

    iget-object v8, p0, Lpg/m;->r:Lc5/n1;

    const/4 v9, 0x0

    if-eqz v8, :cond_4e

    invoke-virtual {v8}, Lc5/n1;->F()I

    move-result v8

    goto :goto_4f

    :cond_4e
    const/4 v8, 0x0

    :goto_4f
    invoke-virtual {v0, v8, v7, v9}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v0

    iget-wide v7, v0, Lc5/q1$b;->e:J

    invoke-static {v7, v8}, Lc5/f;->c(J)J

    move-result-wide v7

    cmp-long v0, v7, v1

    if-eqz v0, :cond_62

    sget-object v0, Lag/g0;->c:Lcc/n;

    sub-long/2addr v3, v7

    sub-long/2addr v3, v5

    return-wide v3

    :cond_62
    sub-long/2addr v3, v5

    return-wide v3
.end method

.method public final g()D
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lc5/n1;->s:Lcom/google/android/exoplayer2/Format;

    if-eqz v0, :cond_22

    iget v0, v0, Lcom/google/android/exoplayer2/Format;->s:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    float-to-double v0, v0

    return-wide v0

    :cond_22
    sget-object v0, Lpg/p;->a:Lcc/n;

    sget-wide v0, Lpg/p;->c:D

    return-wide v0
.end method

.method public final h()J
    .registers 3

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Lc5/n1;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public final i()Log/i0$b;
    .registers 6

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-nez v0, :cond_5

    goto :goto_35

    :cond_5
    invoke-virtual {v0}, Lc5/n1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_35

    :cond_10
    new-instance v2, Lc5/q1$c;

    invoke-direct {v2}, Lc5/q1$c;-><init>()V

    invoke-virtual {v0}, Lc5/n1;->h()I

    move-result v0

    invoke-virtual {v1, v0, v2}, Lc5/q1;->n(ILc5/q1$c;)V

    iget-boolean v0, v2, Lc5/q1$c;->h:Z

    if-nez v0, :cond_21

    goto :goto_35

    :cond_21
    iget-wide v0, v2, Lc5/q1$c;->n:J

    invoke-static {v0, v1}, Lc5/f;->c(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2e

    goto :goto_35

    :cond_2e
    const-wide/32 v2, 0x493e0

    cmp-long v4, v0, v2

    if-gez v4, :cond_37

    :goto_35
    const/4 v0, 0x0

    return-object v0

    :cond_37
    new-instance v2, Log/i0$b;

    invoke-direct {v2, v0, v1}, Log/i0$b;-><init>(J)V

    return-object v2
.end method

.method public final k()D
    .registers 3

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lc5/n1;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v0, v0, Lc5/f1;->a:F

    float-to-double v0, v0

    return-wide v0

    :cond_e
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method public final l(I)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lqg/d;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    iget-object v1, p0, Lpg/m;->s:Lpg/d;

    invoke-static {v0, v1, p1}, Lpg/e;->b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final m()Log/i0$c;
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lc5/n1;->k()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    if-nez v0, :cond_11

    goto :goto_1b

    :cond_11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1b

    sget-object v0, Log/i0$c;->c:Log/i0$c;

    return-object v0

    :cond_1b
    :goto_1b
    if-nez v0, :cond_1e

    goto :goto_28

    :cond_1e
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_28

    sget-object v0, Log/i0$c;->b:Log/i0$c;

    return-object v0

    :cond_28
    :goto_28
    if-nez v0, :cond_2b

    goto :goto_35

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_35

    sget-object v0, Log/i0$c;->d:Log/i0$c;

    return-object v0

    :cond_35
    :goto_35
    sget-object v1, Log/i0$c;->a:Log/i0$c;

    if-nez v0, :cond_3a

    return-object v1

    :cond_3a
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    return-object v1
.end method

.method public final n()Z
    .registers 2

    iget-object v0, p0, Lpg/m;->t:Lpg/c;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final p()Z
    .registers 5

    iget-object v0, p0, Lpg/m;->t:Lpg/c;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    goto :goto_1c

    :cond_6
    iget-object v0, p0, Lpg/m;->w:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_1a

    :cond_11
    sget-object v0, Lkg/g3;->p0:Lkg/g3;

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-ne v0, v1, :cond_1c

    :goto_1a
    const/4 v0, 0x0

    return v0

    :cond_1c
    :goto_1c
    return v1
.end method

.method public final q()Z
    .registers 3

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lc5/n1;->B()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    return v1
.end method

.method public final r()Z
    .registers 2

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final s()V
    .registers 4

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_19

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lc5/n1;->g0(F)V

    :cond_19
    return-void
.end method

.method public final t()V
    .registers 1

    return-void
.end method

.method public final v()V
    .registers 3

    iget-object v0, p0, Lpg/m;->s:Lpg/d;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    if-eqz v0, :cond_22

    new-instance v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->C:Z

    new-instance v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-direct {v0, v1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;)V

    iget-object v1, p0, Lpg/m;->s:Lpg/d;

    if-eqz v1, :cond_22

    invoke-virtual {v1, v0}, Lpg/d;->j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    :cond_22
    return-void
.end method

.method public final w(Z)V
    .registers 4

    const/4 v0, 0x1

    if-nez p1, :cond_e

    iget-object v1, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lc5/e;->isPlaying()Z

    move-result v1

    if-ne v1, v0, :cond_e

    goto :goto_28

    :cond_e
    invoke-super {p0, p1}, Log/i0;->w(Z)V

    iget-object p1, p0, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_18

    invoke-virtual {p1, v0}, Lc5/n1;->m(Z)V

    :cond_18
    iget-object p1, p0, Lpg/m;->z:Lj5/a;

    if-eqz p1, :cond_21

    iget-object v1, p0, Lpg/m;->r:Lc5/n1;

    invoke-virtual {p1, v1}, Lj5/a;->d(Lc5/g1;)V

    :cond_21
    iget-object p1, p0, Lpg/m;->y:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz p1, :cond_28

    invoke-virtual {p1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->d(Z)V

    :cond_28
    :goto_28
    return-void
.end method

.method public final y(Ljava/lang/String;)Z
    .registers 13

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/m;->B:Ljava/lang/Long;

    sget-object v1, Lpg/p;->a:Lcc/n;

    iget-object v1, p0, Log/i0;->a:Lnh/u;

    iget-object v2, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v5, v1, Lnh/u;->b:Lng/e;

    const/4 v8, 0x0

    const/16 v10, 0x70

    const-string v4, "?"

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v9, p0

    move-object v3, p1

    invoke-static/range {v2 .. v10}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object p1

    iget-object v1, v9, Lpg/m;->r:Lc5/n1;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    invoke-virtual {v1, v2}, Lc5/n1;->D(Z)V

    :cond_20
    iget-object v1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v1, :cond_27

    invoke-virtual {v1, v2}, Lc5/n1;->m(Z)V

    :cond_27
    invoke-virtual {p0, p1}, Lpg/m;->L(Lg6/a;)V

    iget-object v1, v9, Log/i0;->a:Lnh/u;

    invoke-virtual {v1}, Lnh/u;->e()Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v1, :cond_41

    invoke-virtual {v1, p1}, Lc5/n1;->b0(Lg6/q;)V

    goto :goto_41

    :cond_3a
    iget-object v1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz v1, :cond_41

    invoke-virtual {v1, p1}, Lc5/n1;->a0(Lg6/q;)V

    :cond_41
    :goto_41
    iget-object p1, v9, Lpg/m;->s:Lpg/d;

    invoke-static {p1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    move-object v0, p1

    :cond_4a
    if-nez v0, :cond_4d

    goto :goto_b4

    :cond_4d
    iget-object p1, v9, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    const-string v1, "bl-vt"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9c

    invoke-static {p1}, Lag/h0;->x(Ljava/lang/String;)Lcc/j;

    move-result-object p1

    iget-object v1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/Set;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_94

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_78
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_78

    :cond_8e
    invoke-static {v2}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, v0, Lpg/d;->k:Ljava/util/Set;

    :cond_94
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9c

    iput-object v1, v0, Lpg/d;->l:Ljava/util/Set;

    :cond_9c
    iget-object p1, v9, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    const-string v1, "bl-at"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_b4

    invoke-static {p1}, Lag/h0;->w(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b4

    iput-object p1, v0, Lpg/d;->m:Ljava/util/Set;

    :cond_b4
    :goto_b4
    iget-object p1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_bb

    invoke-virtual {p1}, Lc5/n1;->j()V

    :cond_bb
    sget-object p1, Lkg/g3;->s1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_dd

    iget-object p1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_dd

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {p1, v1}, Lc5/n1;->g0(F)V

    :cond_dd
    iget-object p1, v9, Lpg/m;->r:Lc5/n1;

    if-eqz p1, :cond_e4

    invoke-virtual {p1, v0}, Lc5/n1;->m(Z)V

    :cond_e4
    return v0
.end method

.method public final z(Z)V
    .registers 3

    invoke-super {p0, p1}, Log/i0;->z(Z)V

    iget-object v0, p0, Lpg/m;->r:Lc5/n1;

    if-eqz v0, :cond_c

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lc5/n1;->m(Z)V

    :cond_c
    return-void
.end method

###### Class pg.m.a (pg.m$a)
.class public final Lpg/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public final b:Ljava/util/LinkedHashSet;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_5

    const/4 p1, 0x0

    :cond_5
    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    return-void
.end method

###### Class pg.m.b (pg.m$b)
.class public final Lpg/m$b;
.super Lpg/e$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/m;

.field public final synthetic b:Lc5/n1;


# direct methods
.method public constructor <init>(Lpg/m;Lc5/n1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iput-object p2, p0, Lpg/m$b;->b:Lc5/n1;

    return-void
.end method


# virtual methods
.method public final C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 13

    iget-object p2, p0, Lpg/m$b;->a:Lpg/m;

    iget-object v0, p2, Lpg/m;->s:Lpg/d;

    if-nez v0, :cond_8

    goto/16 :goto_75

    :cond_8
    iget-object v1, p2, Lpg/m;->u:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    if-eq p1, v1, :cond_75

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    if-eqz v0, :cond_73

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/trackselection/c$a;->a(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1b

    const/4 v1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    invoke-virtual {v0, v3}, Lcom/google/android/exoplayer2/trackselection/c$a;->a(I)I

    move-result v0

    if-ne v0, v3, :cond_23

    const/4 v2, 0x1

    :cond_23
    if-nez v1, :cond_27

    if-eqz v2, :cond_73

    :cond_27
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p2, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const/4 v3, 0x0

    if-eqz v1, :cond_3e

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130526

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_3f

    :cond_3e
    move-object v1, v3

    :goto_3f
    if-eqz v2, :cond_4f

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v4, 0x7f13004b

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_50

    :cond_4f
    move-object v2, v3

    :goto_50
    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130505

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v2, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const-string v5, "; "

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_73
    iput-object p1, p2, Lpg/m;->u:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    :cond_75
    :goto_75
    return-void
.end method

.method public final S(IZ)V
    .registers 7

    sget-object p2, Lag/g0;->c:Lcc/n;

    const/4 p2, 0x3

    const/4 v0, 0x0

    if-eq p1, p2, :cond_a7

    const/4 p2, 0x4

    if-eq p1, p2, :cond_b

    goto/16 :goto_86

    :cond_b
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Lpg/m;->r:Lc5/n1;

    const/4 p2, 0x0

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Lc5/n1;->t()Lc5/q1;

    move-result-object p1

    goto :goto_18

    :cond_17
    move-object p1, p2

    :goto_18
    const/4 v1, 0x1

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lc5/q1;->p()Z

    move-result v2

    if-nez v2, :cond_28

    invoke-virtual {p1}, Lc5/q1;->h()I

    move-result p1

    if-le p1, v1, :cond_28

    const/4 v0, 0x1

    :cond_28
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->g()Z

    move-result p1

    if-eqz p1, :cond_87

    if-eqz v0, :cond_87

    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz p1, :cond_3f

    move-object p2, p1

    :cond_3f
    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result p1

    if-nez p1, :cond_86

    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    if-eqz p1, :cond_50

    goto :goto_86

    :cond_50
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p2, p1, Log/i0;->a:Lnh/u;

    iget-object p2, p2, Lnh/u;->b:Lng/e;

    iget-object p1, p1, Lpg/m;->r:Lc5/n1;

    const/16 v0, 0x1f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-object v2, p0, Lpg/m$b;->a:Lpg/m;

    new-instance v3, Lpg/m$b$b;

    invoke-direct {v3, v2, p1, p2}, Lpg/m$b$b;-><init>(Lpg/m;Lc5/n1;Lng/e;)V

    const-wide/16 p1, 0x0

    cmp-long v2, v0, p1

    if-gtz v2, :cond_7b

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_7b
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_86
    :goto_86
    return-void

    :cond_87
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->g()Z

    move-result p1

    const-string p2, "ended"

    if-eqz p1, :cond_9d

    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1, p2, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_9d
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    iget-object p1, p1, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1, p2, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_a7
    iget-object p1, p0, Lpg/m$b;->a:Lpg/m;

    invoke-virtual {p1, v0}, Log/i0;->u(Z)V

    return-void
.end method

.method public final a(Ljava/lang/Exception;Ljava/lang/Throwable;)V
    .registers 13

    new-instance v0, Lkg/k1;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p2, p1}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iget-object v0, p0, Lpg/m$b;->a:Lpg/m;

    iget-object v2, v0, Log/i0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object v2, Lag/g0;->c:Lcc/n;

    move-object v2, p1

    :goto_14
    const/4 v3, 0x1

    if-eqz v2, :cond_62

    instance-of v4, v2, Lg6/b;

    if-eqz v4, :cond_5d

    iget-object p1, v0, Log/i0;->a:Lnh/u;

    invoke-virtual {p1}, Lnh/u;->g()Z

    move-result p1

    if-eqz p1, :cond_53

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lpg/m$b$a;

    iget-object v1, p0, Lpg/m$b;->b:Lc5/n1;

    invoke-direct {v0, v1}, Lpg/m$b$a;-><init>(Lc5/n1;)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_47

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_47
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_53
    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const-string p2, "behind live window"

    invoke-virtual {p1, p2, v3}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_5d
    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    goto :goto_14

    :cond_62
    instance-of v2, p1, Lc7/u$c;

    const/4 v4, 0x0

    if-eqz v2, :cond_6b

    move-object v5, p1

    check-cast v5, Lc7/u$c;

    goto :goto_6c

    :cond_6b
    move-object v5, v4

    :goto_6c
    const/4 v6, 0x0

    if-eqz v5, :cond_72

    iget v5, v5, Lc7/u$c;->b:I

    goto :goto_73

    :cond_72
    const/4 v5, 0x0

    :goto_73
    instance-of v7, p2, Ljava/net/ConnectException;

    if-eqz v7, :cond_8c

    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f130199

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_8c
    const-string v7, " "

    if-eqz v2, :cond_cf

    const/16 v8, 0x194

    if-eq v5, v8, :cond_a8

    const/16 v8, 0x195

    if-eq v5, v8, :cond_a8

    const/16 v8, 0x19a

    if-eq v5, v8, :cond_a8

    const/16 v8, 0x1f4

    if-eq v5, v8, :cond_a8

    const/16 v8, 0x1f6

    if-eq v5, v8, :cond_a8

    const/16 v8, 0x1f7

    if-ne v5, v8, :cond_cf

    :cond_a8
    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f13019a

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_cf
    if-eqz v2, :cond_fc

    const/16 v8, 0x190

    if-lt v5, v8, :cond_fc

    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f130198

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_fc
    instance-of v5, p1, Lc5/c1;

    if-eqz v5, :cond_23e

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_23e

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v5, "hls"

    if-eqz v1, :cond_119

    const-string v7, "application/vnd.ms-sstr+xml"

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_119

    const-string v1, "ss"

    goto :goto_14c

    :cond_119
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_12a

    const-string v7, "application/x-rtsp"

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_12a

    const-string v1, "rtsp"

    goto :goto_14c

    :cond_12a
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13a

    const-string v7, "application/x-mpegURL"

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_13a

    move-object v1, v5

    goto :goto_14c

    :cond_13a
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14b

    const-string v7, "application/dash+xml"

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_14b

    const-string v1, "mpd"

    goto :goto_14c

    :cond_14b
    move-object v1, v4

    :goto_14c
    if-eqz v1, :cond_179

    sget-object p2, Lag/g0;->c:Lcc/n;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v2, 0x7f130466

    invoke-virtual {p2, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lpg/m;->M(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_179
    iget-object v1, v0, Log/i0;->m:Ljava/lang/String;

    if-nez v1, :cond_17f

    const/4 v1, 0x0

    goto :goto_183

    :cond_17f
    invoke-virtual {v1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    :goto_183
    const-string v7, "#EXTM3U"

    const-string v8, "ts"

    if-eqz v1, :cond_1bd

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_197

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_197

    const/4 v1, 0x1

    goto :goto_198

    :cond_197
    const/4 v1, 0x0

    :goto_198
    if-eqz v1, :cond_1bd

    iget-object v1, v0, Lpg/m;->C:Lpg/m$a;

    iget-object v1, v1, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    new-instance v9, Lqg/c;

    invoke-direct {v9, v8}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1bd

    iget-object p1, v0, Lpg/m;->C:Lpg/m$a;

    iget-object p2, p1, Lpg/m$a;->a:Ljava/lang/String;

    if-eqz p2, :cond_1b9

    iget-object p1, p1, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    new-instance v1, Lqg/c;

    invoke-direct {v1, p2}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1b9
    invoke-virtual {v0, v8, v4}, Lpg/m;->M(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1bd
    iget-object v1, v0, Log/i0;->m:Ljava/lang/String;

    if-nez v1, :cond_1c3

    const/4 v1, 0x0

    goto :goto_1c7

    :cond_1c3
    invoke-virtual {v1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    :goto_1c7
    if-eqz v1, :cond_1ff

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1d9

    const-string v8, "None of the available extractors"

    invoke-static {v1, v8, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_1d9

    const/4 v1, 0x1

    goto :goto_1da

    :cond_1d9
    const/4 v1, 0x0

    :goto_1da
    if-eqz v1, :cond_1ff

    iget-object v1, v0, Lpg/m;->C:Lpg/m$a;

    iget-object v1, v1, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    new-instance v8, Lqg/c;

    invoke-direct {v8, v5}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ff

    iget-object p1, v0, Lpg/m;->C:Lpg/m$a;

    iget-object p2, p1, Lpg/m$a;->a:Ljava/lang/String;

    if-eqz p2, :cond_1fb

    iget-object p1, p1, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    new-instance v1, Lqg/c;

    invoke-direct {v1, p2}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1fb
    invoke-virtual {v0, v5, v4}, Lpg/m;->M(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1ff
    instance-of v1, p2, Lorg/xmlpull/v1/XmlPullParserException;

    if-eqz v1, :cond_284

    move-object v1, p2

    check-cast v1, Lorg/xmlpull/v1/XmlPullParserException;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_216

    const-string v9, "Unexpected token"

    invoke-static {v8, v9, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    if-ne v8, v3, :cond_216

    const/4 v8, 0x1

    goto :goto_217

    :cond_216
    const/4 v8, 0x0

    :goto_217
    if-eqz v8, :cond_284

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_227

    invoke-static {v1, v7, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-ne v1, v3, :cond_227

    const/4 v1, 0x1

    goto :goto_228

    :cond_227
    const/4 v1, 0x0

    :goto_228
    if-eqz v1, :cond_284

    iget-object p1, v0, Lpg/m;->C:Lpg/m$a;

    iget-object p2, p1, Lpg/m$a;->a:Ljava/lang/String;

    if-eqz p2, :cond_23a

    iget-object p1, p1, Lpg/m$a;->b:Ljava/util/LinkedHashSet;

    new-instance v1, Lqg/c;

    invoke-direct {v1, p2}, Lqg/c;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_23a
    invoke-virtual {v0, v5, v4}, Lpg/m;->M(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_23e
    instance-of v4, p2, Lx5/f$a;

    if-eqz v4, :cond_27b

    check-cast p2, Lx5/f$a;

    iget-object p1, p2, Lx5/f$a;->a:Ljava/lang/String;

    iget-object v1, p2, Lx5/f$a;->c:Lx5/e;

    if-nez v1, :cond_255

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Lx5/i$b;

    if-eqz v2, :cond_255

    const-string p1, "no device decoders"

    goto :goto_273

    :cond_255
    if-nez v1, :cond_262

    iget-boolean p2, p2, Lx5/f$a;->b:Z

    if-eqz p2, :cond_262

    const-string p2, "no secure decoder for "

    invoke-static {p2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_273

    :cond_262
    if-nez v1, :cond_26b

    const-string p2, "no decoder for "

    invoke-static {p2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_273

    :cond_26b
    iget-object p1, v1, Lx5/e;->a:Ljava/lang/String;

    const-string p2, "decoder failed init "

    invoke-static {p2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_273
    iget-object p2, v0, Log/i0;->a:Lnh/u;

    iget-object p2, p2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p2, p1, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_27b
    instance-of v4, p2, Ljavax/net/ssl/SSLHandshakeException;

    if-nez v4, :cond_2b3

    instance-of v4, p2, Ljava/security/cert/CertPathValidatorException;

    if-eqz v4, :cond_284

    goto :goto_2b3

    :cond_284
    instance-of v1, p1, Lg6/f0;

    if-nez v1, :cond_2a0

    if-nez v2, :cond_2a0

    instance-of v1, p1, Lc5/o0;

    if-eqz v1, :cond_29d

    move-object v1, p1

    check-cast v1, Lc5/o0;

    iget v1, v1, Lc5/o0;->a:I

    if-ne v1, v3, :cond_29d

    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    return-void

    :cond_29d
    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    :cond_2a0
    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p2, :cond_2ab

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_2af

    :cond_2ab
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_2af
    invoke-virtual {v0, p1, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_2b3
    :goto_2b3
    iget-object p1, v0, Log/i0;->a:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v0, 0x7f1304dc

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f13016d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, ". "

    invoke-static {p2, v2, v0, v2, v1}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void
.end method

###### Class pg.m.b.a (pg.m$b$a)
.class public final Lpg/m$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc5/n1;


# direct methods
.method public constructor <init>(Lc5/n1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$b$a;->a:Lc5/n1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lpg/m$b$a;->a:Lc5/n1;

    :try_start_2
    invoke-virtual {v0}, Lc5/n1;->h()I

    move-result v1

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v0, v1, v2, v3}, Lc5/n1;->z(IJ)V

    invoke-virtual {v0}, Lc5/n1;->j()V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc5/n1;->m(Z)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class pg.m.b.RunnableC0305b (pg.m$b$b)
.class public final Lpg/m$b$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/m;

.field public final synthetic b:Lc5/n1;

.field public final synthetic c:Lng/e;


# direct methods
.method public constructor <init>(Lpg/m;Lc5/n1;Lng/e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$b$b;->a:Lpg/m;

    iput-object p2, p0, Lpg/m$b$b;->b:Lc5/n1;

    iput-object p3, p0, Lpg/m$b$b;->c:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lpg/m$b$b;->a:Lpg/m;

    iget-object v2, v1, Lpg/m;->r:Lc5/n1;

    if-nez v2, :cond_8

    goto :goto_60

    :cond_8
    iget-object v3, p0, Lpg/m$b$b;->b:Lc5/n1;

    if-ne v2, v3, :cond_60

    iget-object v1, v1, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->b:Lng/e;

    iget-object v3, p0, Lpg/m$b$b;->c:Lng/e;

    invoke-virtual {v1, v3}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_60

    iget-object v1, p0, Lpg/m$b$b;->a:Lpg/m;

    iget-object v1, v1, Log/i0;->a:Lnh/u;

    invoke-virtual {v1}, Lnh/u;->g()Z

    move-result v1

    if-eqz v1, :cond_60

    iget-object v1, p0, Lpg/m$b$b;->a:Lpg/m;

    iget-object v1, v1, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    if-nez v1, :cond_60

    iget-object v1, p0, Lpg/m$b$b;->a:Lpg/m;

    iget-object v1, v1, Log/i0;->a:Lnh/u;

    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->u:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    if-eqz v1, :cond_37

    goto :goto_38

    :cond_37
    move-object v1, v0

    :goto_38
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->d()Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_60

    :cond_3f
    invoke-virtual {v2}, Lc5/n1;->k()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_60

    invoke-virtual {v2}, Lc5/n1;->B()Z

    move-result v1

    if-eqz v1, :cond_60

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lc5/n1;->h()I

    move-result v1

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v2, v1, v3, v4}, Lc5/n1;->z(IJ)V

    invoke-virtual {v2}, Lc5/n1;->j()V
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5d} :catch_5e

    return-void

    :catch_5e
    move-exception v1

    goto :goto_61

    :cond_60
    :goto_60
    return-void

    :goto_61
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class pg.m.c (pg.m$c)
.class public final Lpg/m$c;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/m;


# direct methods
.method public constructor <init>(Lpg/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$c;->a:Lpg/m;

    return-void
.end method


# virtual methods
.method public final synthetic A(II)V
    .registers 3

    return-void
.end method

.method public final synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final synthetic F(Lg5/a;)V
    .registers 2

    return-void
.end method

.method public final synthetic H(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final I(Le7/q;)V
    .registers 13

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget v0, p1, Le7/q;->a:I

    iget v1, p1, Le7/q;->b:I

    if-lez v0, :cond_43

    if-gtz v1, :cond_b

    goto :goto_43

    :cond_b
    iget-object v2, p0, Lpg/m$c;->a:Lpg/m;

    iput v0, v2, Log/i0;->g:I

    iput v1, v2, Log/i0;->h:I

    const/4 v0, 0x1

    :goto_12
    const/16 v3, 0x32

    if-ge v0, v3, :cond_3a

    iget v3, p1, Le7/q;->d:F

    int-to-float v4, v0

    mul-float v4, v4, v3

    float-to-double v4, v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    add-double/2addr v4, v6

    double-to-int v4, v4

    float-to-double v5, v3

    int-to-double v7, v4

    int-to-double v9, v0

    div-double/2addr v7, v9

    sub-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    const-wide v7, 0x3f847ae147ae147bL    # 0.01

    cmpg-double v3, v5, v7

    if-gez v3, :cond_37

    iput v4, v2, Log/i0;->k:I

    iput v0, v2, Log/i0;->l:I

    goto :goto_3a

    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_3a
    :goto_3a
    iget p1, p1, Le7/q;->a:I

    iput p1, v2, Log/i0;->i:I

    iput v1, v2, Log/i0;->j:I

    invoke-virtual {v2}, Log/i0;->a()V

    :cond_43
    :goto_43
    return-void
.end method

.method public final synthetic J(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic L(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic M(F)V
    .registers 2

    return-void
.end method

.method public final synthetic P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    return-void
.end method

.method public final synthetic R(Lc5/t0;I)V
    .registers 3

    return-void
.end method

.method public final synthetic S(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final synthetic Z(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic a(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic b(IFII)V
    .registers 5

    return-void
.end method

.method public final c()V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lpg/m$c$a;

    iget-object v3, p0, Lpg/m$c;->a:Lpg/m;

    invoke-direct {v2, v3}, Lpg/m$c$a;-><init>(Lpg/m;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_24

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_24
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lkg/g3;->P3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-ltz v1, :cond_11

    iget-object v0, p0, Lpg/m$c;->a:Lpg/m;

    iget-object v0, v0, Lpg/m;->x:Lcom/google/android/exoplayer2/ui/SubtitleView;

    invoke-virtual {v0, p1}, Lcom/google/android/exoplayer2/ui/SubtitleView;->setCues(Ljava/util/List;)V

    :cond_11
    return-void
.end method

.method public final synthetic f()V
    .registers 1

    return-void
.end method

.method public final synthetic g(I)V
    .registers 2

    return-void
.end method

.method public final synthetic h(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic i(Lc5/g1;Lc5/g1$c;)V
    .registers 3

    return-void
.end method

.method public final synthetic j(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final synthetic k(Lc5/u0;)V
    .registers 2

    return-void
.end method

.method public final synthetic m(Lc5/f1;)V
    .registers 2

    return-void
.end method

.method public final synthetic n(I)V
    .registers 2

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 2

    return-void
.end method

.method public final synthetic t(I)V
    .registers 2

    return-void
.end method

.method public final synthetic u(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic w(Lc5/g1$a;)V
    .registers 2

    return-void
.end method

.method public final synthetic x(Lc5/q1;I)V
    .registers 3

    return-void
.end method

###### Class pg.m.c.a (pg.m$c$a)
.class public final Lpg/m$c$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/m;


# direct methods
.method public constructor <init>(Lpg/m;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$c$a;->a:Lpg/m;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lpg/m$c$a;->a:Lpg/m;

    iget-object v0, v0, Log/i0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/PlayerActivity;->z()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class pg.m.d (pg.m$d)
.class public final Lpg/m$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lpg/m;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lc5/n1;


# direct methods
.method public constructor <init>(Lpg/m;Ljava/lang/String;Ljava/lang/String;Lc5/n1;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/m$d;->a:Lpg/m;

    iput-object p2, p0, Lpg/m$d;->b:Ljava/lang/String;

    iput-object p3, p0, Lpg/m$d;->c:Ljava/lang/String;

    iput-object p4, p0, Lpg/m$d;->d:Lc5/n1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    iget-object v2, p0, Lpg/m$d;->c:Ljava/lang/String;

    iget-object v7, p0, Lpg/m$d;->a:Lpg/m;

    iget-object v9, p0, Lpg/m$d;->d:Lc5/n1;

    :try_start_6
    sget-object v0, Lag/g0;->c:Lcc/n;

    sget-object v0, Lpg/p;->a:Lcc/n;

    iget-object v0, v7, Log/i0;->a:Lnh/u;

    move-object v1, v0

    iget-object v0, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    move-object v3, v1

    iget-object v1, p0, Lpg/m$d;->b:Ljava/lang/String;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    const/4 v6, 0x0

    const/16 v8, 0x70

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v8}, Lpg/p;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lng/e;Ljava/lang/String;Ljava/lang/String;Ljh/j;Log/i0;I)Lg6/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Lc5/n1;->m(Z)V

    iget-object v1, v7, Lpg/m;->C:Lpg/m$a;

    iput-object v2, v1, Lpg/m$a;->a:Ljava/lang/String;

    iget-object v1, v7, Log/i0;->a:Lnh/u;

    invoke-virtual {v1}, Lnh/u;->e()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {v9, v0}, Lc5/n1;->b0(Lg6/q;)V

    goto :goto_36

    :catch_31
    move-exception v0

    goto :goto_3e

    :cond_33
    invoke-virtual {v9, v0}, Lc5/n1;->a0(Lg6/q;)V

    :goto_36
    invoke-virtual {v9}, Lc5/n1;->j()V

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lc5/n1;->m(Z)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_3d} :catch_31

    return-void

    :goto_3e
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

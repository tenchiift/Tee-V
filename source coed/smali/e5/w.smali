###### Class e5.w (e5.w)
.class public final Le5/w;
.super Lx5/f;

# interfaces
.implements Ld7/r;


# instance fields
.field public A0:Lcom/google/android/exoplayer2/Format;

.field public B0:J

.field public C0:Z

.field public D0:Z

.field public E0:Z

.field public F0:Lc5/j1$a;

.field public final v0:Landroid/content/Context;

.field public final w0:Le5/l$a;

.field public final x0:Le5/t;

.field public y0:I

.field public z0:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroid/os/Handler;Lc5/n1$b;Le5/t;)V
    .registers 8

    const/4 v0, 0x1

    const v1, 0x472c4400    # 44100.0f

    invoke-direct {p0, p2, v0, v1}, Lx5/f;-><init>(ZIF)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Le5/w;->v0:Landroid/content/Context;

    iput-object p5, p0, Le5/w;->x0:Le5/t;

    new-instance p1, Le5/l$a;

    invoke-direct {p1, p3, p4}, Le5/l$a;-><init>(Landroid/os/Handler;Le5/l;)V

    iput-object p1, p0, Le5/w;->w0:Le5/l$a;

    new-instance p1, Le5/w$a;

    invoke-direct {p1, p0}, Le5/w$a;-><init>(Le5/w;)V

    iput-object p1, p5, Le5/t;->o:Le5/m$c;

    return-void
.end method


# virtual methods
.method public final C()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->k()V
    :try_end_5
    .catch Le5/m$e; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    iget-boolean v1, v0, Le5/m$e;->a:Z

    const/16 v2, 0x138a

    iget-object v3, v0, Le5/m$e;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object v0

    throw v0
.end method

.method public final H(Lcom/google/android/exoplayer2/Format;)Z
    .registers 3

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0, p1}, Le5/t;->supportsFormat(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1

    return p1
.end method

.method public final I(La9/b;Lcom/google/android/exoplayer2/Format;)I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    sget v0, Ld7/j0;->a:I

    const/16 v2, 0x15

    if-lt v0, v2, :cond_13

    const/16 v0, 0x20

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    iget-object v2, p2, Lcom/google/android/exoplayer2/Format;->E:Ljava/lang/Class;

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    const/4 v4, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    if-eqz v2, :cond_29

    const-class v5, Lh5/j;

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_29

    :cond_27
    const/4 v2, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 v2, 0x1

    :goto_2a
    const-string v5, "audio/raw"

    iget-object v6, p0, Le5/w;->x0:Le5/t;

    if-eqz v2, :cond_50

    invoke-virtual {v6, p2}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result v7

    if-eqz v7, :cond_50

    if-eqz v4, :cond_4c

    invoke-static {v5, v1, v1}, Lx5/i;->d(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_44

    const/4 v4, 0x0

    goto :goto_4a

    :cond_44
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx5/e;

    :goto_4a
    if-eqz v4, :cond_50

    :cond_4c
    const/16 p1, 0xc

    :goto_4e
    or-int/2addr p1, v0

    return p1

    :cond_50
    iget-object v4, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-virtual {v6, p2}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result v4

    if-eqz v4, :cond_5f

    goto :goto_60

    :cond_5f
    return v3

    :cond_60
    :goto_60
    iget v4, p2, Lcom/google/android/exoplayer2/Format;->y:I

    iget v5, p2, Lcom/google/android/exoplayer2/Format;->z:I

    const/4 v7, 0x2

    invoke-static {v7, v4, v5}, Ld7/j0;->w(III)Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    invoke-virtual {v6, v4}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result v4

    if-eqz v4, :cond_9b

    invoke-virtual {p0, p1, p2, v1}, Le5/w;->l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7a

    return v3

    :cond_7a
    if-nez v2, :cond_7d

    return v7

    :cond_7d
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx5/e;

    invoke-virtual {p1, p2}, Lx5/e;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result v1

    if-eqz v1, :cond_92

    invoke-virtual {p1, p2}, Lx5/e;->d(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1

    if-eqz p1, :cond_92

    const/16 p1, 0x10

    goto :goto_94

    :cond_92
    const/16 p1, 0x8

    :goto_94
    if-eqz v1, :cond_98

    const/4 p2, 0x4

    goto :goto_99

    :cond_98
    const/4 p2, 0x3

    :goto_99
    or-int/2addr p1, p2

    goto :goto_4e

    :cond_9b
    return v3
.end method

.method public final M(Lx5/e;Lcom/google/android/exoplayer2/Format;)I
    .registers 4

    const-string v0, "OMX.google.raw.decoder"

    iget-object p1, p1, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    sget p1, Ld7/j0;->a:I

    const/16 v0, 0x18

    if-ge p1, v0, :cond_1e

    const/16 v0, 0x17

    if-ne p1, v0, :cond_1c

    iget-object p1, p0, Le5/w;->v0:Landroid/content/Context;

    invoke-static {p1}, Ld7/j0;->E(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_1e

    :cond_1c
    const/4 p1, -0x1

    return p1

    :cond_1e
    iget p1, p2, Lcom/google/android/exoplayer2/Format;->m:I

    return p1
.end method

.method public final b(Lx5/e;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;
    .registers 12

    invoke-virtual {p1, p2, p3}, Lx5/e;->b(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v0

    iget v1, v0, Lf5/h;->e:I

    invoke-virtual {p0, p1, p3}, Le5/w;->M(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v2

    iget v3, p0, Le5/w;->y0:I

    if-le v2, v3, :cond_10

    or-int/lit8 v1, v1, 0x40

    :cond_10
    move v7, v1

    new-instance v2, Lf5/h;

    iget-object v3, p1, Lx5/e;->a:Ljava/lang/String;

    if-eqz v7, :cond_1c

    const/4 p1, 0x0

    const/4 v6, 0x0

    :goto_19
    move-object v4, p2

    move-object v5, p3

    goto :goto_20

    :cond_1c
    iget p1, v0, Lf5/h;->d:I

    move v6, p1

    goto :goto_19

    :goto_20
    invoke-direct/range {v2 .. v7}, Lf5/h;-><init>(Ljava/lang/String;Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;II)V

    return-object v2
.end method

.method public final getMediaClock()Ld7/r;
    .registers 1

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "MediaCodecAudioRenderer"

    return-object v0
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->getPlaybackParameters()Lc5/f1;

    move-result-object v0

    return-object v0
.end method

.method public final getPositionUs()J
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    invoke-virtual {p0}, Le5/w;->updateCurrentPosition()V

    :cond_a
    iget-wide v0, p0, Le5/w;->B0:J

    return-wide v0
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    const/4 v0, 0x2

    iget-object v1, p0, Le5/w;->x0:Le5/t;

    if-eq p1, v0, :cond_37

    const/4 v0, 0x3

    if-eq p1, v0, :cond_31

    const/4 v0, 0x5

    if-eq p1, v0, :cond_2b

    packed-switch p1, :pswitch_data_42

    invoke-super {p0, p1, p2}, Lcom/google/android/exoplayer2/a;->handleMessage(ILjava/lang/Object;)V

    return-void

    :pswitch_12
    check-cast p2, Lc5/j1$a;

    iput-object p2, p0, Le5/w;->F0:Lc5/j1$a;

    return-void

    :pswitch_17
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Le5/t;->c(I)V

    return-void

    :pswitch_21
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v1, p1}, Le5/t;->p(Z)V

    return-void

    :cond_2b
    check-cast p2, Le5/p;

    invoke-virtual {v1, p2}, Le5/t;->b(Le5/p;)V

    return-void

    :cond_31
    check-cast p2, Le5/d;

    invoke-virtual {v1, p2}, Le5/t;->i(Le5/d;)V

    return-void

    :cond_37
    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v1, p1}, Le5/t;->n(F)V

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x65
        :pswitch_21
        :pswitch_17
        :pswitch_12
    .end packed-switch
.end method

.method public final isEnded()Z
    .registers 2

    iget-boolean v0, p0, Lx5/f;->m0:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final isReady()Z
    .registers 2

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->a()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-super {p0}, Lx5/f;->isReady()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public final k(F[Lcom/google/android/exoplayer2/Format;)F
    .registers 8

    array-length v0, p2

    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    :goto_4
    if-ge v2, v0, :cond_13

    aget-object v4, p2, v2

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->z:I

    if-eq v4, v1, :cond_10

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_13
    if-ne v3, v1, :cond_18

    const/high16 p1, -0x40800000    # -1.0f

    return p1

    :cond_18
    int-to-float p2, v3

    mul-float p2, p2, p1

    return p2
.end method

.method public final l(Lx5/g;Lcom/google/android/exoplayer2/Format;Z)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lx5/g;",
            "Lcom/google/android/exoplayer2/Format;",
            "Z)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation

    iget-object v0, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    if-nez v0, :cond_7

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1

    :cond_7
    iget-object v1, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v1, p2}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    const-string v1, "audio/raw"

    invoke-static {v1, v2, v2}, Lx5/i;->d(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1e

    const/4 v1, 0x0

    goto :goto_24

    :cond_1e
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx5/e;

    :goto_24
    if-eqz v1, :cond_2b

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_2b
    invoke-interface {p1, v0, p3, v2}, Lx5/g;->a(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v1

    sget-object v3, Lx5/i;->a:Ljava/util/regex/Pattern;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Lcom/applovin/impl/sdk/nativeAd/d;

    invoke-direct {v1, p2}, Lcom/applovin/impl/sdk/nativeAd/d;-><init>(Ljava/lang/Object;)V

    new-instance p2, Lx5/h;

    invoke-direct {p2, v1}, Lx5/h;-><init>(Lx5/i$f;)V

    invoke-static {v3, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const-string p2, "audio/eac3-joc"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5a

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v0, "audio/eac3"

    invoke-interface {p1, v0, p3, v2}, Lx5/g;->a(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v3, p2

    :cond_5a
    invoke-static {v3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final n(Lx5/e;Lcom/google/android/exoplayer2/Format;Landroid/media/MediaCrypto;F)Lx5/c$a;
    .registers 14

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getStreamFormats()[Lcom/google/android/exoplayer2/Format;

    move-result-object v0

    invoke-virtual {p0, p1, p2}, Le5/w;->M(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_e

    goto :goto_27

    :cond_e
    array-length v2, v0

    const/4 v5, 0x0

    :goto_10
    if-ge v5, v2, :cond_27

    aget-object v6, v0, v5

    invoke-virtual {p1, p2, v6}, Lx5/e;->b(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;)Lf5/h;

    move-result-object v7

    iget v7, v7, Lf5/h;->d:I

    if-eqz v7, :cond_24

    invoke-virtual {p0, p1, v6}, Le5/w;->M(Lx5/e;Lcom/google/android/exoplayer2/Format;)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_24
    add-int/lit8 v5, v5, 0x1

    goto :goto_10

    :cond_27
    :goto_27
    iput v1, p0, Le5/w;->y0:I

    iget-object v0, p1, Lx5/e;->a:Ljava/lang/String;

    sget v1, Ld7/j0;->a:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_5f

    const-string v5, "OMX.SEC.aac.dec"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    const-string v0, "samsung"

    sget-object v5, Ld7/j0;->c:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    sget-object v0, Ld7/j0;->b:Ljava/lang/String;

    const-string v5, "zeroflte"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5d

    const-string v5, "herolte"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5d

    const-string v5, "heroqlte"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    :cond_5d
    const/4 v0, 0x1

    goto :goto_60

    :cond_5f
    const/4 v0, 0x0

    :goto_60
    iput-boolean v0, p0, Le5/w;->z0:Z

    iget-object v0, p1, Lx5/e;->c:Ljava/lang/String;

    iget v5, p0, Le5/w;->y0:I

    new-instance v6, Landroid/media/MediaFormat;

    invoke-direct {v6}, Landroid/media/MediaFormat;-><init>()V

    const-string v7, "mime"

    invoke-virtual {v6, v7, v0}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p2, Lcom/google/android/exoplayer2/Format;->y:I

    iget-object v7, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v8, "channel-count"

    invoke-virtual {v6, v8, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget v0, p2, Lcom/google/android/exoplayer2/Format;->z:I

    const-string v8, "sample-rate"

    invoke-virtual {v6, v8, v0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget-object v8, p2, Lcom/google/android/exoplayer2/Format;->n:Ljava/util/List;

    invoke-static {v6, v8}, Lcd/q0;->h(Landroid/media/MediaFormat;Ljava/util/List;)V

    const-string v8, "max-input-size"

    invoke-static {v6, v8, v5}, Lcd/q0;->g(Landroid/media/MediaFormat;Ljava/lang/String;I)V

    const/16 v5, 0x17

    if-lt v1, v5, :cond_b3

    const-string v8, "priority"

    invoke-virtual {v6, v8, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v3, p4, v3

    if-eqz v3, :cond_b3

    if-ne v1, v5, :cond_ae

    sget-object v3, Ld7/j0;->d:Ljava/lang/String;

    const-string v5, "ZTE B2017G"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b3

    const-string v5, "AXON 7 mini"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ae

    goto :goto_b3

    :cond_ae
    const-string v3, "operating-rate"

    invoke-virtual {v6, v3, p4}, Landroid/media/MediaFormat;->setFloat(Ljava/lang/String;F)V

    :cond_b3
    :goto_b3
    const/16 p4, 0x1c

    if-gt v1, p4, :cond_c4

    const-string p4, "audio/ac4"

    invoke-virtual {p4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_c4

    const-string p4, "ac4-is-sync"

    invoke-virtual {v6, p4, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_c4
    if-lt v1, v2, :cond_db

    iget p4, p2, Lcom/google/android/exoplayer2/Format;->y:I

    const/4 v1, 0x4

    invoke-static {v1, p4, v0}, Ld7/j0;->w(III)Lcom/google/android/exoplayer2/Format;

    move-result-object p4

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0, p4}, Le5/t;->h(Lcom/google/android/exoplayer2/Format;)I

    move-result p4

    const/4 v0, 0x2

    if-ne p4, v0, :cond_db

    const-string p4, "pcm-encoding"

    invoke-virtual {v6, p4, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_db
    iget-object p4, p1, Lx5/e;->b:Ljava/lang/String;

    const-string v0, "audio/raw"

    invoke-virtual {v0, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v1, 0x0

    if-eqz p4, :cond_ed

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_ed

    goto :goto_ee

    :cond_ed
    move-object p2, v1

    :goto_ee
    iput-object p2, p0, Le5/w;->A0:Lcom/google/android/exoplayer2/Format;

    new-instance p2, Lx5/c$a;

    invoke-direct {p2, p1, v6, v1, p3}, Lx5/c$a;-><init>(Lx5/e;Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;)V

    return-object p2
.end method

.method public final onDisabled()V
    .registers 4

    iget-object v0, p0, Le5/w;->w0:Le5/l$a;

    const/4 v1, 0x1

    iput-boolean v1, p0, Le5/w;->E0:Z

    :try_start_5
    iget-object v1, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v1}, Le5/t;->flush()V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_1a

    :try_start_a
    invoke-super {p0}, Lx5/f;->onDisabled()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_13

    iget-object v1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0, v1}, Le5/l$a;->a(Lf5/e;)V

    return-void

    :catchall_13
    move-exception v1

    iget-object v2, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0, v2}, Le5/l$a;->a(Lf5/e;)V

    throw v1

    :catchall_1a
    move-exception v1

    :try_start_1b
    invoke-super {p0}, Lx5/f;->onDisabled()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_24

    iget-object v2, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0, v2}, Le5/l$a;->a(Lf5/e;)V

    throw v1

    :catchall_24
    move-exception v1

    iget-object v2, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {v0, v2}, Le5/l$a;->a(Lf5/e;)V

    throw v1
.end method

.method public final onEnabled(ZZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1, p2}, Lx5/f;->onEnabled(ZZ)V

    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    iget-object p2, p0, Le5/w;->w0:Le5/l$a;

    iget-object v0, p2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_14

    new-instance v1, Landroidx/appcompat/app/l;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p2, p1}, Landroidx/appcompat/app/l;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_14
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/a;->getConfiguration()Lc5/l1;

    move-result-object p1

    iget-boolean p1, p1, Lc5/l1;->a:Z

    iget-object p2, p0, Le5/w;->x0:Le5/t;

    if-eqz p1, :cond_22

    invoke-virtual {p2}, Le5/t;->o()V

    return-void

    :cond_22
    invoke-virtual {p2}, Le5/t;->e()V

    return-void
.end method

.method public final onPositionReset(JZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3}, Lx5/f;->onPositionReset(JZ)V

    iget-object p3, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {p3}, Le5/t;->flush()V

    iput-wide p1, p0, Le5/w;->B0:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Le5/w;->C0:Z

    iput-boolean p1, p0, Le5/w;->D0:Z

    return-void
.end method

.method public final onQueueInputBuffer(Lf5/g;)V
    .registers 7

    iget-boolean v0, p0, Le5/w;->C0:Z

    if-eqz v0, :cond_23

    const/high16 v0, -0x80000000

    invoke-virtual {p1, v0}, Lf5/a;->g(I)Z

    move-result v0

    if-nez v0, :cond_23

    iget-wide v0, p1, Lf5/g;->e:J

    iget-wide v2, p0, Le5/w;->B0:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x7a120

    cmp-long v4, v0, v2

    if-lez v4, :cond_20

    iget-wide v0, p1, Lf5/g;->e:J

    iput-wide v0, p0, Le5/w;->B0:J

    :cond_20
    const/4 p1, 0x0

    iput-boolean p1, p0, Le5/w;->C0:Z

    :cond_23
    return-void
.end method

.method public final onReset()V
    .registers 5

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    const/4 v1, 0x0

    :try_start_3
    invoke-super {p0}, Lx5/f;->onReset()V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_10

    iget-boolean v2, p0, Le5/w;->E0:Z

    if-eqz v2, :cond_f

    iput-boolean v1, p0, Le5/w;->E0:Z

    invoke-virtual {v0}, Le5/t;->reset()V

    :cond_f
    return-void

    :catchall_10
    move-exception v2

    iget-boolean v3, p0, Le5/w;->E0:Z

    if-eqz v3, :cond_1a

    iput-boolean v1, p0, Le5/w;->E0:Z

    invoke-virtual {v0}, Le5/t;->reset()V

    :cond_1a
    throw v2
.end method

.method public final onStarted()V
    .registers 2

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->play()V

    return-void
.end method

.method public final onStopped()V
    .registers 2

    invoke-virtual {p0}, Le5/w;->updateCurrentPosition()V

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0}, Le5/t;->pause()V

    return-void
.end method

.method public final s(Ljava/lang/Exception;)V
    .registers 6

    const-string v0, "MediaCodecAudioRenderer"

    const-string v1, "Audio codec error"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Le5/w;->w0:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_16

    new-instance v2, Lcom/applovin/impl/x9;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0, p1}, Lcom/applovin/impl/x9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_16
    return-void
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 3

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {v0, p1}, Le5/t;->setPlaybackParameters(Lc5/f1;)V

    return-void
.end method

.method public final t(JJLjava/lang/String;)V
    .registers 14

    iget-object v1, p0, Le5/w;->w0:Le5/l$a;

    iget-object v7, v1, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v7, :cond_11

    new-instance v0, Le5/j;

    move-wide v3, p1

    move-wide v5, p3

    move-object v2, p5

    invoke-direct/range {v0 .. v6}, Le5/j;-><init>(Le5/l$a;Ljava/lang/String;JJ)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_11
    return-void
.end method

.method public final u(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Le5/w;->w0:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_f

    new-instance v2, Lcb/e;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0, p1}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method

.method public final updateCurrentPosition()V
    .registers 6

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {p0}, Le5/w;->isEnded()Z

    move-result v1

    invoke-virtual {v0, v1}, Le5/t;->l(Z)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_20

    iget-boolean v2, p0, Le5/w;->D0:Z

    if-eqz v2, :cond_15

    goto :goto_1b

    :cond_15
    iget-wide v2, p0, Le5/w;->B0:J

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :goto_1b
    iput-wide v0, p0, Le5/w;->B0:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/w;->D0:Z

    :cond_20
    return-void
.end method

.method public final v(Lc5/p0;)Lf5/h;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-super {p0, p1}, Lx5/f;->v(Lc5/p0;)Lf5/h;

    move-result-object v0

    iget-object p1, p1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v1, p0, Le5/w;->w0:Le5/l$a;

    iget-object v2, v1, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v2, :cond_15

    new-instance v3, Lcom/applovin/impl/la;

    const/4 v4, 0x2

    invoke-direct {v3, v1, p1, v0, v4}, Lcom/applovin/impl/la;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-object v0
.end method

.method public final w(Lcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Le5/w;->A0:Lcom/google/android/exoplayer2/Format;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    move-object p1, v0

    goto/16 :goto_86

    :cond_8
    iget-object v0, p0, Lx5/f;->z:Lx5/c;

    if-nez v0, :cond_e

    goto/16 :goto_86

    :cond_e
    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget v2, p1, Lcom/google/android/exoplayer2/Format;->y:I

    iget v3, p1, Lcom/google/android/exoplayer2/Format;->A:I

    const-string v4, "audio/raw"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_4b

    :cond_1d
    sget v0, Ld7/j0;->a:I

    const/16 v5, 0x18

    if-lt v0, v5, :cond_30

    const-string v0, "pcm-encoding"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_30

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    goto :goto_4b

    :cond_30
    const-string v0, "v-bits-per-sample"

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_41

    invoke-virtual {p2, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ld7/j0;->v(I)I

    move-result v3

    goto :goto_4b

    :cond_41
    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    goto :goto_4b

    :cond_4a
    const/4 v3, 0x2

    :goto_4b
    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v4, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v3, v0, Lcom/google/android/exoplayer2/Format$b;->z:I

    iget v3, p1, Lcom/google/android/exoplayer2/Format;->B:I

    iput v3, v0, Lcom/google/android/exoplayer2/Format$b;->A:I

    iget p1, p1, Lcom/google/android/exoplayer2/Format;->C:I

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->B:I

    const-string p1, "channel-count"

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->x:I

    const-string p1, "sample-rate"

    invoke-virtual {p2, p1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/google/android/exoplayer2/Format$b;->y:I

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-boolean p2, p0, Le5/w;->z0:Z

    if-eqz p2, :cond_86

    iget p2, p1, Lcom/google/android/exoplayer2/Format;->y:I

    const/4 v0, 0x6

    if-ne p2, v0, :cond_86

    if-ge v2, v0, :cond_86

    new-array v1, v2, [I

    const/4 p2, 0x0

    :goto_7f
    if-ge p2, v2, :cond_86

    aput p2, v1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_7f

    :cond_86
    :goto_86
    :try_start_86
    iget-object p2, p0, Le5/w;->x0:Le5/t;

    invoke-virtual {p2, p1, v1}, Le5/t;->d(Lcom/google/android/exoplayer2/Format;[I)V
    :try_end_8b
    .catch Le5/m$a; {:try_start_86 .. :try_end_8b} :catch_8c

    return-void

    :catch_8c
    move-exception p1

    iget-object p2, p1, Le5/m$a;->a:Lcom/google/android/exoplayer2/Format;

    const/16 v0, 0x1389

    invoke-virtual {p0, p1, p2, v0}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;I)Lc5/m;

    move-result-object p1

    throw p1
.end method

.method public final y()V
    .registers 3

    iget-object v0, p0, Le5/w;->x0:Le5/t;

    const/4 v1, 0x1

    iput-boolean v1, v0, Le5/t;->D:Z

    return-void
.end method

.method public final z(JJLx5/c;Ljava/nio/ByteBuffer;IIIJZZLcom/google/android/exoplayer2/Format;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Le5/w;->A0:Lcom/google/android/exoplayer2/Format;

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_14

    and-int/lit8 p1, p8, 0x2

    if-eqz p1, :cond_14

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p5, p7, p3}, Lx5/c;->l(IZ)V

    return p2

    :cond_14
    iget-object p1, p0, Le5/w;->x0:Le5/t;

    if-eqz p12, :cond_25

    if-eqz p5, :cond_1d

    invoke-interface {p5, p7, p3}, Lx5/c;->l(IZ)V

    :cond_1d
    iget-object p3, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-boolean p2, p1, Le5/t;->D:Z

    return p2

    :cond_25
    :try_start_25
    invoke-virtual {p1, p6, p10, p11, p9}, Le5/t;->g(Ljava/nio/ByteBuffer;JI)Z

    move-result p1
    :try_end_29
    .catch Le5/m$b; {:try_start_25 .. :try_end_29} :catch_41
    .catch Le5/m$e; {:try_start_25 .. :try_end_29} :catch_37

    if-eqz p1, :cond_36

    if-eqz p5, :cond_30

    invoke-interface {p5, p7, p3}, Lx5/c;->l(IZ)V

    :cond_30
    iget-object p1, p0, Lx5/f;->q0:Lf5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return p2

    :cond_36
    return p3

    :catch_37
    move-exception p1

    iget-boolean p2, p1, Le5/m$e;->a:Z

    const/16 p3, 0x138a

    invoke-virtual {p0, p1, p14, p2, p3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1

    :catch_41
    move-exception p1

    iget-boolean p2, p1, Le5/m$b;->a:Z

    const/16 p3, 0x1389

    iget-object p4, p1, Le5/m$b;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p0, p1, p4, p2, p3}, Lcom/google/android/exoplayer2/a;->createRendererException(Ljava/lang/Throwable;Lcom/google/android/exoplayer2/Format;ZI)Lc5/m;

    move-result-object p1

    throw p1
.end method

###### Class e5.w.a (e5.w$a)
.class public final Le5/w$a;
.super Ljava/lang/Object;

# interfaces
.implements Le5/m$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Le5/w;


# direct methods
.method public constructor <init>(Le5/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/w$a;->a:Le5/w;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 5

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v0, v0, Le5/w;->w0:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_10

    new-instance v2, Le5/i;

    invoke-direct {v2, v0, p1}, Le5/i;-><init>(Le5/l$a;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_10
    return-void
.end method

.method public final b(J)V
    .registers 4

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v0, v0, Le5/w;->F0:Lc5/j1$a;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1, p2}, Lc5/j1$a;->b(J)V

    :cond_9
    return-void
.end method

.method public final c(J)V
    .registers 6

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v0, v0, Le5/w;->w0:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_10

    new-instance v2, Le5/k;

    invoke-direct {v2, v0, p1, p2}, Le5/k;-><init>(Le5/l$a;J)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_10
    return-void
.end method

.method public final d(Ljava/lang/Exception;)V
    .registers 6

    const-string v0, "MediaCodecAudioRenderer"

    const-string v1, "Audio sink error"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v0, v0, Le5/w;->w0:Le5/l$a;

    iget-object v1, v0, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v1, :cond_18

    new-instance v2, Lcom/applovin/impl/p9;

    const/4 v3, 0x6

    invoke-direct {v2, v3, v0, p1}, Lcom/applovin/impl/p9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_18
    return-void
.end method

.method public final e()V
    .registers 3

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    const/4 v1, 0x1

    iput-boolean v1, v0, Le5/w;->D0:Z

    return-void
.end method

.method public final f(IJJ)V
    .registers 14

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v2, v0, Le5/w;->w0:Le5/l$a;

    iget-object v0, v2, Le5/l$a;->a:Landroid/os/Handler;

    if-eqz v0, :cond_13

    new-instance v1, Le5/h;

    move v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Le5/h;-><init>(Le5/l$a;IJJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_13
    return-void
.end method

.method public final g()V
    .registers 2

    iget-object v0, p0, Le5/w$a;->a:Le5/w;

    iget-object v0, v0, Le5/w;->F0:Lc5/j1$a;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lc5/j1$a;->a()V

    :cond_9
    return-void
.end method

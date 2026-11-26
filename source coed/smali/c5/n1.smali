###### Class c5.n1 (c5.n1)
.class public final Lc5/n1;
.super Lc5/e;

# interfaces
.implements Lc5/n;


# instance fields
.field public A:I

.field public B:I

.field public final C:I

.field public D:F

.field public E:Z

.field public F:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation
.end field

.field public final G:Z

.field public H:Z

.field public I:Lg5/a;

.field public J:Le7/q;

.field public final b:[Lc5/j1;

.field public final c:Ld7/e;

.field public final d:Lc5/i0;

.field public final e:Lc5/n1$b;

.field public final f:Lc5/n1$c;

.field public final g:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Le7/j;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Le5/f;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lr6/j;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Ly5/c;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lg5/b;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ld5/a;

.field public final m:Lc5/b;

.field public final n:Lc5/d;

.field public final o:Lc5/p1;

.field public final p:Lc5/r1;

.field public final q:Lc5/s1;

.field public final r:J

.field public s:Lcom/google/android/exoplayer2/Format;

.field public t:Lcom/google/android/exoplayer2/Format;

.field public u:Landroid/media/AudioTrack;

.field public v:Ljava/lang/Object;

.field public w:Landroid/view/Surface;

.field public x:Landroid/view/SurfaceHolder;

.field public y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

.field public z:Z


# direct methods
.method public constructor <init>(Lc5/n1$a;)V
    .registers 33

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    invoke-direct {v1}, Lc5/e;-><init>()V

    new-instance v2, Ld7/e;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v1, Lc5/n1;->c:Ld7/e;

    :try_start_e
    iget-object v3, v0, Lc5/n1$a;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    iget-object v6, v0, Lc5/n1$a;->h:Ld5/a;

    iput-object v6, v1, Lc5/n1;->l:Ld5/a;

    iget-object v5, v0, Lc5/n1$a;->j:Le5/d;

    iget v7, v0, Lc5/n1$a;->k:I

    const/4 v8, 0x0

    iput-boolean v8, v1, Lc5/n1;->E:Z

    iget-wide v9, v0, Lc5/n1$a;->r:J

    iput-wide v9, v1, Lc5/n1;->r:J

    new-instance v13, Lc5/n1$b;

    invoke-direct {v13, v1}, Lc5/n1$b;-><init>(Lc5/n1;)V

    iput-object v13, v1, Lc5/n1;->e:Lc5/n1$b;

    new-instance v9, Lc5/n1$c;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v9, v1, Lc5/n1;->f:Lc5/n1$c;

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v10, v1, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v10, v1, Lc5/n1;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v10, v1, Lc5/n1;->i:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v10, v1, Lc5/n1;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v10, v1, Lc5/n1;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v12, Landroid/os/Handler;

    iget-object v10, v0, Lc5/n1$a;->i:Landroid/os/Looper;

    invoke-direct {v12, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v11, v0, Lc5/n1$a;->b:Lpg/h;

    move-object v14, v13

    move-object v15, v13

    move-object/from16 v16, v13

    invoke-virtual/range {v11 .. v16}, Lc5/l;->a(Landroid/os/Handler;Lc5/n1$b;Lc5/n1$b;Lc5/n1$b;Lc5/n1$b;)[Lc5/j1;

    move-result-object v10

    iput-object v10, v1, Lc5/n1;->b:[Lc5/j1;

    const/high16 v11, 0x3f800000    # 1.0f

    iput v11, v1, Lc5/n1;->D:F

    sget v11, Ld7/j0;->a:I

    const/16 v14, 0x15

    if-ge v11, v14, :cond_a7

    iget-object v4, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    if-eqz v4, :cond_83

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v4

    if-eqz v4, :cond_83

    iget-object v4, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->release()V

    const/4 v4, 0x0

    iput-object v4, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    :cond_83
    iget-object v4, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    if-nez v4, :cond_9b

    new-instance v14, Landroid/media/AudioTrack;

    const/4 v15, 0x3

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v16, 0xfa0

    const/16 v17, 0x4

    const/16 v18, 0x2

    const/16 v19, 0x2

    invoke-direct/range {v14 .. v21}, Landroid/media/AudioTrack;-><init>(IIIIIII)V

    iput-object v14, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    :cond_9b
    iget-object v4, v1, Lc5/n1;->u:Landroid/media/AudioTrack;

    invoke-virtual {v4}, Landroid/media/AudioTrack;->getAudioSessionId()I

    move-result v4

    iput v4, v1, Lc5/n1;->C:I

    goto :goto_bb

    :catchall_a4
    move-exception v0

    goto/16 :goto_1ef

    :cond_a7
    sget-object v11, Lc5/f;->a:Ljava/util/UUID;

    const-string v11, "audio"

    invoke-virtual {v4, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/AudioManager;

    if-nez v4, :cond_b5

    const/4 v4, -0x1

    goto :goto_b9

    :cond_b5
    invoke-virtual {v4}, Landroid/media/AudioManager;->generateAudioSessionId()I

    move-result v4

    :goto_b9
    iput v4, v1, Lc5/n1;->C:I

    :goto_bb
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v4, v1, Lc5/n1;->F:Ljava/util/List;

    const/4 v4, 0x1

    iput-boolean v4, v1, Lc5/n1;->G:Z

    new-instance v11, Landroid/util/SparseBooleanArray;

    invoke-direct {v11}, Landroid/util/SparseBooleanArray;-><init>()V

    const/16 v14, 0x8

    new-array v15, v14, [I

    fill-array-data v15, :array_1f6

    :goto_ce
    if-ge v8, v14, :cond_e1

    aget v14, v15, v8

    const/16 v17, 0x0

    xor-int/lit8 v17, v17, 0x1

    invoke-static/range {v17 .. v17}, Ld7/a;->d(Z)V

    invoke-virtual {v11, v14, v4}, Landroid/util/SparseBooleanArray;->append(IZ)V

    add-int/lit8 v8, v8, 0x1

    const/16 v14, 0x8

    goto :goto_ce

    :cond_e1
    new-instance v8, Lc5/g1$a;

    const/4 v14, 0x0

    xor-int/2addr v14, v4

    invoke-static {v14}, Ld7/a;->d(Z)V

    new-instance v14, Ld7/i;

    invoke-direct {v14, v11}, Ld7/i;-><init>(Landroid/util/SparseBooleanArray;)V

    invoke-direct {v8, v14}, Lc5/g1$a;-><init>(Ld7/i;)V

    new-instance v11, Lc5/i0;

    move-object v14, v2

    iget-object v2, v0, Lc5/n1$a;->d:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    move-object v15, v3

    iget-object v3, v0, Lc5/n1$a;->e:Lg6/g;

    const/16 v16, 0x1

    iget-object v4, v0, Lc5/n1$a;->f:Lc5/j;

    move-object/from16 v17, v5

    iget-object v5, v0, Lc5/n1$a;->g:Lc7/o;

    move/from16 v18, v7

    iget-boolean v7, v0, Lc5/n1$a;->l:Z

    move-object/from16 v19, v8

    iget-object v8, v0, Lc5/n1$a;->m:Lc5/m1;
    :try_end_108
    .catchall {:try_start_e .. :try_end_108} :catchall_a4

    move-object/from16 v20, v9

    move-object v1, v10

    :try_start_10b
    iget-wide v9, v0, Lc5/n1$a;->n:J

    move-object/from16 v22, v11

    move-object/from16 v21, v12

    iget-wide v11, v0, Lc5/n1$a;->o:J

    move-object/from16 v23, v13

    iget-object v13, v0, Lc5/n1$a;->p:Lc5/i;

    move-object/from16 v24, v14

    move-object/from16 v25, v15

    iget-wide v14, v0, Lc5/n1$a;->q:J

    move-object/from16 v26, v1

    iget-object v1, v0, Lc5/n1$a;->c:Ld7/d0;

    iget-object v0, v0, Lc5/n1$a;->i:Landroid/os/Looper;
    :try_end_123
    .catchall {:try_start_10b .. :try_end_123} :catchall_1ec

    move-object/from16 v16, v1

    move-object/from16 p1, v17

    move-object/from16 v29, v20

    move-object/from16 v30, v21

    move-object/from16 v28, v23

    move-object/from16 v27, v25

    move-object/from16 v1, v26

    move-object/from16 v17, v0

    move/from16 v20, v18

    move-object/from16 v0, v22

    move-object/from16 v18, p0

    :try_start_139
    invoke-direct/range {v0 .. v19}, Lc5/i0;-><init>([Lc5/j1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;Lg6/g;Lc5/j;Lc7/o;Ld5/a;ZLc5/m1;JJLc5/i;JLd7/d0;Landroid/os/Looper;Lc5/n1;Lc5/g1$a;)V
    :try_end_13c
    .catchall {:try_start_139 .. :try_end_13c} :catchall_1e8

    move-object/from16 v1, v18

    :try_start_13e
    iput-object v0, v1, Lc5/n1;->d:Lc5/i0;

    move-object/from16 v13, v28

    invoke-virtual {v0, v13}, Lc5/i0;->T(Lc5/g1$b;)V

    iget-object v0, v0, Lc5/i0;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    new-instance v0, Lc5/b;

    move-object/from16 v15, v27

    move-object/from16 v12, v30

    invoke-direct {v0, v15, v12, v13}, Lc5/b;-><init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V

    iput-object v0, v1, Lc5/n1;->m:Lc5/b;

    invoke-virtual {v0}, Lc5/b;->a()V

    new-instance v0, Lc5/d;

    invoke-direct {v0, v15, v12, v13}, Lc5/d;-><init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V

    iput-object v0, v1, Lc5/n1;->n:Lc5/d;

    sget v0, Ld7/j0;->a:I

    new-instance v0, Lc5/p1;

    invoke-direct {v0, v15, v12, v13}, Lc5/p1;-><init>(Landroid/content/Context;Landroid/os/Handler;Lc5/n1$b;)V

    iput-object v0, v1, Lc5/n1;->o:Lc5/p1;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lc5/p1;->c(I)V

    new-instance v3, Lc5/r1;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v15}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "power"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PowerManager;

    iput-object v3, v1, Lc5/n1;->p:Lc5/r1;

    new-instance v3, Lc5/s1;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v15}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "wifi"

    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiManager;

    iput-object v3, v1, Lc5/n1;->q:Lc5/s1;

    new-instance v3, Lg5/a;

    invoke-virtual {v0}, Lc5/p1;->a()I

    move-result v4

    iget-object v5, v0, Lc5/p1;->d:Landroid/media/AudioManager;

    iget v0, v0, Lc5/p1;->f:I

    invoke-virtual {v5, v0}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v0

    invoke-direct {v3, v4, v0}, Lg5/a;-><init>(II)V

    iput-object v3, v1, Lc5/n1;->I:Lg5/a;

    sget-object v0, Le7/q;->e:Le7/q;

    iput-object v0, v1, Lc5/n1;->J:Le7/q;

    iget v0, v1, Lc5/n1;->C:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v3, 0x66

    const/4 v4, 0x1

    invoke-virtual {v1, v4, v3, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    iget v0, v1, Lc5/n1;->C:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x2

    invoke-virtual {v1, v5, v3, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    move-object/from16 v0, p1

    invoke-virtual {v1, v4, v2, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x4

    invoke-virtual {v1, v5, v2, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    iget-boolean v0, v1, Lc5/n1;->E:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/16 v2, 0x65

    invoke-virtual {v1, v4, v2, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    const/4 v0, 0x6

    move-object/from16 v2, v29

    invoke-virtual {v1, v5, v0, v2}, Lc5/n1;->Z(IILjava/lang/Object;)V

    const/4 v3, 0x7

    invoke-virtual {v1, v0, v3, v2}, Lc5/n1;->Z(IILjava/lang/Object;)V
    :try_end_1e4
    .catchall {:try_start_13e .. :try_end_1e4} :catchall_a4

    invoke-virtual/range {v24 .. v24}, Ld7/e;->b()Z

    return-void

    :catchall_1e8
    move-exception v0

    move-object/from16 v1, v18

    goto :goto_1ef

    :catchall_1ec
    move-exception v0

    move-object/from16 v1, p0

    :goto_1ef
    iget-object v2, v1, Lc5/n1;->c:Ld7/e;

    invoke-virtual {v2}, Ld7/e;->b()Z

    throw v0

    nop

    :array_1f6
    .array-data 4
        0x14
        0x15
        0x16
        0x17
        0x18
        0x19
        0x1a
        0x1b
    .end array-data
.end method

.method public static T(Lc5/n1;)V
    .registers 5

    iget-object v0, p0, Lc5/n1;->q:Lc5/s1;

    iget-object v1, p0, Lc5/n1;->p:Lc5/r1;

    invoke-virtual {p0}, Lc5/n1;->k()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_32

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1b

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1b

    const/4 p0, 0x4

    if-ne v2, p0, :cond_15

    goto :goto_32

    :cond_15
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_1b
    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v2, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v2, v2, Lc5/i0;->E:Lc5/e1;

    iget-boolean v2, v2, Lc5/e1;->p:Z

    invoke-virtual {p0}, Lc5/n1;->B()Z

    move-result v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Lc5/n1;->B()Z

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void

    :cond_32
    :goto_32
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method


# virtual methods
.method public final A()Lc5/g1$a;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->C:Lc5/g1$a;

    return-object v0
.end method

.method public final B()Z
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget-boolean v0, v0, Lc5/e1;->l:Z

    return v0
.end method

.method public final C(Z)V
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, p1}, Lc5/i0;->C(Z)V

    return-void
.end method

.method public final D(Z)V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Lc5/n1;->i0()V

    invoke-virtual {p0}, Lc5/n1;->B()Z

    move-result v0

    const/4 v1, 0x1

    iget-object v2, p0, Lc5/n1;->n:Lc5/d;

    invoke-virtual {v2, v1, v0}, Lc5/d;->d(IZ)I

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lc5/i0;->d0(ZLc5/m;)V

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lc5/n1;->F:Ljava/util/List;

    return-void
.end method

.method public final E()V
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final F()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->F()I

    move-result v0

    return v0
.end method

.method public final G()Le7/q;
    .registers 2

    iget-object v0, p0, Lc5/n1;->J:Le7/q;

    return-object v0
.end method

.method public final H()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->H()I

    move-result v0

    return v0
.end method

.method public final I()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-wide v0, v0, Lc5/i0;->s:J

    return-wide v0
.end method

.method public final J()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->J()J

    move-result-wide v0

    return-wide v0
.end method

.method public final K()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->K()J

    move-result-wide v0

    return-wide v0
.end method

.method public final L()Z
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-boolean v0, v0, Lc5/i0;->v:Z

    return v0
.end method

.method public final M()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->M()J

    move-result-wide v0

    return-wide v0
.end method

.method public final P()Lc5/u0;
    .registers 2

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->D:Lc5/u0;

    return-object v0
.end method

.method public final Q()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-wide v0, v0, Lc5/i0;->r:J

    return-wide v0
.end method

.method public final U()V
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    invoke-virtual {p0}, Lc5/n1;->Y()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc5/n1;->d0(Ljava/lang/Object;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final V(I)I
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->d:[Lc5/j1;

    aget-object p1, v0, p1

    invoke-interface {p1}, Lc5/j1;->getTrackType()I

    move-result p1

    return p1
.end method

.method public final W(II)V
    .registers 5

    iget v0, p0, Lc5/n1;->A:I

    if-ne p1, v0, :cond_8

    iget v0, p0, Lc5/n1;->B:I

    if-eq p2, v0, :cond_27

    :cond_8
    iput p1, p0, Lc5/n1;->A:I

    iput p2, p0, Lc5/n1;->B:I

    iget-object v0, p0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1, p2}, Ld5/a;->A(II)V

    iget-object v0, p0, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le7/j;

    invoke-interface {v1, p1, p2}, Le7/j;->A(II)V

    goto :goto_17

    :cond_27
    return-void
.end method

.method public final X()V
    .registers 10

    invoke-virtual {p0}, Lc5/n1;->i0()V

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    const/4 v2, 0x0

    if-ge v0, v1, :cond_13

    iget-object v0, p0, Lc5/n1;->u:Landroid/media/AudioTrack;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    iput-object v2, p0, Lc5/n1;->u:Landroid/media/AudioTrack;

    :cond_13
    iget-object v0, p0, Lc5/n1;->m:Lc5/b;

    invoke-virtual {v0}, Lc5/b;->a()V

    iget-object v0, p0, Lc5/n1;->o:Lc5/p1;

    iget-object v1, v0, Lc5/p1;->e:Lc5/p1$a;

    if-eqz v1, :cond_2e

    :try_start_1e
    iget-object v3, v0, Lc5/p1;->a:Landroid/content/Context;

    invoke-virtual {v3, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_23} :catch_24

    goto :goto_2c

    :catch_24
    move-exception v1

    const-string v3, "StreamVolumeManager"

    const-string v4, "Error unregistering stream volume receiver"

    invoke-static {v1, v3, v4}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2c
    iput-object v2, v0, Lc5/p1;->e:Lc5/p1$a;

    :cond_2e
    iget-object v0, p0, Lc5/n1;->p:Lc5/r1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc5/n1;->q:Lc5/s1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc5/n1;->n:Lc5/d;

    iput-object v2, v0, Lc5/d;->c:Lc5/n1$b;

    invoke-virtual {v0}, Lc5/d;->a()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "ExoPlayerImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Release "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " [ExoPlayerLib/2.15.1] ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ld7/j0;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "] ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lc5/n0;->a:Ljava/util/HashSet;

    const-class v4, Lc5/n0;

    monitor-enter v4

    :try_start_6c
    sget-object v5, Lc5/n0;->b:Ljava/lang/String;
    :try_end_6e
    .catchall {:try_start_6c .. :try_end_6e} :catchall_11f

    monitor-exit v4

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Ld7/p;->d(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lc5/i0;->h:Lc5/m0;

    invoke-virtual {v1}, Lc5/m0;->y()Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_96

    iget-object v1, v0, Lc5/i0;->i:Ld7/o;

    new-instance v4, Landroidx/mediarouter/media/x;

    invoke-direct {v4, v3}, Landroidx/mediarouter/media/x;-><init>(I)V

    const/16 v5, 0xb

    invoke-virtual {v1, v5, v4}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {v1}, Ld7/o;->a()V

    :cond_96
    iget-object v1, v0, Lc5/i0;->i:Ld7/o;

    iget-object v4, v1, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9e
    :goto_9e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_be

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ld7/o$c;

    iget-object v7, v1, Ld7/o;->c:Ld7/o$b;

    iput-boolean v3, v6, Ld7/o$c;->d:Z

    iget-boolean v8, v6, Ld7/o$c;->c:Z

    if-eqz v8, :cond_9e

    iget-object v8, v6, Ld7/o$c;->a:Ljava/lang/Object;

    iget-object v6, v6, Ld7/o$c;->b:Ld7/i$a;

    invoke-virtual {v6}, Ld7/i$a;->b()Ld7/i;

    move-result-object v6

    invoke-interface {v7, v8, v6}, Ld7/o$b;->a(Ljava/lang/Object;Ld7/i;)V

    goto :goto_9e

    :cond_be
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iput-boolean v3, v1, Ld7/o;->g:Z

    iget-object v1, v0, Lc5/i0;->f:Ld7/k;

    invoke-interface {v1}, Ld7/k;->c()V

    iget-object v1, v0, Lc5/i0;->o:Ld5/a;

    if-eqz v1, :cond_d1

    iget-object v4, v0, Lc5/i0;->q:Lc7/d;

    invoke-interface {v4, v1}, Lc7/d;->f(Lc7/d$a;)V

    :cond_d1
    iget-object v1, v0, Lc5/i0;->E:Lc5/e1;

    invoke-virtual {v1, v3}, Lc5/e1;->g(I)Lc5/e1;

    move-result-object v1

    iput-object v1, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v3, v1, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v1, v3}, Lc5/e1;->a(Lg6/q$a;)Lc5/e1;

    move-result-object v1

    iput-object v1, v0, Lc5/i0;->E:Lc5/e1;

    iget-wide v3, v1, Lc5/e1;->s:J

    iput-wide v3, v1, Lc5/e1;->q:J

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lc5/e1;->r:J

    iget-object v0, p0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v1

    iget-object v3, v0, Ld5/a;->d:Landroid/util/SparseArray;

    const/16 v4, 0x40c

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance v3, Landroidx/appcompat/widget/q;

    invoke-direct {v3, v1}, Landroidx/appcompat/widget/q;-><init>(Ld5/b$a;)V

    invoke-virtual {v0, v1, v4, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    iget-object v1, v0, Ld5/a;->g:Ld7/k;

    invoke-static {v1}, Ld7/a;->e(Ljava/lang/Object;)V

    new-instance v3, Landroidx/appcompat/widget/y0;

    const/4 v4, 0x7

    invoke-direct {v3, v0, v4}, Landroidx/appcompat/widget/y0;-><init>(Ljava/lang/Object;I)V

    invoke-interface {v1, v3}, Ld7/k;->i(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Lc5/n1;->Y()V

    iget-object v0, p0, Lc5/n1;->w:Landroid/view/Surface;

    if-eqz v0, :cond_11a

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iput-object v2, p0, Lc5/n1;->w:Landroid/view/Surface;

    :cond_11a
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v0, p0, Lc5/n1;->F:Ljava/util/List;

    return-void

    :catchall_11f
    move-exception v0

    :try_start_120
    monitor-exit v4
    :try_end_121
    .catchall {:try_start_120 .. :try_end_121} :catchall_11f

    throw v0
.end method

.method public final Y()V
    .registers 5

    iget-object v0, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v1, p0, Lc5/n1;->e:Lc5/n1$b;

    const/4 v2, 0x0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v3, p0, Lc5/n1;->f:Lc5/n1$c;

    invoke-virtual {v0, v3}, Lc5/i0;->U(Lc5/h1$b;)Lc5/h1;

    move-result-object v0

    iget-boolean v3, v0, Lc5/h1;->g:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ld7/a;->d(Z)V

    const/16 v3, 0x2710

    iput v3, v0, Lc5/h1;->d:I

    iget-boolean v3, v0, Lc5/h1;->g:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-static {v3}, Ld7/a;->d(Z)V

    iput-object v2, v0, Lc5/h1;->e:Ljava/lang/Object;

    invoke-virtual {v0}, Lc5/h1;->c()V

    iget-object v0, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v0, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    iput-object v2, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    :cond_2f
    iget-object v0, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    if-eqz v0, :cond_38

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->removeCallback(Landroid/view/SurfaceHolder$Callback;)V

    iput-object v2, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    :cond_38
    return-void
.end method

.method public final Z(IILjava/lang/Object;)V
    .registers 9

    iget-object v0, p0, Lc5/n1;->b:[Lc5/j1;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_2c

    aget-object v3, v0, v2

    invoke-interface {v3}, Lc5/j1;->getTrackType()I

    move-result v4

    if-ne v4, p1, :cond_29

    iget-object v4, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v4, v3}, Lc5/i0;->U(Lc5/h1$b;)Lc5/h1;

    move-result-object v3

    iget-boolean v4, v3, Lc5/h1;->g:Z

    xor-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Ld7/a;->d(Z)V

    iput p2, v3, Lc5/h1;->d:I

    iget-boolean v4, v3, Lc5/h1;->g:Z

    xor-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Ld7/a;->d(Z)V

    iput-object p3, v3, Lc5/h1;->e:Ljava/lang/Object;

    invoke-virtual {v3}, Lc5/h1;->c()V

    :cond_29
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_2c
    return-void
.end method

.method public final a()Z
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->a()Z

    move-result v0

    return v0
.end method

.method public final a0(Lg6/q;)V
    .registers 8

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v2, -0x1

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v5}, Lc5/i0;->b0(Ljava/util/List;IJZ)V

    return-void
.end method

.method public final b()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method public final b0(Lg6/q;)V
    .registers 8

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v5, 0x0

    const-wide/16 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Lc5/i0;->b0(Ljava/util/List;IJZ)V

    return-void
.end method

.method public final c0(Landroid/view/SurfaceHolder;)V
    .registers 4

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc5/n1;->z:Z

    iput-object p1, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    iget-object v1, p0, Lc5/n1;->e:Lc5/n1$b;

    invoke-interface {p1, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    iget-object p1, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lc5/n1;->W(II)V

    return-void

    :cond_2a
    invoke-virtual {p0, v0, v0}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final d(Lc5/g1$d;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc5/n1;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->i:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, p1}, Lc5/i0;->T(Lc5/g1$b;)V

    return-void
.end method

.method public final d0(Ljava/lang/Object;)V
    .registers 12

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lc5/n1;->b:[Lc5/j1;

    array-length v2, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    const/4 v5, 0x2

    iget-object v6, p0, Lc5/n1;->d:Lc5/i0;

    const/4 v7, 0x1

    if-ge v4, v2, :cond_35

    aget-object v8, v1, v4

    invoke-interface {v8}, Lc5/j1;->getTrackType()I

    move-result v9

    if-ne v9, v5, :cond_32

    invoke-virtual {v6, v8}, Lc5/i0;->U(Lc5/h1$b;)Lc5/h1;

    move-result-object v5

    iget-boolean v6, v5, Lc5/h1;->g:Z

    xor-int/2addr v6, v7

    invoke-static {v6}, Ld7/a;->d(Z)V

    iput v7, v5, Lc5/h1;->d:I

    iget-boolean v6, v5, Lc5/h1;->g:Z

    xor-int/2addr v6, v7

    invoke-static {v6}, Ld7/a;->d(Z)V

    iput-object p1, v5, Lc5/h1;->e:Ljava/lang/Object;

    invoke-virtual {v5}, Lc5/h1;->c()V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_35
    iget-object v1, p0, Lc5/n1;->v:Ljava/lang/Object;

    if-eqz v1, :cond_67

    if-eq v1, p1, :cond_67

    :try_start_3b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_40
    if-ge v2, v1, :cond_59

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lc5/h1;

    iget-wide v8, p0, Lc5/n1;->r:J

    invoke-virtual {v4, v8, v9}, Lc5/h1;->a(J)V
    :try_end_4f
    .catch Ljava/lang/InterruptedException; {:try_start_3b .. :try_end_4f} :catch_52
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_3b .. :try_end_4f} :catch_50

    goto :goto_40

    :catch_50
    nop

    goto :goto_5a

    :catch_52
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_59
    const/4 v7, 0x0

    :goto_5a
    iget-object v0, p0, Lc5/n1;->v:Ljava/lang/Object;

    iget-object v1, p0, Lc5/n1;->w:Landroid/view/Surface;

    if-ne v0, v1, :cond_68

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Lc5/n1;->w:Landroid/view/Surface;

    goto :goto_68

    :cond_67
    const/4 v7, 0x0

    :cond_68
    :goto_68
    iput-object p1, p0, Lc5/n1;->v:Ljava/lang/Object;

    if-eqz v7, :cond_7c

    new-instance p1, Lc5/o0;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lc5/o0;-><init>(I)V

    new-instance v0, Lc5/m;

    const/16 v1, 0x3eb

    invoke-direct {v0, v5, p1, v1}, Lc5/m;-><init>(ILjava/lang/Exception;I)V

    invoke-virtual {v6, v3, v0}, Lc5/i0;->d0(ZLc5/m;)V

    :cond_7c
    return-void
.end method

.method public final e()Lb7/h;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->e:Lb7/h;

    return-object v0
.end method

.method public final e0(Landroid/view/SurfaceHolder;)V
    .registers 4

    invoke-virtual {p0}, Lc5/n1;->i0()V

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lc5/n1;->U()V

    return-void

    :cond_9
    invoke-virtual {p0}, Lc5/n1;->Y()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc5/n1;->z:Z

    iput-object p1, p0, Lc5/n1;->x:Landroid/view/SurfaceHolder;

    iget-object v0, p0, Lc5/n1;->e:Lc5/n1$b;

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-virtual {p0, v0}, Lc5/n1;->d0(Ljava/lang/Object;)V

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurfaceFrame()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lc5/n1;->W(II)V

    return-void

    :cond_35
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final f0(Landroid/view/SurfaceView;)V
    .registers 5

    invoke-virtual {p0}, Lc5/n1;->i0()V

    instance-of v0, p1, Le7/g;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lc5/n1;->Y()V

    invoke-virtual {p0, p1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc5/n1;->c0(Landroid/view/SurfaceHolder;)V

    return-void

    :cond_15
    instance-of v0, p1, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    if-eqz v0, :cond_5c

    invoke-virtual {p0}, Lc5/n1;->Y()V

    move-object v0, p1

    check-cast v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iput-object v0, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v1, p0, Lc5/n1;->f:Lc5/n1$c;

    invoke-virtual {v0, v1}, Lc5/i0;->U(Lc5/h1$b;)Lc5/h1;

    move-result-object v0

    iget-boolean v1, v0, Lc5/h1;->g:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ld7/a;->d(Z)V

    const/16 v1, 0x2710

    iput v1, v0, Lc5/h1;->d:I

    iget-object v1, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-boolean v2, v0, Lc5/h1;->g:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ld7/a;->d(Z)V

    iput-object v1, v0, Lc5/h1;->e:Ljava/lang/Object;

    invoke-virtual {v0}, Lc5/h1;->c()V

    iget-object v0, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    iget-object v1, p0, Lc5/n1;->e:Lc5/n1$b;

    iget-object v0, v0, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->y:Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->getVideoSurface()Landroid/view/Surface;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc5/n1;->d0(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc5/n1;->c0(Landroid/view/SurfaceHolder;)V

    return-void

    :cond_5c
    if-nez p1, :cond_60

    const/4 p1, 0x0

    goto :goto_64

    :cond_60
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    :goto_64
    invoke-virtual {p0, p1}, Lc5/n1;->e0(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public final g0(F)V
    .registers 5

    invoke-virtual {p0}, Lc5/n1;->i0()V

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Ld7/j0;->j(FFF)F

    move-result p1

    iget v0, p0, Lc5/n1;->D:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_11

    goto :goto_3d

    :cond_11
    iput p1, p0, Lc5/n1;->D:F

    iget-object v0, p0, Lc5/n1;->n:Lc5/d;

    iget v0, v0, Lc5/d;->e:F

    mul-float v0, v0, p1

    const/4 v1, 0x2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p0, v2, v1, v0}, Lc5/n1;->Z(IILjava/lang/Object;)V

    iget-object v0, p0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1}, Ld5/a;->M(F)V

    iget-object v0, p0, Lc5/n1;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le5/f;

    invoke-interface {v1, p1}, Le5/f;->M(F)V

    goto :goto_2d

    :cond_3d
    :goto_3d
    return-void
.end method

.method public final getCurrentPosition()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->getCurrentPosition()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getDuration()J
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->getDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public final getPlaybackParameters()Lc5/f1;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->n:Lc5/f1;

    return-object v0
.end method

.method public final h()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->h()I

    move-result v0

    return v0
.end method

.method public final h0(IIZ)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p3, :cond_9

    const/4 p3, -0x1

    if-eq p1, p3, :cond_9

    const/4 p3, 0x1

    goto :goto_a

    :cond_9
    const/4 p3, 0x0

    :goto_a
    if-eqz p3, :cond_f

    if-eq p1, v1, :cond_f

    const/4 v0, 0x1

    :cond_f
    iget-object p1, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {p1, v0, p2, p3}, Lc5/i0;->c0(IIZ)V

    return-void
.end method

.method public final i0()V
    .registers 7

    iget-object v0, p0, Lc5/n1;->c:Ld7/e;

    monitor-enter v0

    const/4 v1, 0x0

    :goto_4
    :try_start_4
    iget-boolean v2, v0, Ld7/e;->a:Z
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_d

    const/4 v3, 0x1

    if-nez v2, :cond_11

    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_c
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_c} :catch_f
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    goto :goto_4

    :catchall_d
    move-exception v1

    goto :goto_69

    :catch_f
    const/4 v1, 0x1

    goto :goto_4

    :cond_11
    if-eqz v1, :cond_1a

    :try_start_13
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_1a
    .catchall {:try_start_13 .. :try_end_1a} :catchall_d

    :cond_1a
    monitor-exit v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v1, v1, Lc5/i0;->p:Landroid/os/Looper;

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_68

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v1, v1, Lc5/i0;->p:Landroid/os/Looper;

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    sget v2, Ld7/j0;->a:I

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v2, "Player is accessed on the wrong thread.\nCurrent thread: \'"

    const-string v4, "\'\nExpected thread: \'"

    const-string v5, "\'\nSee https://exoplayer.dev/issues/player-accessed-on-wrong-thread"

    invoke-static {v2, v0, v4, v1, v5}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lc5/n1;->G:Z

    if-nez v1, :cond_62

    const-string v1, "SimpleExoPlayer"

    iget-boolean v2, p0, Lc5/n1;->H:Z

    if-eqz v2, :cond_57

    const/4 v2, 0x0

    goto :goto_5c

    :cond_57
    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2}, Ljava/lang/IllegalStateException;-><init>()V

    :goto_5c
    invoke-static {v2, v1, v0}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v3, p0, Lc5/n1;->H:Z

    goto :goto_68

    :cond_62
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_68
    :goto_68
    return-void

    :goto_69
    :try_start_69
    monitor-exit v0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_d

    throw v1
.end method

.method public final j()V
    .registers 5

    invoke-virtual {p0}, Lc5/n1;->i0()V

    invoke-virtual {p0}, Lc5/n1;->B()Z

    move-result v0

    iget-object v1, p0, Lc5/n1;->n:Lc5/d;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Lc5/d;->d(IZ)I

    move-result v1

    const/4 v3, 0x1

    if-eqz v0, :cond_14

    if-eq v1, v3, :cond_14

    goto :goto_15

    :cond_14
    const/4 v2, 0x1

    :goto_15
    invoke-virtual {p0, v1, v2, v0}, Lc5/n1;->h0(IIZ)V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->j()V

    return-void
.end method

.method public final k()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget v0, v0, Lc5/e1;->e:I

    return v0
.end method

.method public final l()Lc5/d1;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->f:Lc5/m;

    return-object v0
.end method

.method public final m(Z)V
    .registers 4

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->n:Lc5/d;

    invoke-virtual {p0}, Lc5/n1;->k()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lc5/d;->d(IZ)I

    move-result v0

    const/4 v1, 0x1

    if-eqz p1, :cond_13

    if-eq v0, v1, :cond_13

    const/4 v1, 0x2

    :cond_13
    invoke-virtual {p0, v0, v1, p1}, Lc5/n1;->h0(IIZ)V

    return-void
.end method

.method public final n(Lc5/g1$d;)V
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lc5/n1;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->i:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->k:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->i:Ld7/o;

    invoke-virtual {v0, p1}, Ld7/o;->c(Lc5/g1$d;)V

    return-void
.end method

.method public final o()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->o()I

    move-result v0

    return v0
.end method

.method public final q()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget v0, v0, Lc5/e1;->m:I

    return v0
.end method

.method public final r()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->h:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final setPlaybackParameters(Lc5/f1;)V
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, p1}, Lc5/i0;->setPlaybackParameters(Lc5/f1;)V

    return-void
.end method

.method public final t()Lc5/q1;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->E:Lc5/e1;

    iget-object v0, v0, Lc5/e1;->a:Lc5/q1;

    return-object v0
.end method

.method public final u(I)V
    .registers 3

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, p1}, Lc5/i0;->u(I)V

    return-void
.end method

.method public final v()Landroid/os/Looper;
    .registers 2

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget-object v0, v0, Lc5/i0;->p:Landroid/os/Looper;

    return-object v0
.end method

.method public final w()I
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    iget v0, v0, Lc5/i0;->u:I

    return v0
.end method

.method public final y()Lb7/g;
    .registers 2

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0}, Lc5/i0;->y()Lb7/g;

    move-result-object v0

    return-object v0
.end method

.method public final z(IJ)V
    .registers 8

    invoke-virtual {p0}, Lc5/n1;->i0()V

    iget-object v0, p0, Lc5/n1;->l:Ld5/a;

    iget-boolean v1, v0, Ld5/a;->h:Z

    if-nez v1, :cond_19

    invoke-virtual {v0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v0, Ld5/a;->h:Z

    new-instance v2, Lcom/applovin/impl/v8;

    invoke-direct {v2, v1}, Lcom/applovin/impl/v8;-><init>(Ld5/b$a;)V

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v3, v2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    :cond_19
    iget-object v0, p0, Lc5/n1;->d:Lc5/i0;

    invoke-virtual {v0, p1, p2, p3}, Lc5/i0;->z(IJ)V

    return-void
.end method

###### Class c5.n1.a (c5.n1$a)
.class public final Lc5/n1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lpg/h;

.field public final c:Ld7/d0;

.field public d:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

.field public final e:Lg6/g;

.field public f:Lc5/j;

.field public g:Lc7/o;

.field public final h:Ld5/a;

.field public final i:Landroid/os/Looper;

.field public final j:Le5/d;

.field public final k:I

.field public final l:Z

.field public final m:Lc5/m1;

.field public final n:J

.field public final o:J

.field public final p:Lc5/i;

.field public final q:J

.field public final r:J

.field public s:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lpg/h;)V
    .registers 14

    new-instance v0, Ll5/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    new-instance v2, Lcom/google/android/exoplayer2/trackselection/a$b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-direct {v1, p1, v2}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;Lcom/google/android/exoplayer2/trackselection/a$b;)V

    new-instance v2, Lg6/g;

    invoke-direct {v2, p1, v0}, Lg6/g;-><init>(Landroid/content/Context;Ll5/f;)V

    new-instance v3, Lc5/j;

    new-instance v4, Lc7/m;

    invoke-direct {v4}, Lc7/m;-><init>()V

    const/16 v7, 0x9c4

    const/16 v8, 0x1388

    const v5, 0xc350

    const v6, 0xc350

    invoke-direct/range {v3 .. v8}, Lc5/j;-><init>(Lc7/m;IIII)V

    sget-object v0, Lc7/o;->n:Lq9/s;

    const-class v4, Lc7/o;

    monitor-enter v4

    :try_start_2d
    sget-object v0, Lc7/o;->u:Lc7/o;

    if-nez v0, :cond_4b

    new-instance v0, Lc7/o$a;

    invoke-direct {v0, p1}, Lc7/o$a;-><init>(Landroid/content/Context;)V

    new-instance v5, Lc7/o;

    iget-object v6, v0, Lc7/o$a;->a:Landroid/content/Context;

    iget-object v7, v0, Lc7/o$a;->b:Ljava/util/HashMap;

    iget v8, v0, Lc7/o$a;->c:I

    iget-object v9, v0, Lc7/o$a;->d:Ld7/d0;

    iget-boolean v10, v0, Lc7/o$a;->e:Z

    invoke-direct/range {v5 .. v10}, Lc7/o;-><init>(Landroid/content/Context;Ljava/util/HashMap;ILd7/d0;Z)V

    sput-object v5, Lc7/o;->u:Lc7/o;

    goto :goto_4b

    :catchall_48
    move-exception v0

    move-object p1, v0

    goto :goto_a4

    :cond_4b
    :goto_4b
    sget-object v0, Lc7/o;->u:Lc7/o;
    :try_end_4d
    .catchall {:try_start_2d .. :try_end_4d} :catchall_48

    monitor-exit v4

    new-instance v4, Ld5/a;

    sget-object v5, Ld7/b;->a:Ld7/d0;

    invoke-direct {v4}, Ld5/a;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/n1$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lc5/n1$a;->b:Lpg/h;

    iput-object v1, p0, Lc5/n1$a;->d:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iput-object v2, p0, Lc5/n1$a;->e:Lg6/g;

    iput-object v3, p0, Lc5/n1$a;->f:Lc5/j;

    iput-object v0, p0, Lc5/n1$a;->g:Lc7/o;

    iput-object v4, p0, Lc5/n1$a;->h:Ld5/a;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_6d

    goto :goto_71

    :cond_6d
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    :goto_71
    iput-object p1, p0, Lc5/n1$a;->i:Landroid/os/Looper;

    sget-object p1, Le5/d;->b:Le5/d;

    iput-object p1, p0, Lc5/n1$a;->j:Le5/d;

    const/4 p1, 0x1

    iput p1, p0, Lc5/n1$a;->k:I

    iput-boolean p1, p0, Lc5/n1$a;->l:Z

    sget-object p1, Lc5/m1;->c:Lc5/m1;

    iput-object p1, p0, Lc5/n1$a;->m:Lc5/m1;

    const-wide/16 p1, 0x1388

    iput-wide p1, p0, Lc5/n1$a;->n:J

    const-wide/16 p1, 0x3a98

    iput-wide p1, p0, Lc5/n1$a;->o:J

    const-wide/16 p1, 0x14

    invoke-static {p1, p2}, Lc5/f;->b(J)J

    move-result-wide p1

    const-wide/16 v0, 0x1f4

    invoke-static {v0, v1}, Lc5/f;->b(J)J

    move-result-wide v2

    new-instance v4, Lc5/i;

    invoke-direct {v4, p1, p2, v2, v3}, Lc5/i;-><init>(JJ)V

    iput-object v4, p0, Lc5/n1$a;->p:Lc5/i;

    iput-object v5, p0, Lc5/n1$a;->c:Ld7/d0;

    iput-wide v0, p0, Lc5/n1$a;->q:J

    const-wide/16 p1, 0x7d0

    iput-wide p1, p0, Lc5/n1$a;->r:J

    return-void

    :goto_a4
    :try_start_a4
    monitor-exit v4
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_48

    throw p1
.end method

###### Class c5.n1.b (c5.n1$b)
.class public final Lc5/n1$b;
.super Ljava/lang/Object;

# interfaces
.implements Le5/l;
.implements Lr6/j;
.implements Ly5/c;
.implements Landroid/view/SurfaceHolder$Callback;
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView$b;
.implements Lc5/g1$b;
.implements Lc5/n$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lc5/n1;


# direct methods
.method public constructor <init>(Lc5/n1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    return-void
.end method


# virtual methods
.method public final synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final D(JJLjava/lang/String;)V
    .registers 13

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Ld5/a;->D(JJLjava/lang/String;)V

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final synthetic H(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final J(Z)V
    .registers 2

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final L(IZ)V
    .registers 3

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-static {p1}, Lc5/n1;->T(Lc5/n1;)V

    return-void
.end method

.method public final N(Lcom/google/android/exoplayer2/Format;Lf5/h;)V
    .registers 4

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iput-object p1, v0, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1, p2}, Ld5/a;->N(Lcom/google/android/exoplayer2/Format;Lf5/h;)V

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

.method public final T(Lf5/e;)V
    .registers 4

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v1, p1}, Ld5/a;->T(Lf5/e;)V

    const/4 p1, 0x0

    iput-object p1, v0, Lc5/n1;->t:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final U(Ljava/lang/Exception;)V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1}, Ld5/a;->U(Ljava/lang/Exception;)V

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final W(IJJ)V
    .registers 13

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-virtual/range {v1 .. v6}, Ld5/a;->W(IJJ)V

    return-void
.end method

.method public final synthetic Z(Z)V
    .registers 2

    return-void
.end method

.method public final a(Z)V
    .registers 5

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-boolean v1, v0, Lc5/n1;->E:Z

    if-ne v1, p1, :cond_7

    goto :goto_26

    :cond_7
    iput-boolean p1, v0, Lc5/n1;->E:Z

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v1, p1}, Ld5/a;->a(Z)V

    iget-object p1, v0, Lc5/n1;->h:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le5/f;

    iget-boolean v2, v0, Lc5/n1;->E:Z

    invoke-interface {v1, v2}, Le5/f;->a(Z)V

    goto :goto_14

    :cond_26
    :goto_26
    return-void
.end method

.method public final b(Landroid/view/Surface;)V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {v0, p1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    return-void
.end method

.method public final d(Ljava/lang/Exception;)V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1}, Ld5/a;->d(Ljava/lang/Exception;)V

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

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iput-object p1, v0, Lc5/n1;->F:Ljava/util/List;

    iget-object v0, v0, Lc5/n1;->i:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr6/j;

    invoke-interface {v1, p1}, Lr6/j;->e(Ljava/util/List;)V

    goto :goto_a

    :cond_1a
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

.method public final l()V
    .registers 2

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-static {v0}, Lc5/n1;->T(Lc5/n1;)V

    return-void
.end method

.method public final synthetic m(Lc5/f1;)V
    .registers 2

    return-void
.end method

.method public final n(I)V
    .registers 2

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-static {p1}, Lc5/n1;->T(Lc5/n1;)V

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1}, Ld5/a;->o(Ljava/lang/String;)V

    return-void
.end method

.method public final onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .registers 5

    new-instance v0, Landroid/view/Surface;

    invoke-direct {v0, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {p1, v0}, Lc5/n1;->d0(Ljava/lang/Object;)V

    iput-object v0, p1, Lc5/n1;->w:Landroid/view/Surface;

    invoke-virtual {p1, p2, p3}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .registers 3

    const/4 p1, 0x0

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {v0, p1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p1}, Lc5/n1;->W(II)V

    const/4 p1, 0x1

    return p1
.end method

.method public final onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .registers 4

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {p1, p2, p3}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .registers 2

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 8

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v1, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v1, p1}, Ld5/a;->r(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    iget-object v1, v0, Lc5/n1;->d:Lc5/i0;

    iget-object v2, v1, Lc5/i0;->D:Lc5/u0;

    invoke-virtual {v2}, Lc5/u0;->a()Lc5/u0$a;

    move-result-object v2

    const/4 v3, 0x0

    :goto_10
    iget-object v4, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v5, v4

    if-ge v3, v5, :cond_1d

    aget-object v4, v4, v3

    invoke-interface {v4, v2}, Lcom/google/android/exoplayer2/metadata/Metadata$Entry;->b(Lc5/u0$a;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_1d
    new-instance v3, Lc5/u0;

    invoke-direct {v3, v2}, Lc5/u0;-><init>(Lc5/u0$a;)V

    iget-object v2, v1, Lc5/i0;->D:Lc5/u0;

    invoke-virtual {v3, v2}, Lc5/u0;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_3d

    :cond_2b
    iput-object v3, v1, Lc5/i0;->D:Lc5/u0;

    iget-object v2, v1, Lc5/i0;->i:Ld7/o;

    new-instance v3, Lc5/y;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Lc5/y;-><init>(Ljava/lang/Object;I)V

    const/16 v1, 0xf

    invoke-virtual {v2, v1, v3}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {v2}, Ld7/o;->a()V

    :goto_3d
    iget-object v0, v0, Lc5/n1;->j:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_43
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ly5/c;

    invoke-interface {v1, p1}, Ly5/c;->r(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    goto :goto_43

    :cond_53
    return-void
.end method

.method public final surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {p1, p3, p4}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 4

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-boolean v1, v0, Lc5/n1;->z:Z

    if-eqz v1, :cond_d

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc5/n1;->d0(Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public final surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    iget-object p1, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-boolean v0, p1, Lc5/n1;->z:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lc5/n1;->d0(Ljava/lang/Object;)V

    :cond_a
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lc5/n1;->W(II)V

    return-void
.end method

.method public final synthetic t(I)V
    .registers 2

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

.method public final y(J)V
    .registers 4

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1, p2}, Ld5/a;->y(J)V

    return-void
.end method

.method public final z(Lf5/e;)V
    .registers 3

    iget-object v0, p0, Lc5/n1$b;->a:Lc5/n1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0, p1}, Ld5/a;->z(Lf5/e;)V

    return-void
.end method

###### Class c5.n1.c (c5.n1$c)
.class public final Lc5/n1$c;
.super Ljava/lang/Object;

# interfaces
.implements Le7/h;
.implements Lf7/a;
.implements Lc5/h1$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Le7/h;

.field public b:Lf7/a;

.field public c:Le7/h;

.field public d:Lf7/a;


# virtual methods
.method public final a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V
    .registers 15

    iget-object v0, p0, Lc5/n1$c;->c:Le7/h;

    if-eqz v0, :cond_10

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-interface/range {v0 .. v6}, Le7/h;->a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    move-object v7, v6

    move-object v6, v5

    move-wide v4, v3

    move-wide v2, v1

    goto :goto_14

    :cond_10
    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    :goto_14
    iget-object v1, p0, Lc5/n1$c;->a:Le7/h;

    if-eqz v1, :cond_1b

    invoke-interface/range {v1 .. v7}, Le7/h;->a(JJLcom/google/android/exoplayer2/Format;Landroid/media/MediaFormat;)V

    :cond_1b
    return-void
.end method

.method public final b(J[F)V
    .registers 5

    iget-object v0, p0, Lc5/n1$c;->d:Lf7/a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2, p3}, Lf7/a;->b(J[F)V

    :cond_7
    iget-object v0, p0, Lc5/n1$c;->b:Lf7/a;

    if-eqz v0, :cond_e

    invoke-interface {v0, p1, p2, p3}, Lf7/a;->b(J[F)V

    :cond_e
    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lc5/n1$c;->d:Lf7/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lf7/a;->c()V

    :cond_7
    iget-object v0, p0, Lc5/n1$c;->b:Lf7/a;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lf7/a;->c()V

    :cond_e
    return-void
.end method

.method public final handleMessage(ILjava/lang/Object;)V
    .registers 4

    const/4 v0, 0x6

    if-eq p1, v0, :cond_27

    const/4 v0, 0x7

    if-eq p1, v0, :cond_22

    const/16 v0, 0x2710

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    check-cast p2, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;

    if-nez p2, :cond_15

    const/4 p1, 0x0

    iput-object p1, p0, Lc5/n1$c;->c:Le7/h;

    iput-object p1, p0, Lc5/n1$c;->d:Lf7/a;

    return-void

    :cond_15
    invoke-virtual {p2}, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->getVideoFrameMetadataListener()Le7/h;

    move-result-object p1

    iput-object p1, p0, Lc5/n1$c;->c:Le7/h;

    invoke-virtual {p2}, Lcom/google/android/exoplayer2/video/spherical/SphericalGLSurfaceView;->getCameraMotionListener()Lf7/a;

    move-result-object p1

    iput-object p1, p0, Lc5/n1$c;->d:Lf7/a;

    return-void

    :cond_22
    check-cast p2, Lf7/a;

    iput-object p2, p0, Lc5/n1$c;->b:Lf7/a;

    return-void

    :cond_27
    check-cast p2, Le7/h;

    iput-object p2, p0, Lc5/n1$c;->a:Le7/h;

    return-void
.end method

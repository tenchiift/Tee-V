###### Class com.google.android.exoplayer2.source.rtsp.f (com.google.android.exoplayer2.source.rtsp.f)
.class public final Lcom/google/android/exoplayer2/source/rtsp/f;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;


# instance fields
.field public final a:Lc7/m;

.field public final b:Landroid/os/Handler;

.field public final c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

.field public final d:Lcom/google/android/exoplayer2/source/rtsp/d;

.field public final e:Ljava/util/ArrayList;

.field public final f:Ljava/util/ArrayList;

.field public final g:Lc5/j0;

.field public final h:Lcom/google/android/exoplayer2/source/rtsp/a$a;

.field public i:Lg6/o$a;

.field public j:Lq9/l0;

.field public k:Ljava/io/IOException;

.field public l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

.field public m:J

.field public n:J

.field public o:Z

.field public p:Z

.field public q:Z

.field public r:Z

.field public s:I

.field public t:Z


# direct methods
.method public constructor <init>(Lc7/m;Lcom/google/android/exoplayer2/source/rtsp/l;Landroid/net/Uri;Lc5/j0;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->a:Lc7/m;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->h:Lcom/google/android/exoplayer2/source/rtsp/a$a;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->g:Lc5/j0;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->b:Landroid/os/Handler;

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/f$a;

    invoke-direct {p1, p0}, Lcom/google/android/exoplayer2/source/rtsp/f$a;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    new-instance p2, Lcom/google/android/exoplayer2/source/rtsp/d;

    invoke-direct {p2, p1, p1, p5, p3}, Lcom/google/android/exoplayer2/source/rtsp/d;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f$a;Lcom/google/android/exoplayer2/source/rtsp/f$a;Ljava/lang/String;Landroid/net/Uri;)V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    return-void
.end method

.method public static a(Lcom/google/android/exoplayer2/source/rtsp/f;)V
    .registers 9

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->p:Z

    if-nez v1, :cond_64

    iget-boolean v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->q:Z

    if-eqz v1, :cond_b

    goto :goto_64

    :cond_b
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_25

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    invoke-virtual {v3}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v3

    if-nez v3, :cond_22

    goto :goto_64

    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_25
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->q:Z

    invoke-static {v0}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    new-instance v3, Lq9/r$a;

    invoke-direct {v3}, Lq9/r$a;-><init>()V

    const/4 v4, 0x0

    :goto_32
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v5

    if-ge v4, v5, :cond_56

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    new-instance v6, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-virtual {v5}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-array v7, v2, [Lcom/google/android/exoplayer2/Format;

    aput-object v5, v7, v1

    invoke-direct {v6, v7}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    invoke-virtual {v3, v6}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_32

    :cond_56
    invoke-virtual {v3}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->j:Lq9/l0;

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->i:Lg6/o$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p0}, Lg6/o$a;->e(Lg6/o;)V

    :cond_64
    :goto_64
    return-void
.end method


# virtual methods
.method public final b()Z
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final c(J)J
    .registers 10

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/f;->b()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    return-wide p1

    :cond_9
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_77

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    invoke-virtual {v3, p1, p2, v1}, Lg6/z;->E(JZ)Z

    move-result v3

    if-nez v3, :cond_74

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->m:J

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    iget-object v3, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v5, 0x5

    sget-object v6, Lq9/m0;->g:Lq9/m0;

    invoke-virtual {v2, v5, v4, v6, v3}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    iput-wide p1, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->o:J

    const/4 v0, 0x0

    :goto_40
    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_77

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v3, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    if-nez v3, :cond_71

    iget-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Ln6/b;->e:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x1

    :try_start_61
    iput-boolean v5, v3, Ln6/b;->k:Z

    monitor-exit v4
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_6e

    iget-object v3, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    invoke-virtual {v3, v1}, Lg6/z;->B(Z)V

    iget-object v2, v2, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    iput-wide p1, v2, Lg6/z;->u:J

    goto :goto_71

    :catchall_6e
    move-exception p1

    :try_start_6f
    monitor-exit v4
    :try_end_70
    .catchall {:try_start_6f .. :try_end_70} :catchall_6e

    throw p1

    :cond_71
    :goto_71
    add-int/lit8 v0, v0, 0x1

    goto :goto_40

    :cond_74
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_77
    return-wide p1
.end method

.method public final d()V
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    :goto_4
    iget-object v4, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_1d

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/rtsp/f$b;->c:Ljava/lang/String;

    if-eqz v4, :cond_18

    const/4 v4, 0x1

    goto :goto_19

    :cond_18
    const/4 v4, 0x0

    :goto_19
    and-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1d
    if-eqz v3, :cond_2d

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->r:Z

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/d;->f:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v4}, Ljava/util/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/source/rtsp/d;->b()V

    :cond_2d
    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 4

    return-wide p1
.end method

.method public final g()J
    .registers 11

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    const-wide/high16 v1, -0x8000000000000000L

    if-nez v0, :cond_4a

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_f

    goto :goto_4a

    :cond_f
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/f;->b()Z

    move-result v3

    if-eqz v3, :cond_18

    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    return-wide v0

    :cond_18
    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide v5, 0x7fffffffffffffffL

    const/4 v7, 0x0

    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_3f

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v9, v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    if-nez v9, :cond_3c

    iget-object v4, v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    invoke-virtual {v4}, Lg6/z;->n()J

    move-result-wide v8

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    move-wide v5, v4

    const/4 v4, 0x0

    :cond_3c
    add-int/lit8 v7, v7, 0x1

    goto :goto_20

    :cond_3f
    if-nez v4, :cond_47

    cmp-long v0, v5, v1

    if-nez v0, :cond_46

    goto :goto_47

    :cond_46
    return-wide v5

    :cond_47
    :goto_47
    iget-wide v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->m:J

    return-wide v0

    :cond_4a
    :goto_4a
    return-wide v1
.end method

.method public final h(Lg6/o$a;J)V
    .registers 7

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->i:Lg6/o$a;

    :try_start_4
    iget-object p1, p2, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_6} :catch_28

    :try_start_6
    iget-object p3, p2, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    invoke-static {p1}, Lcom/google/android/exoplayer2/source/rtsp/d;->d(Landroid/net/Uri;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/google/android/exoplayer2/source/rtsp/g;->a(Ljava/net/Socket;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_f} :catch_21

    :try_start_f
    iget-object p3, p2, Lcom/google/android/exoplayer2/source/rtsp/d;->h:Lcom/google/android/exoplayer2/source/rtsp/d$c;

    iget-object v0, p2, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lq9/m0;->g:Lq9/m0;

    const/4 v2, 0x4

    invoke-virtual {p3, v2, v0, v1, p1}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->a(ILjava/lang/String;Ljava/util/Map;Landroid/net/Uri;)Ln6/i;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/google/android/exoplayer2/source/rtsp/d$c;->c(Ln6/i;)V

    return-void

    :catch_21
    move-exception p1

    iget-object p3, p2, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    invoke-static {p3}, Ld7/j0;->i(Ljava/io/Closeable;)V

    throw p1
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_28} :catch_28

    :catch_28
    move-exception p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->k:Ljava/io/IOException;

    invoke-static {p2}, Ld7/j0;->i(Ljava/io/Closeable;)V

    return-void
.end method

.method public final i()J
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/f;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final k()J
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 13

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_17

    aget-object v2, p3, v1

    if-eqz v2, :cond_14

    aget-object v2, p1, v1

    if-eqz v2, :cond_11

    aget-boolean v2, p2, v1

    if-nez v2, :cond_14

    :cond_11
    const/4 v2, 0x0

    aput-object v2, p3, v1

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_17
    iget-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_1d
    array-length v2, p1

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    const/4 v4, 0x1

    if-ge v1, v2, :cond_5b

    aget-object v2, p1, v1

    if-nez v2, :cond_28

    goto :goto_58

    :cond_28
    invoke-interface {v2}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v2

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->j:Lq9/l0;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v5, v2}, Lq9/r;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->j:Lq9/l0;

    invoke-virtual {v3, v2}, Lq9/r;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_58

    aget-object v2, p3, v1

    if-nez v2, :cond_58

    new-instance v2, Lcom/google/android/exoplayer2/source/rtsp/f$d;

    invoke-direct {v2, p0, v5}, Lcom/google/android/exoplayer2/source/rtsp/f$d;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f;I)V

    aput-object v2, p3, v1

    aput-boolean v4, p4, v1

    :cond_58
    :goto_58
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_5b
    :goto_5b
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_75

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object p3, p1, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_72

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a()V

    :cond_72
    add-int/lit8 v0, v0, 0x1

    goto :goto_5b

    :cond_75
    iput-boolean v4, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->r:Z

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/f;->d()V

    return-wide p5
.end method

.method public final n()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->k:Ljava/io/IOException;

    if-nez v0, :cond_5

    return-void

    :cond_5
    throw v0
.end method

.method public final o(J)Z
    .registers 3

    iget-boolean p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->q:Z

    invoke-static {v0}, Ld7/a;->d(Z)V

    new-instance v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->j:Lq9/l0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    new-array v2, v2, [Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-virtual {v1, v2}, Lq9/p;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v0, v1}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    return-object v0
.end method

.method public final s(JZ)V
    .registers 7

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/rtsp/f;->b()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_23

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_23

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v2, v1, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    if-nez v2, :cond_20

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    const/4 v2, 0x1

    invoke-virtual {v1, p1, p2, p3, v2}, Lg6/z;->h(JZZ)V

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_23
    :goto_23
    return-void
.end method

.method public final t(J)V
    .registers 3

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.f.a (com.google.android.exoplayer2.source.rtsp.f$a)
.class public final Lcom/google/android/exoplayer2/source/rtsp/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/j;
.implements Lc7/x$a;
.implements Lg6/z$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ll5/j;",
        "Lc7/x$a<",
        "Lcom/google/android/exoplayer2/source/rtsp/b;",
        ">;",
        "Lg6/z$c;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/source/rtsp/f;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    return-void
.end method


# virtual methods
.method public final a(Ll5/u;)V
    .registers 2

    return-void
.end method

.method public final b(II)Ll5/w;
    .registers 3

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object p2, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    return-object p1
.end method

.method public final c(JLq9/r;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lq9/r<",
            "Ln6/k;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_b
    invoke-virtual {p3}, Ljava/util/AbstractCollection;->size()I

    move-result v3

    if-ge v2, v3, :cond_26

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ln6/k;

    iget-object v3, v3, Ln6/k;->c:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_26
    const/4 v2, 0x0

    :goto_27
    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_6c

    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v4, v3, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object v4, v4, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_69

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    new-instance p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Server did not provide timing for track "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v3, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object v0, v0, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-object p2, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    return-void

    :cond_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_27

    :cond_6c
    const/4 v0, 0x0

    :goto_6d
    invoke-virtual {p3}, Ljava/util/AbstractCollection;->size()I

    move-result v2

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v0, v2, :cond_e6

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln6/k;

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v6, v2, Ln6/k;->c:Landroid/net/Uri;

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    const/4 v7, 0x0

    :goto_85
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_af

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v8, v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    if-nez v8, :cond_ac

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v8, v8, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v9, v8, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v9, v9, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object v9, v9, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {v9, v6}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ac

    iget-object v5, v8, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    goto :goto_b0

    :cond_ac
    add-int/lit8 v7, v7, 0x1

    goto :goto_85

    :cond_af
    const/4 v5, 0x0

    :goto_b0
    if-nez v5, :cond_b3

    goto :goto_e3

    :cond_b3
    iget-wide v6, v2, Ln6/k;->a:J

    cmp-long v8, v6, v3

    if-eqz v8, :cond_c6

    iget-object v3, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v3, v3, Ln6/b;->h:Z

    if-nez v3, :cond_c6

    iget-object v3, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    iput-wide v6, v3, Ln6/b;->i:J

    :cond_c6
    iget v3, v2, Ln6/k;->b:I

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v4, v4, Ln6/b;->h:Z

    if-nez v4, :cond_d5

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->g:Ln6/b;

    iput v3, v4, Ln6/b;->j:I

    :cond_d5
    iget-object v3, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    invoke-virtual {v3}, Lcom/google/android/exoplayer2/source/rtsp/f;->b()Z

    move-result v3

    if-eqz v3, :cond_e3

    iget-wide v2, v2, Ln6/k;->a:J

    iput-wide p1, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->i:J

    iput-wide v2, v5, Lcom/google/android/exoplayer2/source/rtsp/b;->j:J

    :cond_e3
    :goto_e3
    add-int/lit8 v0, v0, 0x1

    goto :goto_6d

    :cond_e6
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/rtsp/f;->b()Z

    move-result p1

    if-eqz p1, :cond_f2

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-wide v3, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->n:J

    :cond_f2
    return-void
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 8

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-boolean p3, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->q:Z

    if-nez p3, :cond_b

    iput-object p6, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->k:Ljava/io/IOException;

    goto :goto_2e

    :cond_b
    invoke-virtual {p6}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p3

    instance-of p3, p3, Ljava/net/BindException;

    if-eqz p3, :cond_1f

    iget p1, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->s:I

    add-int/lit8 p3, p1, 0x1

    iput p3, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->s:I

    const/4 p2, 0x3

    if-ge p1, p2, :cond_2e

    sget-object p1, Lc7/x;->d:Lc7/x$b;

    return-object p1

    :cond_1f
    new-instance p3, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/rtsp/b;->b:Ln6/h;

    iget-object p1, p1, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1, p6}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p3, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    :cond_2e
    :goto_2e
    sget-object p1, Lc7/x;->e:Lc7/x$b;

    return-object p1
.end method

.method public final e()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->b:Landroid/os/Handler;

    new-instance v2, Lah/p5;

    const/16 v3, 0xa

    invoke-direct {v2, v0, v3}, Lah/p5;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/io/IOException;)V
    .registers 4

    if-nez p2, :cond_8

    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_e

    :cond_8
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p2, v0

    :goto_e
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-object p2, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->k:Ljava/io/IOException;

    return-void
.end method

.method public final g(Ln6/j;Lq9/l0;)V
    .registers 11

    iget-wide v0, p1, Ln6/j;->b:J

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    iget v4, p2, Lq9/l0;->d:I

    iget-object v5, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    if-ge v3, v4, :cond_2a

    invoke-virtual {p2, v3}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ln6/h;

    new-instance v6, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v7, v5, Lcom/google/android/exoplayer2/source/rtsp/f;->h:Lcom/google/android/exoplayer2/source/rtsp/a$a;

    invoke-direct {v6, v5, v4, v3, v7}, Lcom/google/android/exoplayer2/source/rtsp/f$c;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f;Ln6/h;ILcom/google/android/exoplayer2/source/rtsp/a$a;)V

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v6, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/rtsp/f;->c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/rtsp/f$c;->b:Lc7/x;

    invoke-virtual {v6, v4, v5, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_2a
    iget-object p2, v5, Lcom/google/android/exoplayer2/source/rtsp/f;->g:Lc5/j0;

    iget-object p2, p2, Lc5/j0;->a:Ljava/lang/Object;

    check-cast p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;

    iget-wide v3, p1, Ln6/j;->a:J

    sub-long v3, v0, v3

    invoke-static {v3, v4}, Lc5/f;->b(J)J

    move-result-wide v3

    iput-wide v3, p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->k:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 p1, 0x1

    cmp-long v5, v0, v3

    if-nez v5, :cond_46

    const/4 v5, 0x1

    goto :goto_47

    :cond_46
    const/4 v5, 0x0

    :goto_47
    xor-int/2addr v5, p1

    iput-boolean v5, p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->l:Z

    cmp-long v5, v0, v3

    if-nez v5, :cond_4f

    goto :goto_50

    :cond_4f
    const/4 p1, 0x0

    :goto_50
    iput-boolean p1, p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->m:Z

    iput-boolean v2, p2, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->n:Z

    invoke-virtual {p2}, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource;->v()V

    return-void
.end method

.method public final bridge synthetic m(Lc7/x$d;JJZ)V
    .registers 7

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/b;

    return-void
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 14

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    invoke-virtual {p2}, Lcom/google/android/exoplayer2/source/rtsp/f;->g()J

    move-result-wide p3

    iget-object p5, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-nez v2, :cond_cc

    iget-boolean p1, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->t:Z

    if-nez p1, :cond_e6

    iget-object p1, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->f:Ljava/util/ArrayList;

    iget-object p3, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    iget-object p4, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p5, 0x0

    :try_start_1e
    invoke-virtual {p4}, Lcom/google/android/exoplayer2/source/rtsp/d;->close()V

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/g;

    new-instance v1, Lcom/google/android/exoplayer2/source/rtsp/d$b;

    invoke-direct {v1, p4}, Lcom/google/android/exoplayer2/source/rtsp/d$b;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d;)V

    invoke-direct {v0, v1}, Lcom/google/android/exoplayer2/source/rtsp/g;-><init>(Lcom/google/android/exoplayer2/source/rtsp/d$b;)V

    iput-object v0, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-object v1, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->c:Landroid/net/Uri;

    invoke-static {v1}, Lcom/google/android/exoplayer2/source/rtsp/d;->d(Landroid/net/Uri;)Ljava/net/Socket;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/source/rtsp/g;->a(Ljava/net/Socket;)V

    const/4 v0, 0x0

    iput-object v0, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->j:Ljava/lang/String;

    iput-boolean p5, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->n:Z

    iput-object v0, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->l:Lcom/google/android/exoplayer2/source/rtsp/c;
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_3d} :catch_3e

    goto :goto_4a

    :catch_3e
    move-exception v0

    iget-object p4, p4, Lcom/google/android/exoplayer2/source/rtsp/d;->b:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    new-instance v1, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    iget-object p4, p4, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-object v1, p4, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    :goto_4a
    iget-object p4, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->h:Lcom/google/android/exoplayer2/source/rtsp/a$a;

    invoke-interface {p4}, Lcom/google/android/exoplayer2/source/rtsp/a$a;->b()Lcom/google/android/exoplayer2/source/rtsp/a$a;

    move-result-object p4

    if-nez p4, :cond_5c

    new-instance p1, Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    const-string p3, "No fallback data channel factory for TCP retry"

    invoke-direct {p1, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-object p1, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    goto :goto_c8

    :cond_5c
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_6f
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_a6

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v4, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    iget-object v5, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    if-nez v4, :cond_a0

    new-instance v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v4, v5, Lcom/google/android/exoplayer2/source/rtsp/f$b;->a:Ln6/h;

    invoke-direct {v3, p2, v4, v2, p4}, Lcom/google/android/exoplayer2/source/rtsp/f$c;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f;Ln6/h;ILcom/google/android/exoplayer2/source/rtsp/a$a;)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v6, v4, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v7, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->b:Lc7/x;

    invoke-virtual {v3, v6, v7, p5}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    :cond_a0
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a3
    :goto_a3
    add-int/lit8 v2, v2, 0x1

    goto :goto_6f

    :cond_a6
    invoke-static {p3}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object p4

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_b6
    invoke-virtual {p4}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    if-ge p5, p1, :cond_c8

    invoke-interface {p4, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a()V

    add-int/lit8 p5, p5, 0x1

    goto :goto_b6

    :cond_c8
    :goto_c8
    const/4 p1, 0x1

    iput-boolean p1, p2, Lcom/google/android/exoplayer2/source/rtsp/f;->t:Z

    return-void

    :cond_cc
    const/4 p2, 0x0

    :goto_cd
    invoke-virtual {p5}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p2, p3, :cond_e6

    invoke-virtual {p5, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object p4, p3, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object p4, p4, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    if-ne p4, p1, :cond_e3

    invoke-virtual {p3}, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a()V

    return-void

    :cond_e3
    add-int/lit8 p2, p2, 0x1

    goto :goto_cd

    :cond_e6
    return-void
.end method

.method public final r()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$a;->a:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->b:Landroid/os/Handler;

    new-instance v2, Landroidx/mediarouter/media/b0;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Landroidx/mediarouter/media/b0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.f.b (com.google.android.exoplayer2.source.rtsp.f$b)
.class public final Lcom/google/android/exoplayer2/source/rtsp/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:Ln6/h;

.field public final b:Lcom/google/android/exoplayer2/source/rtsp/b;

.field public c:Ljava/lang/String;

.field public final synthetic d:Lcom/google/android/exoplayer2/source/rtsp/f;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/f;Ln6/h;ILcom/google/android/exoplayer2/source/rtsp/a$a;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->d:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->a:Ln6/h;

    new-instance v3, Lc5/p;

    const/4 v0, 0x2

    invoke-direct {v3, p0, v0}, Lc5/p;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/b;

    iget-object v4, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    move-object v2, p2

    move v1, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/google/android/exoplayer2/source/rtsp/b;-><init>(ILn6/h;Lc5/p;Ll5/j;Lcom/google/android/exoplayer2/source/rtsp/a$a;)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.f.c (com.google.android.exoplayer2.source.rtsp.f$c)
.class public final Lcom/google/android/exoplayer2/source/rtsp/f$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

.field public final b:Lc7/x;

.field public final c:Lg6/z;

.field public d:Z

.field public e:Z

.field public final synthetic f:Lcom/google/android/exoplayer2/source/rtsp/f;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/f;Ln6/h;ILcom/google/android/exoplayer2/source/rtsp/a$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->f:Lcom/google/android/exoplayer2/source/rtsp/f;

    new-instance v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/google/android/exoplayer2/source/rtsp/f$b;-><init>(Lcom/google/android/exoplayer2/source/rtsp/f;Ln6/h;ILcom/google/android/exoplayer2/source/rtsp/a$a;)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    new-instance p2, Lc7/x;

    const-string p4, "ExoPlayer:RtspMediaPeriod:RtspLoaderWrapper "

    invoke-static {p3, p4}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->b:Lc7/x;

    iget-object p2, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->a:Lc7/m;

    new-instance p3, Lg6/z;

    const/4 p4, 0x0

    invoke-direct {p3, p2, p4, p4, p4}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/rtsp/f;->c:Lcom/google/android/exoplayer2/source/rtsp/f$a;

    iput-object p1, p3, Lg6/z;->g:Lg6/z$c;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->a:Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->b:Lcom/google/android/exoplayer2/source/rtsp/b;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/google/android/exoplayer2/source/rtsp/b;->h:Z

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->f:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    iput-boolean v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    const/4 v1, 0x0

    :goto_14
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_2a

    iget-boolean v3, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-boolean v4, v4, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    and-int/2addr v3, v4

    iput-boolean v3, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->o:Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_2a
    return-void
.end method

###### Class com.google.android.exoplayer2.source.rtsp.f.d (com.google.android.exoplayer2.source.rtsp.f$d)
.class public final Lcom/google/android/exoplayer2/source/rtsp/f$d;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public final a:I

.field public final synthetic b:Lcom/google/android/exoplayer2/source/rtsp/f;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/rtsp/f;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->b:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput p2, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->a:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->b:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f;->l:Lcom/google/android/exoplayer2/source/rtsp/RtspMediaSource$a;

    if-nez v0, :cond_7

    return-void

    :cond_7
    throw v0
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 6

    iget v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->a:I

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->b:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    iget-boolean v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    invoke-virtual {v1, p1, p2, p3, v0}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result p1

    return p1
.end method

.method public final e(J)I
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public final isReady()Z
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->a:I

    iget-object v1, p0, Lcom/google/android/exoplayer2/source/rtsp/f$d;->b:Lcom/google/android/exoplayer2/source/rtsp/f;

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/rtsp/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->c:Lg6/z;

    iget-boolean v0, v0, Lcom/google/android/exoplayer2/source/rtsp/f$c;->d:Z

    invoke-virtual {v1, v0}, Lg6/z;->u(Z)Z

    move-result v0

    return v0
.end method

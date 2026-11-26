###### Class c5.v0 (c5.v0)
.class public final Lc5/v0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:[Lg6/a0;

.field public d:Z

.field public e:Z

.field public f:Lc5/w0;

.field public g:Z

.field public final h:[Z

.field public final i:[Lc5/k1;

.field public final j:Lb7/h;

.field public final k:Lc5/b1;

.field public l:Lc5/v0;

.field public m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public n:Lb7/i;

.field public o:J


# direct methods
.method public constructor <init>([Lc5/k1;JLb7/h;Lc7/m;Lc5/b1;Lc5/w0;Lb7/i;)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/v0;->i:[Lc5/k1;

    iput-wide p2, p0, Lc5/v0;->o:J

    iput-object p4, p0, Lc5/v0;->j:Lb7/h;

    iput-object p6, p0, Lc5/v0;->k:Lc5/b1;

    iget-object p2, p7, Lc5/w0;->a:Lg6/q$a;

    iget-object p3, p2, Lg6/p;->a:Ljava/lang/Object;

    iput-object p3, p0, Lc5/v0;->b:Ljava/lang/Object;

    iput-object p7, p0, Lc5/v0;->f:Lc5/w0;

    sget-object p3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->d:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p3, p0, Lc5/v0;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p8, p0, Lc5/v0;->n:Lb7/i;

    array-length p3, p1

    new-array p3, p3, [Lg6/a0;

    iput-object p3, p0, Lc5/v0;->c:[Lg6/a0;

    array-length p1, p1

    new-array p1, p1, [Z

    iput-object p1, p0, Lc5/v0;->h:[Z

    iget-wide p3, p7, Lc5/w0;->b:J

    iget-wide v5, p7, Lc5/w0;->d:J

    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p2, Lg6/p;->a:Ljava/lang/Object;

    sget p7, Lc5/a;->d:I

    check-cast p1, Landroid/util/Pair;

    iget-object p7, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {p2, p1}, Lg6/q$a;->b(Ljava/lang/Object;)Lg6/q$a;

    move-result-object p1

    iget-object p2, p6, Lc5/b1;->c:Ljava/util/HashMap;

    invoke-virtual {p2, p7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lc5/b1$c;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p7, p6, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {p7, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p7, p6, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {p7, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p7

    check-cast p7, Lc5/b1$b;

    if-eqz p7, :cond_59

    iget-object p8, p7, Lc5/b1$b;->a:Lg6/q;

    iget-object p7, p7, Lc5/b1$b;->b:Lc5/a1;

    invoke-interface {p8, p7}, Lg6/q;->h(Lg6/q$b;)V

    :cond_59
    iget-object p7, p2, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {p7, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p7, p2, Lc5/b1$c;->a:Lg6/m;

    invoke-virtual {p7, p1, p5, p3, p4}, Lg6/m;->y(Lg6/q$a;Lc7/m;J)Lg6/l;

    move-result-object v1

    iget-object p1, p6, Lc5/b1;->b:Ljava/util/IdentityHashMap;

    invoke-virtual {p1, v1, p2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p6}, Lc5/b1;->c()V

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p3, v5, p1

    if-eqz p3, :cond_7e

    new-instance v0, Lg6/d;

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v6}, Lg6/d;-><init>(Lg6/o;ZJJ)V

    move-object v1, v0

    :cond_7e
    iput-object v1, p0, Lc5/v0;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lb7/i;JZ[Z)J
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    iget v4, v1, Lb7/i;->a:I

    const/4 v5, 0x1

    if-ge v3, v4, :cond_1e

    if-nez p4, :cond_16

    iget-object v4, v0, Lc5/v0;->n:Lb7/i;

    invoke-virtual {v1, v4, v3}, Lb7/i;->a(Lb7/i;I)Z

    move-result v4

    if-eqz v4, :cond_16

    goto :goto_17

    :cond_16
    const/4 v5, 0x0

    :goto_17
    iget-object v4, v0, Lc5/v0;->h:[Z

    aput-boolean v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_1e
    const/4 v3, 0x0

    :goto_1f
    iget-object v4, v0, Lc5/v0;->i:[Lc5/k1;

    array-length v6, v4

    const/4 v7, 0x7

    iget-object v8, v0, Lc5/v0;->c:[Lg6/a0;

    if-ge v3, v6, :cond_35

    aget-object v4, v4, v3

    invoke-interface {v4}, Lc5/k1;->getTrackType()I

    move-result v4

    if-ne v4, v7, :cond_32

    const/4 v4, 0x0

    aput-object v4, v8, v3

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_35
    invoke-virtual {v0}, Lc5/v0;->b()V

    iput-object v1, v0, Lc5/v0;->n:Lb7/i;

    invoke-virtual {v0}, Lc5/v0;->c()V

    iget-object v10, v1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v11, v0, Lc5/v0;->h:[Z

    iget-object v12, v0, Lc5/v0;->c:[Lg6/a0;

    iget-object v9, v0, Lc5/v0;->a:Ljava/lang/Object;

    move-wide/from16 v14, p2

    move-object/from16 v13, p5

    invoke-interface/range {v9 .. v15}, Lg6/o;->l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J

    move-result-wide v9

    const/4 v3, 0x0

    :goto_4e
    array-length v6, v4

    if-ge v3, v6, :cond_6b

    aget-object v6, v4, v3

    invoke-interface {v6}, Lc5/k1;->getTrackType()I

    move-result v6

    if-ne v6, v7, :cond_68

    iget-object v6, v0, Lc5/v0;->n:Lb7/i;

    invoke-virtual {v6, v3}, Lb7/i;->b(I)Z

    move-result v6

    if-eqz v6, :cond_68

    new-instance v6, Lg6/h;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    aput-object v6, v8, v3

    :cond_68
    add-int/lit8 v3, v3, 0x1

    goto :goto_4e

    :cond_6b
    iput-boolean v2, v0, Lc5/v0;->e:Z

    const/4 v3, 0x0

    :goto_6e
    array-length v6, v8

    if-ge v3, v6, :cond_96

    aget-object v6, v8, v3

    if-eqz v6, :cond_87

    invoke-virtual {v1, v3}, Lb7/i;->b(I)Z

    move-result v6

    invoke-static {v6}, Ld7/a;->d(Z)V

    aget-object v6, v4, v3

    invoke-interface {v6}, Lc5/k1;->getTrackType()I

    move-result v6

    if-eq v6, v7, :cond_93

    iput-boolean v5, v0, Lc5/v0;->e:Z

    goto :goto_93

    :cond_87
    iget-object v6, v1, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v6, v6, v3

    if-nez v6, :cond_8f

    const/4 v6, 0x1

    goto :goto_90

    :cond_8f
    const/4 v6, 0x0

    :goto_90
    invoke-static {v6}, Ld7/a;->d(Z)V

    :cond_93
    :goto_93
    add-int/lit8 v3, v3, 0x1

    goto :goto_6e

    :cond_96
    return-wide v9
.end method

.method public final b()V
    .registers 4

    iget-object v0, p0, Lc5/v0;->l:Lc5/v0;

    if-nez v0, :cond_1f

    const/4 v0, 0x0

    :goto_5
    iget-object v1, p0, Lc5/v0;->n:Lb7/i;

    iget v2, v1, Lb7/i;->a:I

    if-ge v0, v2, :cond_1f

    invoke-virtual {v1, v0}, Lb7/i;->b(I)Z

    move-result v1

    iget-object v2, p0, Lc5/v0;->n:Lb7/i;

    iget-object v2, v2, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v2, v2, v0

    if-eqz v1, :cond_1c

    if-eqz v2, :cond_1c

    invoke-interface {v2}, Lcom/google/android/exoplayer2/trackselection/b;->disable()V

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1f
    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lc5/v0;->l:Lc5/v0;

    if-nez v0, :cond_1f

    const/4 v0, 0x0

    :goto_5
    iget-object v1, p0, Lc5/v0;->n:Lb7/i;

    iget v2, v1, Lb7/i;->a:I

    if-ge v0, v2, :cond_1f

    invoke-virtual {v1, v0}, Lb7/i;->b(I)Z

    move-result v1

    iget-object v2, p0, Lc5/v0;->n:Lb7/i;

    iget-object v2, v2, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    aget-object v2, v2, v0

    if-eqz v1, :cond_1c

    if-eqz v2, :cond_1c

    invoke-interface {v2}, Lcom/google/android/exoplayer2/trackselection/b;->k()V

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_1f
    return-void
.end method

.method public final d()J
    .registers 6

    iget-boolean v0, p0, Lc5/v0;->d:Z

    if-nez v0, :cond_9

    iget-object v0, p0, Lc5/v0;->f:Lc5/w0;

    iget-wide v0, v0, Lc5/w0;->b:J

    return-wide v0

    :cond_9
    iget-boolean v0, p0, Lc5/v0;->e:Z

    const-wide/high16 v1, -0x8000000000000000L

    if-eqz v0, :cond_16

    iget-object v0, p0, Lc5/v0;->a:Ljava/lang/Object;

    invoke-interface {v0}, Lg6/b0;->g()J

    move-result-wide v3

    goto :goto_17

    :cond_16
    move-wide v3, v1

    :goto_17
    cmp-long v0, v3, v1

    if-nez v0, :cond_20

    iget-object v0, p0, Lc5/v0;->f:Lc5/w0;

    iget-wide v0, v0, Lc5/w0;->e:J

    return-wide v0

    :cond_20
    return-wide v3
.end method

.method public final e()J
    .registers 5

    iget-object v0, p0, Lc5/v0;->f:Lc5/w0;

    iget-wide v0, v0, Lc5/w0;->b:J

    iget-wide v2, p0, Lc5/v0;->o:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public final f()V
    .registers 4

    invoke-virtual {p0}, Lc5/v0;->b()V

    iget-object v0, p0, Lc5/v0;->a:Ljava/lang/Object;

    :try_start_5
    instance-of v1, v0, Lg6/d;
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_7} :catch_13

    iget-object v2, p0, Lc5/v0;->k:Lc5/b1;

    if-eqz v1, :cond_15

    :try_start_b
    check-cast v0, Lg6/d;

    iget-object v0, v0, Lg6/d;->a:Lg6/o;

    invoke-virtual {v2, v0}, Lc5/b1;->f(Lg6/o;)V

    return-void

    :catch_13
    move-exception v0

    goto :goto_19

    :cond_15
    invoke-virtual {v2, v0}, Lc5/b1;->f(Lg6/o;)V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_18} :catch_13

    return-void

    :goto_19
    const-string v1, "MediaPeriodHolder"

    const-string v2, "Period release failed."

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final g(FLc5/q1;)Lb7/i;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    iget-object v0, p0, Lc5/v0;->m:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v1, p0, Lc5/v0;->f:Lc5/w0;

    iget-object v1, v1, Lc5/w0;->a:Lg6/q$a;

    iget-object v2, p0, Lc5/v0;->j:Lb7/h;

    iget-object v3, p0, Lc5/v0;->i:[Lc5/k1;

    invoke-virtual {v2, v3, v0, v1, p2}, Lb7/h;->b([Lc5/k1;Lcom/google/android/exoplayer2/source/TrackGroupArray;Lg6/q$a;Lc5/q1;)Lb7/i;

    move-result-object p2

    iget-object v0, p2, Lb7/i;->c:[Lcom/google/android/exoplayer2/trackselection/b;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_1e

    aget-object v3, v0, v2

    if-eqz v3, :cond_1b

    invoke-interface {v3, p1}, Lcom/google/android/exoplayer2/trackselection/b;->f(F)V

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_1e
    return-object p2
.end method

.method public final h()V
    .registers 7

    iget-object v0, p0, Lc5/v0;->a:Ljava/lang/Object;

    instance-of v1, v0, Lg6/d;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lc5/v0;->f:Lc5/w0;

    iget-wide v1, v1, Lc5/w0;->d:J

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v1, v3

    if-nez v5, :cond_15

    const-wide/high16 v1, -0x8000000000000000L

    :cond_15
    check-cast v0, Lg6/d;

    const-wide/16 v3, 0x0

    iput-wide v3, v0, Lg6/d;->e:J

    iput-wide v1, v0, Lg6/d;->f:J

    :cond_1d
    return-void
.end method

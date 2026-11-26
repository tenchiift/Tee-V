###### Class i6.h (i6.h)
.class public final Li6/h;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;
.implements Lg6/b0;
.implements Lc7/x$a;
.implements Lc7/x$e;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Li6/i;",
        ">",
        "Ljava/lang/Object;",
        "Lg6/a0;",
        "Lg6/b0;",
        "Lc7/x$a<",
        "Li6/e;",
        ">;",
        "Lc7/x$e;"
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:[I

.field public final c:[Lcom/google/android/exoplayer2/Format;

.field public final d:[Z

.field public final e:Li6/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final f:Ljava/lang/Object;

.field public final g:Lg6/u$a;

.field public final h:Lc7/w;

.field public final i:Lc7/x;

.field public final j:Li6/g;

.field public final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Li6/a;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Li6/a;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Lg6/z;

.field public final n:[Lg6/z;

.field public final o:Li6/c;

.field public p:Li6/e;

.field public q:Lcom/google/android/exoplayer2/Format;

.field public r:Li6/h$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li6/h$b<",
            "TT;>;"
        }
    .end annotation
.end field

.field public s:J

.field public t:J

.field public u:I

.field public v:Li6/a;

.field public w:Z


# direct methods
.method public constructor <init>(I[I[Lcom/google/android/exoplayer2/Format;Li6/i;Lg6/b0$a;Lc7/m;JLcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[I[",
            "Lcom/google/android/exoplayer2/Format;",
            "TT;",
            "Lg6/b0$a<",
            "Li6/h<",
            "TT;>;>;",
            "Lc7/m;",
            "J",
            "Lcom/google/android/exoplayer2/drm/e;",
            "Lcom/google/android/exoplayer2/drm/d$a;",
            "Lc7/w;",
            "Lg6/u$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Li6/h;->a:I

    const/4 v0, 0x0

    if-nez p2, :cond_a

    new-array p2, v0, [I

    :cond_a
    iput-object p2, p0, Li6/h;->b:[I

    if-nez p3, :cond_10

    new-array p3, v0, [Lcom/google/android/exoplayer2/Format;

    :cond_10
    iput-object p3, p0, Li6/h;->c:[Lcom/google/android/exoplayer2/Format;

    iput-object p4, p0, Li6/h;->e:Li6/i;

    iput-object p5, p0, Li6/h;->f:Ljava/lang/Object;

    iput-object p12, p0, Li6/h;->g:Lg6/u$a;

    iput-object p11, p0, Li6/h;->h:Lc7/w;

    new-instance p3, Lc7/x;

    const-string p4, "ChunkSampleStream"

    invoke-direct {p3, p4}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Li6/h;->i:Lc7/x;

    new-instance p3, Li6/g;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Li6/h;->j:Li6/g;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-static {p3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p3

    iput-object p3, p0, Li6/h;->l:Ljava/util/List;

    array-length p2, p2

    new-array p3, p2, [Lg6/z;

    iput-object p3, p0, Li6/h;->n:[Lg6/z;

    new-array p3, p2, [Z

    iput-object p3, p0, Li6/h;->d:[Z

    add-int/lit8 p3, p2, 0x1

    new-array p4, p3, [I

    new-array p3, p3, [Lg6/z;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p11, Lg6/z;

    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p11, p6, p5, p9, p10}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object p11, p0, Li6/h;->m:Lg6/z;

    aput p1, p4, v0

    aput-object p11, p3, v0

    :goto_5b
    if-ge v0, p2, :cond_73

    new-instance p1, Lg6/z;

    const/4 p5, 0x0

    invoke-direct {p1, p6, p5, p5, p5}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iget-object p5, p0, Li6/h;->n:[Lg6/z;

    aput-object p1, p5, v0

    add-int/lit8 p5, v0, 0x1

    aput-object p1, p3, p5

    iget-object p1, p0, Li6/h;->b:[I

    aget p1, p1, v0

    aput p1, p4, p5

    move v0, p5

    goto :goto_5b

    :cond_73
    new-instance p1, Li6/c;

    invoke-direct {p1, p4, p3}, Li6/c;-><init>([I[Lg6/z;)V

    iput-object p1, p0, Li6/h;->o:Li6/c;

    iput-wide p7, p0, Li6/h;->s:J

    iput-wide p7, p0, Li6/h;->t:J

    return-void
.end method


# virtual methods
.method public final A(J)V
    .registers 13

    iput-wide p1, p0, Li6/h;->t:J

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_b

    iput-wide p1, p0, Li6/h;->s:J

    return-void

    :cond_b
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_d
    iget-object v2, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_36

    iget-object v2, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li6/a;

    iget-wide v4, v2, Li6/e;->g:J

    cmp-long v6, v4, p1

    if-nez v6, :cond_30

    iget-wide v4, v2, Li6/a;->k:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v9, v4, v7

    if-nez v9, :cond_30

    goto :goto_37

    :cond_30
    if-lez v6, :cond_33

    goto :goto_36

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_36
    :goto_36
    move-object v2, v3

    :goto_37
    const/4 v1, 0x1

    if-eqz v2, :cond_5f

    iget-object v4, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v2, v0}, Li6/a;->e(I)I

    move-result v2

    monitor-enter v4

    :try_start_41
    invoke-virtual {v4}, Lg6/z;->C()V

    iget v5, v4, Lg6/z;->r:I

    if-lt v2, v5, :cond_5a

    iget v6, v4, Lg6/z;->q:I

    add-int/2addr v6, v5

    if-le v2, v6, :cond_4e

    goto :goto_5a

    :cond_4e
    const-wide/high16 v6, -0x8000000000000000L

    iput-wide v6, v4, Lg6/z;->u:J

    sub-int/2addr v2, v5

    iput v2, v4, Lg6/z;->t:I
    :try_end_55
    .catchall {:try_start_41 .. :try_end_55} :catchall_58

    monitor-exit v4

    const/4 v2, 0x1

    goto :goto_70

    :catchall_58
    move-exception p1

    goto :goto_5d

    :cond_5a
    :goto_5a
    monitor-exit v4

    const/4 v2, 0x0

    goto :goto_70

    :goto_5d
    :try_start_5d
    monitor-exit v4
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_58

    throw p1

    :cond_5f
    iget-object v2, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {p0}, Li6/h;->i()J

    move-result-wide v4

    cmp-long v6, p1, v4

    if-gez v6, :cond_6b

    const/4 v4, 0x1

    goto :goto_6c

    :cond_6b
    const/4 v4, 0x0

    :goto_6c
    invoke-virtual {v2, p1, p2, v4}, Lg6/z;->E(JZ)Z

    move-result v2

    :goto_70
    if-eqz v2, :cond_8b

    iget-object v2, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v2

    invoke-virtual {p0, v2, v0}, Li6/h;->y(II)I

    move-result v2

    iput v2, p0, Li6/h;->u:I

    iget-object v2, p0, Li6/h;->n:[Lg6/z;

    array-length v3, v2

    :goto_81
    if-ge v0, v3, :cond_cd

    aget-object v4, v2, v0

    invoke-virtual {v4, p1, p2, v1}, Lg6/z;->E(JZ)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_81

    :cond_8b
    iput-wide p1, p0, Li6/h;->s:J

    iput-boolean v0, p0, Li6/h;->w:Z

    iget-object p1, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iput v0, p0, Li6/h;->u:I

    iget-object p1, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {p1}, Lc7/x;->d()Z

    move-result p1

    if-eqz p1, :cond_b6

    iget-object p1, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {p1}, Lg6/z;->i()V

    iget-object p1, p0, Li6/h;->n:[Lg6/z;

    array-length p2, p1

    :goto_a6
    if-ge v0, p2, :cond_b0

    aget-object v1, p1, v0

    invoke-virtual {v1}, Lg6/z;->i()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a6

    :cond_b0
    iget-object p1, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {p1}, Lc7/x;->b()V

    return-void

    :cond_b6
    iget-object p1, p0, Li6/h;->i:Lc7/x;

    iput-object v3, p1, Lc7/x;->c:Ljava/io/IOException;

    iget-object p1, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {p1, v0}, Lg6/z;->B(Z)V

    iget-object p1, p0, Li6/h;->n:[Lg6/z;

    array-length p2, p1

    const/4 v1, 0x0

    :goto_c3
    if-ge v1, p2, :cond_cd

    aget-object v2, p1, v1

    invoke-virtual {v2, v0}, Lg6/z;->B(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c3

    :cond_cd
    return-void
.end method

.method public final a()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->a()V

    iget-object v1, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v1}, Lg6/z;->w()V

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Li6/h;->e:Li6/i;

    invoke-interface {v0}, Li6/i;->a()V

    :cond_15
    return-void
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 7

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_18

    :cond_7
    iget-object v0, p0, Li6/h;->v:Li6/a;

    iget-object v1, p0, Li6/h;->m:Lg6/z;

    if-eqz v0, :cond_1a

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Li6/a;->e(I)I

    move-result v0

    invoke-virtual {v1}, Lg6/z;->q()I

    move-result v2

    if-gt v0, v2, :cond_1a

    :goto_18
    const/4 p1, -0x3

    return p1

    :cond_1a
    invoke-virtual {p0}, Li6/h;->x()V

    iget-boolean v0, p0, Li6/h;->w:Z

    invoke-virtual {v1, p1, p2, p3, v0}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result p1

    return p1
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Li6/e;

    iget-object v2, v1, Li6/e;->i:Lc7/b0;

    iget-wide v2, v2, Lc7/b0;->b:J

    instance-of v4, v1, Li6/a;

    iget-object v5, v0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    cmp-long v11, v2, v8

    if-eqz v11, :cond_26

    if-eqz v4, :cond_26

    invoke-virtual {v0, v6}, Li6/h;->v(I)Z

    move-result v2

    if-nez v2, :cond_24

    goto :goto_26

    :cond_24
    const/4 v2, 0x0

    goto :goto_27

    :cond_26
    :goto_26
    const/4 v2, 0x1

    :goto_27
    new-instance v12, Lg6/k;

    iget-object v3, v1, Li6/e;->i:Lc7/b0;

    iget-object v8, v3, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v3, v3, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v12, v3}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-wide v8, v1, Li6/e;->g:J

    invoke-static {v8, v9}, Lc5/f;->c(J)J

    iget-wide v8, v1, Li6/e;->h:J

    invoke-static {v8, v9}, Lc5/f;->c(J)J

    new-instance v3, Lc7/w$c;

    move-object/from16 v8, p6

    move/from16 v9, p7

    invoke-direct {v3, v9, v8}, Lc7/w$c;-><init>(ILjava/io/IOException;)V

    iget-object v9, v0, Li6/h;->e:Li6/i;

    iget-object v11, v0, Li6/h;->h:Lc7/w;

    invoke-interface {v9, v1, v2, v3, v11}, Li6/i;->g(Li6/e;ZLc7/w$c;Lc7/w;)Z

    move-result v9

    const/4 v13, 0x0

    if-eqz v9, :cond_73

    if-eqz v2, :cond_6c

    if-eqz v4, :cond_69

    invoke-virtual {v0, v6}, Li6/h;->r(I)Li6/a;

    move-result-object v2

    if-ne v2, v1, :cond_5b

    goto :goto_5c

    :cond_5b
    const/4 v7, 0x0

    :goto_5c
    invoke-static {v7}, Ld7/a;->d(Z)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_69

    iget-wide v4, v0, Li6/h;->t:J

    iput-wide v4, v0, Li6/h;->s:J

    :cond_69
    sget-object v2, Lc7/x;->e:Lc7/x$b;

    goto :goto_74

    :cond_6c
    const-string v2, "ChunkSampleStream"

    const-string v4, "Ignoring attempt to cancel non-cancelable load."

    invoke-static {v2, v4}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_73
    move-object v2, v13

    :goto_74
    if-nez v2, :cond_8f

    move-object v2, v11

    check-cast v2, Lc7/s;

    invoke-virtual {v2, v3}, Lc7/s;->c(Lc7/w$c;)J

    move-result-wide v2

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-eqz v6, :cond_8d

    new-instance v4, Lc7/x$b;

    invoke-direct {v4, v10, v2, v3}, Lc7/x$b;-><init>(IJ)V

    move-object v2, v4

    goto :goto_8f

    :cond_8d
    sget-object v2, Lc7/x;->f:Lc7/x$b;

    :cond_8f
    :goto_8f
    invoke-virtual {v2}, Lc7/x$b;->a()Z

    move-result v3

    xor-int/lit8 v23, v3, 0x1

    move-object v4, v13

    iget v13, v1, Li6/e;->c:I

    iget-object v15, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v5, v1, Li6/e;->e:I

    iget-object v6, v1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v9, v1, Li6/e;->g:J

    move/from16 v16, v5

    iget-wide v4, v1, Li6/e;->h:J

    move-object v1, v11

    iget-object v11, v0, Li6/h;->g:Lg6/u$a;

    iget v14, v0, Li6/h;->a:I

    move-wide/from16 v20, v4

    move-object/from16 v17, v6

    move-object/from16 v22, v8

    move-wide/from16 v18, v9

    const/4 v4, 0x0

    invoke-virtual/range {v11 .. v23}, Lg6/u$a;->i(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    if-nez v3, :cond_c1

    iput-object v4, v0, Li6/h;->p:Li6/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Li6/h;->f:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_c1
    return-object v2
.end method

.method public final e(J)I
    .registers 6

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-boolean v0, p0, Li6/h;->w:Z

    iget-object v2, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v2, p1, p2, v0}, Lg6/z;->s(JZ)I

    move-result p1

    iget-object p2, p0, Li6/h;->v:Li6/a;

    if-eqz p2, :cond_21

    invoke-virtual {p2, v1}, Li6/a;->e(I)I

    move-result p2

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :cond_21
    invoke-virtual {v2, p1}, Lg6/z;->F(I)V

    invoke-virtual {p0}, Li6/h;->x()V

    return p1
.end method

.method public final g()J
    .registers 6

    iget-boolean v0, p0, Li6/h;->w:Z

    if-eqz v0, :cond_7

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_7
    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-wide v0, p0, Li6/h;->s:J

    return-wide v0

    :cond_10
    iget-wide v0, p0, Li6/h;->t:J

    invoke-virtual {p0}, Li6/h;->u()Li6/a;

    move-result-object v2

    invoke-virtual {v2}, Li6/m;->d()Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_2f

    :cond_1d
    iget-object v2, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_2e

    const/4 v3, 0x2

    invoke-static {v3, v2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li6/a;

    goto :goto_2f

    :cond_2e
    const/4 v2, 0x0

    :goto_2f
    if-eqz v2, :cond_37

    iget-wide v2, v2, Li6/e;->h:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_37
    iget-object v2, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v2}, Lg6/z;->n()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final i()J
    .registers 3

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-wide v0, p0, Li6/h;->s:J

    return-wide v0

    :cond_9
    iget-boolean v0, p0, Li6/h;->w:Z

    if-eqz v0, :cond_10

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_10
    invoke-virtual {p0}, Li6/h;->u()Li6/a;

    move-result-object v0

    iget-wide v0, v0, Li6/e;->h:J

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    return v0
.end method

.method public final isReady()Z
    .registers 3

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Li6/h;->m:Lg6/z;

    iget-boolean v1, p0, Li6/h;->w:Z

    invoke-virtual {v0, v1}, Lg6/z;->u(Z)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final j()V
    .registers 5

    iget-object v0, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v0}, Lg6/z;->A()V

    iget-object v0, p0, Li6/h;->n:[Lg6/z;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_13

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lg6/z;->A()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_13
    iget-object v0, p0, Li6/h;->e:Li6/i;

    invoke-interface {v0}, Li6/i;->release()V

    iget-object v0, p0, Li6/h;->r:Li6/h$b;

    if-eqz v0, :cond_33

    check-cast v0, Lcom/google/android/exoplayer2/source/dash/b;

    monitor-enter v0

    :try_start_1f
    iget-object v1, v0, Lcom/google/android/exoplayer2/source/dash/b;->n:Ljava/util/IdentityHashMap;

    invoke-virtual {v1, p0}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/source/dash/d$c;

    if-eqz v1, :cond_2e

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    invoke-virtual {v1}, Lg6/z;->A()V
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_30

    :cond_2e
    monitor-exit v0

    return-void

    :catchall_30
    move-exception v1

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw v1

    :cond_33
    return-void
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 19

    check-cast p1, Li6/e;

    const/4 v0, 0x0

    iput-object v0, p0, Li6/h;->p:Li6/e;

    iput-object v0, p0, Li6/h;->v:Li6/a;

    new-instance v2, Lg6/k;

    iget-wide v0, p1, Li6/e;->a:J

    iget-object v0, p1, Li6/e;->i:Lc7/b0;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Li6/h;->h:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p1, Li6/e;->c:I

    iget-object v5, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v6, p1, Li6/e;->e:I

    iget-object v7, p1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v8, p1, Li6/e;->g:J

    iget-wide v10, p1, Li6/e;->h:J

    iget-object v1, p0, Li6/h;->g:Lg6/u$a;

    iget v4, p0, Li6/h;->a:I

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    if-nez p6, :cond_66

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object p1, p0, Li6/h;->m:Lg6/z;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lg6/z;->B(Z)V

    iget-object p1, p0, Li6/h;->n:[Lg6/z;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_3e
    if-ge v2, v1, :cond_61

    aget-object v3, p1, v2

    invoke-virtual {v3, v0}, Lg6/z;->B(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    :cond_48
    instance-of p1, p1, Li6/a;

    if-eqz p1, :cond_61

    iget-object p1, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Li6/h;->r(I)Li6/a;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_61

    iget-wide v0, p0, Li6/h;->t:J

    iput-wide v0, p0, Li6/h;->s:J

    :cond_61
    iget-object p1, p0, Li6/h;->f:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_66
    return-void
.end method

.method public final o(J)Z
    .registers 21

    move-object/from16 v0, p0

    iget-boolean v1, v0, Li6/h;->w:Z

    const/4 v2, 0x0

    if-nez v1, :cond_cd

    iget-object v1, v0, Li6/h;->i:Lc7/x;

    invoke-virtual {v1}, Lc7/x;->d()Z

    move-result v3

    if-nez v3, :cond_cd

    invoke-virtual {v1}, Lc7/x;->c()Z

    move-result v3

    if-eqz v3, :cond_17

    goto/16 :goto_cd

    :cond_17
    invoke-virtual {v0}, Li6/h;->w()Z

    move-result v3

    if-eqz v3, :cond_24

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-wide v5, v0, Li6/h;->s:J

    :goto_21
    move-object v12, v4

    move-wide v10, v5

    goto :goto_2d

    :cond_24
    invoke-virtual {v0}, Li6/h;->u()Li6/a;

    move-result-object v4

    iget-wide v5, v4, Li6/e;->h:J

    iget-object v4, v0, Li6/h;->l:Ljava/util/List;

    goto :goto_21

    :goto_2d
    iget-object v7, v0, Li6/h;->e:Li6/i;

    iget-object v13, v0, Li6/h;->j:Li6/g;

    move-wide/from16 v8, p1

    invoke-interface/range {v7 .. v13}, Li6/i;->i(JJLjava/util/List;Li6/g;)V

    iget-object v4, v0, Li6/h;->j:Li6/g;

    iget-boolean v5, v4, Li6/g;->b:Z

    iget-object v6, v4, Li6/g;->a:Li6/e;

    const/4 v7, 0x0

    iput-object v7, v4, Li6/g;->a:Li6/e;

    iput-boolean v2, v4, Li6/g;->b:Z

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v4, 0x1

    if-eqz v5, :cond_4e

    iput-wide v7, v0, Li6/h;->s:J

    iput-boolean v4, v0, Li6/h;->w:Z

    return v4

    :cond_4e
    if-nez v6, :cond_52

    goto/16 :goto_cd

    :cond_52
    iput-object v6, v0, Li6/h;->p:Li6/e;

    instance-of v5, v6, Li6/a;

    iget-object v9, v0, Li6/h;->o:Li6/c;

    if-eqz v5, :cond_9a

    move-object v5, v6

    check-cast v5, Li6/a;

    if-eqz v3, :cond_7c

    iget-wide v10, v5, Li6/e;->g:J

    iget-wide v12, v0, Li6/h;->s:J

    cmp-long v3, v10, v12

    if-eqz v3, :cond_7a

    iget-object v3, v0, Li6/h;->m:Lg6/z;

    iput-wide v12, v3, Lg6/z;->u:J

    iget-object v3, v0, Li6/h;->n:[Lg6/z;

    array-length v10, v3

    const/4 v11, 0x0

    :goto_6f
    if-ge v11, v10, :cond_7a

    aget-object v12, v3, v11

    iget-wide v13, v0, Li6/h;->s:J

    iput-wide v13, v12, Lg6/z;->u:J

    add-int/lit8 v11, v11, 0x1

    goto :goto_6f

    :cond_7a
    iput-wide v7, v0, Li6/h;->s:J

    :cond_7c
    iput-object v9, v5, Li6/a;->m:Li6/c;

    iget-object v3, v9, Li6/c;->b:[Lg6/z;

    array-length v7, v3

    new-array v7, v7, [I

    :goto_83
    array-length v8, v3

    if-ge v2, v8, :cond_92

    aget-object v8, v3, v2

    iget v9, v8, Lg6/z;->r:I

    iget v8, v8, Lg6/z;->q:I

    add-int/2addr v9, v8

    aput v9, v7, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_83

    :cond_92
    iput-object v7, v5, Li6/a;->n:[I

    iget-object v2, v0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a3

    :cond_9a
    instance-of v2, v6, Li6/l;

    if-eqz v2, :cond_a3

    move-object v2, v6

    check-cast v2, Li6/l;

    iput-object v9, v2, Li6/l;->k:Li6/f$a;

    :cond_a3
    :goto_a3
    iget v2, v6, Li6/e;->c:I

    iget-object v3, v0, Li6/h;->h:Lc7/w;

    check-cast v3, Lc7/s;

    invoke-virtual {v3, v2}, Lc7/s;->b(I)I

    move-result v2

    invoke-virtual {v1, v6, v0, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    new-instance v8, Lg6/k;

    iget-object v1, v6, Li6/e;->b:Lc7/l;

    invoke-direct {v8, v1}, Lg6/k;-><init>(Lc7/l;)V

    iget v9, v6, Li6/e;->c:I

    iget-object v11, v6, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v12, v6, Li6/e;->e:I

    iget-object v13, v6, Li6/e;->f:Ljava/lang/Object;

    iget-wide v14, v6, Li6/e;->g:J

    iget-wide v1, v6, Li6/e;->h:J

    iget-object v7, v0, Li6/h;->g:Lg6/u$a;

    iget v10, v0, Li6/h;->a:I

    move-wide/from16 v16, v1

    invoke-virtual/range {v7 .. v17}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return v4

    :cond_cd
    :goto_cd
    return v2
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 18

    check-cast p1, Li6/e;

    const/4 v0, 0x0

    iput-object v0, p0, Li6/h;->p:Li6/e;

    iget-object v0, p0, Li6/h;->e:Li6/i;

    invoke-interface {v0, p1}, Li6/i;->h(Li6/e;)V

    new-instance v2, Lg6/k;

    iget-wide v0, p1, Li6/e;->a:J

    iget-object v0, p1, Li6/e;->i:Lc7/b0;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Li6/h;->h:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p1, Li6/e;->c:I

    iget-object v5, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v6, p1, Li6/e;->e:I

    iget-object v7, p1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v8, p1, Li6/e;->g:J

    iget-wide v10, p1, Li6/e;->h:J

    iget-object v1, p0, Li6/h;->g:Lg6/u$a;

    iget v4, p0, Li6/h;->a:I

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->g(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    iget-object p1, p0, Li6/h;->f:Ljava/lang/Object;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final r(I)Li6/a;
    .registers 5

    iget-object v0, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li6/a;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-static {v0, p1, v2}, Ld7/j0;->J(Ljava/util/ArrayList;II)V

    iget p1, p0, Li6/h;->u:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Li6/h;->u:I

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Li6/a;->e(I)I

    move-result v0

    iget-object v2, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v2, v0}, Lg6/z;->k(I)V

    :goto_25
    iget-object v0, p0, Li6/h;->n:[Lg6/z;

    array-length v2, v0

    if-ge p1, v2, :cond_36

    aget-object v0, v0, p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Li6/a;->e(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lg6/z;->k(I)V

    goto :goto_25

    :cond_36
    return-object v1
.end method

.method public final s(JZ)V
    .registers 9

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_51

    :cond_7
    iget-object v0, p0, Li6/h;->m:Lg6/z;

    iget v1, v0, Lg6/z;->r:I

    const/4 v2, 0x1

    invoke-virtual {v0, p1, p2, p3, v2}, Lg6/z;->h(JZZ)V

    iget-object p1, p0, Li6/h;->m:Lg6/z;

    iget p2, p1, Lg6/z;->r:I

    const/4 v0, 0x0

    if-le p2, v1, :cond_3b

    monitor-enter p1

    :try_start_17
    iget v1, p1, Lg6/z;->q:I

    if-nez v1, :cond_1e

    const-wide/high16 v1, -0x8000000000000000L

    goto :goto_25

    :cond_1e
    iget-object v1, p1, Lg6/z;->o:[J

    iget v2, p1, Lg6/z;->s:I

    aget-wide v2, v1, v2
    :try_end_24
    .catchall {:try_start_17 .. :try_end_24} :catchall_38

    move-wide v1, v2

    :goto_25
    monitor-exit p1

    const/4 p1, 0x0

    :goto_27
    iget-object v3, p0, Li6/h;->n:[Lg6/z;

    array-length v4, v3

    if-ge p1, v4, :cond_3b

    aget-object v3, v3, p1

    iget-object v4, p0, Li6/h;->d:[Z

    aget-boolean v4, v4, p1

    invoke-virtual {v3, v1, v2, p3, v4}, Lg6/z;->h(JZZ)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    :catchall_38
    move-exception p2

    :try_start_39
    monitor-exit p1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw p2

    :cond_3b
    invoke-virtual {p0, p2, v0}, Li6/h;->y(II)I

    move-result p1

    iget p2, p0, Li6/h;->u:I

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-lez p1, :cond_51

    iget-object p2, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-static {p2, v0, p1}, Ld7/j0;->J(Ljava/util/ArrayList;II)V

    iget p2, p0, Li6/h;->u:I

    sub-int/2addr p2, p1

    iput p2, p0, Li6/h;->u:I

    :cond_51
    :goto_51
    return-void
.end method

.method public final t(J)V
    .registers 16

    iget-object v0, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->c()Z

    move-result v1

    if-nez v1, :cond_9b

    invoke-virtual {p0}, Li6/h;->w()Z

    move-result v1

    if-eqz v1, :cond_10

    goto/16 :goto_9b

    :cond_10
    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v1

    iget-object v2, p0, Li6/h;->l:Ljava/util/List;

    iget-object v3, p0, Li6/h;->e:Li6/i;

    iget-object v4, p0, Li6/h;->k:Ljava/util/ArrayList;

    if-eqz v1, :cond_42

    iget-object v1, p0, Li6/h;->p:Li6/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v5, v1, Li6/a;

    if-eqz v5, :cond_32

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {p0, v4}, Li6/h;->v(I)Z

    move-result v4

    if-eqz v4, :cond_32

    goto :goto_9b

    :cond_32
    invoke-interface {v3, p1, p2, v1, v2}, Li6/i;->c(JLi6/e;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_9b

    invoke-virtual {v0}, Lc7/x;->b()V

    if-eqz v5, :cond_9b

    check-cast v1, Li6/a;

    iput-object v1, p0, Li6/h;->v:Li6/a;

    return-void

    :cond_42
    invoke-interface {v3, p1, p2, v2}, Li6/i;->j(JLjava/util/List;)I

    move-result p1

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_9b

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Ld7/a;->d(Z)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result p2

    :goto_59
    const/4 v0, -0x1

    if-ge p1, p2, :cond_66

    invoke-virtual {p0, p1}, Li6/h;->v(I)Z

    move-result v1

    if-nez v1, :cond_63

    goto :goto_67

    :cond_63
    add-int/lit8 p1, p1, 0x1

    goto :goto_59

    :cond_66
    const/4 p1, -0x1

    :goto_67
    if-ne p1, v0, :cond_6a

    goto :goto_9b

    :cond_6a
    invoke-virtual {p0}, Li6/h;->u()Li6/a;

    move-result-object p2

    iget-wide v0, p2, Li6/e;->h:J

    invoke-virtual {p0, p1}, Li6/h;->r(I)Li6/a;

    move-result-object p1

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7e

    iget-wide v2, p0, Li6/h;->t:J

    iput-wide v2, p0, Li6/h;->s:J

    :cond_7e
    const/4 p2, 0x0

    iput-boolean p2, p0, Li6/h;->w:Z

    iget-wide p1, p1, Li6/e;->g:J

    new-instance v2, Lg6/n;

    iget-object v12, p0, Li6/h;->g:Lg6/u$a;

    invoke-virtual {v12, p1, p2}, Lg6/u$a;->a(J)J

    move-result-wide v8

    invoke-virtual {v12, v0, v1}, Lg6/u$a;->a(J)J

    move-result-wide v10

    const/4 v3, 0x1

    iget v4, p0, Li6/h;->a:I

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v11}, Lg6/n;-><init>(IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    invoke-virtual {v12, v2}, Lg6/u$a;->n(Lg6/n;)V

    :cond_9b
    :goto_9b
    return-void
.end method

.method public final u()Li6/a;
    .registers 3

    iget-object v0, p0, Li6/h;->k:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-static {v1, v0}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li6/a;

    return-object v0
.end method

.method public final v(I)Z
    .registers 7

    iget-object v0, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li6/a;

    iget-object v0, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v0}, Lg6/z;->q()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Li6/a;->e(I)I

    move-result v2

    const/4 v3, 0x1

    if-le v0, v2, :cond_17

    return v3

    :cond_17
    const/4 v0, 0x0

    :cond_18
    iget-object v2, p0, Li6/h;->n:[Lg6/z;

    array-length v4, v2

    if-ge v0, v4, :cond_2c

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Li6/a;->e(I)I

    move-result v4

    if-le v2, v4, :cond_18

    return v3

    :cond_2c
    return v1
.end method

.method public final w()Z
    .registers 6

    iget-wide v0, p0, Li6/h;->s:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final x()V
    .registers 10

    iget-object v0, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {v0}, Lg6/z;->q()I

    move-result v0

    iget v1, p0, Li6/h;->u:I

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Li6/h;->y(II)I

    move-result v0

    :goto_e
    iget v1, p0, Li6/h;->u:I

    if-gt v1, v0, :cond_38

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Li6/h;->u:I

    iget-object v2, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li6/a;

    iget-object v4, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget-object v2, p0, Li6/h;->q:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v4, v2}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    iget v5, v1, Li6/e;->e:I

    iget-object v6, v1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v7, v1, Li6/e;->g:J

    iget-object v2, p0, Li6/h;->g:Lg6/u$a;

    iget v3, p0, Li6/h;->a:I

    invoke-virtual/range {v2 .. v8}, Lg6/u$a;->b(ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    :cond_35
    iput-object v4, p0, Li6/h;->q:Lcom/google/android/exoplayer2/Format;

    goto :goto_e

    :cond_38
    return-void
.end method

.method public final y(II)I
    .registers 5

    :cond_0
    add-int/lit8 p2, p2, 0x1

    iget-object v0, p0, Li6/h;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p2, v1, :cond_1a

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Li6/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Li6/a;->e(I)I

    move-result v0

    if-le v0, p1, :cond_0

    add-int/lit8 p2, p2, -0x1

    return p2

    :cond_1a
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public final z(Lcom/google/android/exoplayer2/source/dash/b;)V
    .registers 8

    iput-object p1, p0, Li6/h;->r:Li6/h$b;

    iget-object p1, p0, Li6/h;->m:Lg6/z;

    invoke-virtual {p1}, Lg6/z;->i()V

    iget-object v0, p1, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    iget-object v2, p1, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v0, v2}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object v1, p1, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v1, p1, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    :cond_15
    iget-object p1, p0, Li6/h;->n:[Lg6/z;

    array-length v0, p1

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v0, :cond_30

    aget-object v3, p1, v2

    invoke-virtual {v3}, Lg6/z;->i()V

    iget-object v4, v3, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v4, :cond_2d

    iget-object v5, v3, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v4, v5}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object v1, v3, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v1, v3, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_19

    :cond_30
    iget-object p1, p0, Li6/h;->i:Lc7/x;

    invoke-virtual {p1, p0}, Lc7/x;->e(Lc7/x$e;)V

    return-void
.end method

###### Class i6.h.a (i6.h$a)
.class public final Li6/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Li6/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Li6/h<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lg6/z;

.field public final c:I

.field public d:Z

.field public final synthetic e:Li6/h;


# direct methods
.method public constructor <init>(Li6/h;Li6/h;Lg6/z;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Li6/h<",
            "TT;>;",
            "Lg6/z;",
            "I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li6/h$a;->e:Li6/h;

    iput-object p2, p0, Li6/h$a;->a:Li6/h;

    iput-object p3, p0, Li6/h$a;->b:Lg6/z;

    iput p4, p0, Li6/h$a;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 8

    iget-object v0, p0, Li6/h$a;->e:Li6/h;

    invoke-virtual {v0}, Li6/h;->w()Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_1d

    :cond_9
    iget-object v1, v0, Li6/h;->v:Li6/a;

    iget-object v2, p0, Li6/h$a;->b:Lg6/z;

    if-eqz v1, :cond_1f

    iget v3, p0, Li6/h$a;->c:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1, v3}, Li6/a;->e(I)I

    move-result v1

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v3

    if-gt v1, v3, :cond_1f

    :goto_1d
    const/4 p1, -0x3

    return p1

    :cond_1f
    invoke-virtual {p0}, Li6/h$a;->c()V

    iget-boolean v0, v0, Li6/h;->w:Z

    invoke-virtual {v2, p1, p2, p3, v0}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result p1

    return p1
.end method

.method public final c()V
    .registers 9

    iget-boolean v0, p0, Li6/h$a;->d:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Li6/h$a;->e:Li6/h;

    iget-object v1, v0, Li6/h;->g:Lg6/u$a;

    iget-object v2, v0, Li6/h;->b:[I

    iget v3, p0, Li6/h$a;->c:I

    aget v2, v2, v3

    iget-object v4, v0, Li6/h;->c:[Lcom/google/android/exoplayer2/Format;

    aget-object v3, v4, v3

    const/4 v5, 0x0

    iget-wide v6, v0, Li6/h;->t:J

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v7}, Lg6/u$a;->b(ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Li6/h$a;->d:Z

    :cond_1c
    return-void
.end method

.method public final e(J)I
    .registers 6

    iget-object v0, p0, Li6/h$a;->e:Li6/h;

    invoke-virtual {v0}, Li6/h;->w()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    iget-boolean v1, v0, Li6/h;->w:Z

    iget-object v2, p0, Li6/h$a;->b:Lg6/z;

    invoke-virtual {v2, p1, p2, v1}, Lg6/z;->s(JZ)I

    move-result p1

    iget-object p2, v0, Li6/h;->v:Li6/a;

    if-eqz p2, :cond_27

    iget v0, p0, Li6/h$a;->c:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p2, v0}, Li6/a;->e(I)I

    move-result p2

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v0

    sub-int/2addr p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :cond_27
    invoke-virtual {v2, p1}, Lg6/z;->F(I)V

    if-lez p1, :cond_2f

    invoke-virtual {p0}, Li6/h$a;->c()V

    :cond_2f
    return p1
.end method

.method public final isReady()Z
    .registers 3

    iget-object v0, p0, Li6/h$a;->e:Li6/h;

    invoke-virtual {v0}, Li6/h;->w()Z

    move-result v1

    if-nez v1, :cond_14

    iget-object v1, p0, Li6/h$a;->b:Lg6/z;

    iget-boolean v0, v0, Li6/h;->w:Z

    invoke-virtual {v1, v0}, Lg6/z;->u(Z)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

###### Class i6.h.b (i6.h$b)
.class public interface abstract Li6/h$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Li6/i;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

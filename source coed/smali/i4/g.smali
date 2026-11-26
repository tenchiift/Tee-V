###### Class i4.g (i4.g)
.class public final Li4/g;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/d0;
.implements Lc4/d0$a;
.implements Li4/f;
.implements La5/p$a;


# static fields
.field public static final F:Ljava/util/ArrayList;


# instance fields
.field public A:I

.field public B:J

.field public C:Z

.field public D:I

.field public E:I

.field public final a:Li4/g$c;

.field public final b:La5/h;

.field public final c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Li4/g$d;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Landroid/net/Uri;

.field public final e:La5/l;

.field public final f:Landroid/os/Handler;

.field public volatile g:Z

.field public volatile h:Li4/l;

.field public volatile i:Lh4/a;

.field public j:Z

.field public k:I

.field public l:[Lcom/google/android/exoplayer/MediaFormat;

.field public m:J

.field public n:[Z

.field public o:[Z

.field public p:[Z

.field public q:I

.field public r:J

.field public s:J

.field public t:J

.field public u:Z

.field public v:J

.field public w:J

.field public x:La5/p;

.field public y:Li4/g$b;

.field public z:Ljava/io/IOException;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-class v0, Li4/e;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Li4/g;->F:Ljava/util/ArrayList;

    :try_start_9
    const-class v2, Lp4/d;

    sget-object v3, Lp4/d;->b0:[B

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_14
    .catch Ljava/lang/ClassNotFoundException; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Ll4/d;

    sget v3, Ll4/d;->w:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_21
    .catch Ljava/lang/ClassNotFoundException; {:try_start_14 .. :try_end_21} :catch_21

    :catch_21
    :try_start_21
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Ll4/e;

    sget v3, Ll4/e;->q:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_21 .. :try_end_2e} :catch_2e

    :catch_2e
    :try_start_2e
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Lk4/c;

    sget v3, Lk4/c;->m:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2e .. :try_end_3b} :catch_3b

    :catch_3b
    :try_start_3b
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Ln4/b;

    sget v3, Ln4/b;->f:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_48
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3b .. :try_end_48} :catch_48

    :catch_48
    :try_start_48
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Ln4/n;

    sget v3, Ln4/n;->p:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_55
    .catch Ljava/lang/ClassNotFoundException; {:try_start_48 .. :try_end_55} :catch_55

    :catch_55
    :try_start_55
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Lj4/b;

    sget v3, Lj4/b;->o:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_62
    .catch Ljava/lang/ClassNotFoundException; {:try_start_55 .. :try_end_62} :catch_62

    :catch_62
    :try_start_62
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Lm4/b;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_62 .. :try_end_6d} :catch_6d

    :catch_6d
    :try_start_6d
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Ln4/l;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_78
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6d .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-class v2, Lo4/a;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_83
    .catch Ljava/lang/ClassNotFoundException; {:try_start_78 .. :try_end_83} :catch_83

    :catch_83
    :try_start_83
    sget-object v1, Li4/g;->F:Ljava/util/ArrayList;

    const-string v2, "com.google.android.exoplayer.ext.flac.FlacExtractor"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_92
    .catch Ljava/lang/ClassNotFoundException; {:try_start_83 .. :try_end_92} :catch_92

    :catch_92
    return-void
.end method

.method public varargs constructor <init>(Landroid/net/Uri;La5/l;La5/h;Landroid/os/Handler;Lrg/a;[Li4/e;)V
    .registers 7

    const-string p5, "Unexpected error creating default extractor"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/g;->d:Landroid/net/Uri;

    iput-object p2, p0, Li4/g;->e:La5/l;

    iput-object p4, p0, Li4/g;->f:Landroid/os/Handler;

    iput-object p3, p0, Li4/g;->b:La5/h;

    array-length p1, p6

    if-nez p1, :cond_3c

    sget-object p1, Li4/g;->F:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-array p6, p2, [Li4/e;

    const/4 p3, 0x0

    :goto_19
    if-ge p3, p2, :cond_3c

    :try_start_1b
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Li4/e;

    aput-object p4, p6, p3
    :try_end_29
    .catch Ljava/lang/InstantiationException; {:try_start_1b .. :try_end_29} :catch_2e
    .catch Ljava/lang/IllegalAccessException; {:try_start_1b .. :try_end_29} :catch_2c

    add-int/lit8 p3, p3, 0x1

    goto :goto_19

    :catch_2c
    move-exception p1

    goto :goto_30

    :catch_2e
    move-exception p1

    goto :goto_36

    :goto_30
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p5, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :goto_36
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p5, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_3c
    new-instance p1, Li4/g$c;

    invoke-direct {p1, p6, p0}, Li4/g$c;-><init>([Li4/e;Li4/g;)V

    iput-object p1, p0, Li4/g;->a:Li4/g$c;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Li4/g;->c:Landroid/util/SparseArray;

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Li4/g;->t:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Li4/g;->z:Ljava/io/IOException;

    if-nez v0, :cond_5

    goto :goto_1c

    :cond_5
    instance-of v1, v0, Li4/g$e;

    if-nez v1, :cond_20

    iget-object v0, p0, Li4/g;->h:Li4/l;

    if-eqz v0, :cond_17

    iget-object v0, p0, Li4/g;->h:Li4/l;

    invoke-interface {v0}, Li4/l;->c()Z

    move-result v0

    if-nez v0, :cond_17

    const/4 v0, 0x6

    goto :goto_18

    :cond_17
    const/4 v0, 0x3

    :goto_18
    iget v1, p0, Li4/g;->A:I

    if-gt v1, v0, :cond_1d

    :goto_1c
    return-void

    :cond_1d
    iget-object v0, p0, Li4/g;->z:Ljava/io/IOException;

    throw v0

    :cond_20
    throw v0
.end method

.method public final b(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 3

    iget-boolean v0, p0, Li4/g;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Li4/g;->l:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final c(J)V
    .registers 8

    iget-boolean v0, p0, Li4/g;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Li4/g;->k:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Li4/g;->h:Li4/l;

    invoke-interface {v0}, Li4/l;->c()Z

    move-result v0

    if-nez v0, :cond_1b

    const-wide/16 p1, 0x0

    :cond_1b
    invoke-virtual {p0}, Li4/g;->u()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-wide v3, p0, Li4/g;->t:J

    goto :goto_26

    :cond_24
    iget-wide v3, p0, Li4/g;->r:J

    :goto_26
    iput-wide p1, p0, Li4/g;->r:J

    iput-wide p1, p0, Li4/g;->s:J

    cmp-long v0, v3, p1

    if-nez v0, :cond_2f

    goto :goto_5e

    :cond_2f
    invoke-virtual {p0}, Li4/g;->u()Z

    move-result v0

    xor-int/2addr v0, v2

    const/4 v3, 0x0

    :goto_35
    if-eqz v0, :cond_4f

    iget-object v4, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_4f

    iget-object v4, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li4/g$d;

    invoke-virtual {v4, p1, p2}, Li4/c;->e(J)Z

    move-result v4

    and-int/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_4f
    if-nez v0, :cond_54

    invoke-virtual {p0, p1, p2}, Li4/g;->w(J)V

    :cond_54
    :goto_54
    iget-object p1, p0, Li4/g;->o:[Z

    array-length p2, p1

    if-ge v1, p2, :cond_5e

    aput-boolean v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_54

    :cond_5e
    :goto_5e
    return-void
.end method

.method public final d(Li4/l;)V
    .registers 2

    iput-object p1, p0, Li4/g;->h:Li4/l;

    return-void
.end method

.method public final e()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Li4/g;->g:Z

    return-void
.end method

.method public final f(Lh4/a;)V
    .registers 2

    iput-object p1, p0, Li4/g;->i:Lh4/a;

    return-void
.end method

.method public final g()J
    .registers 8

    iget-boolean v0, p0, Li4/g;->C:Z

    if-eqz v0, :cond_7

    const-wide/16 v0, -0x3

    return-wide v0

    :cond_7
    invoke-virtual {p0}, Li4/g;->u()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-wide v0, p0, Li4/g;->t:J

    return-wide v0

    :cond_10
    const-wide/high16 v0, -0x8000000000000000L

    const/4 v2, 0x0

    move-wide v3, v0

    :goto_14
    iget-object v5, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v2, v5, :cond_2d

    iget-object v5, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Li4/g$d;

    iget-wide v5, v5, Li4/c;->f:J

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_2d
    cmp-long v2, v3, v0

    if-nez v2, :cond_34

    iget-wide v0, p0, Li4/g;->r:J

    return-wide v0

    :cond_34
    return-wide v3
.end method

.method public final getTrackCount()I
    .registers 2

    iget-object v0, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    return v0
.end method

.method public final h(I)J
    .registers 4

    iget-object v0, p0, Li4/g;->o:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    iget-wide v0, p0, Li4/g;->s:J

    return-wide v0

    :cond_c
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0
.end method

.method public final i(La5/p$c;)V
    .registers 4

    iget p1, p0, Li4/g;->k:I

    if-lez p1, :cond_a

    iget-wide v0, p0, Li4/g;->t:J

    invoke-virtual {p0, v0, v1}, Li4/g;->w(J)V

    return-void

    :cond_a
    invoke-virtual {p0}, Li4/g;->s()V

    iget-object p1, p0, Li4/g;->b:La5/h;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, La5/h;->f(I)V

    return-void
.end method

.method public final j(J)Z
    .registers 11

    iget-boolean p1, p0, Li4/g;->j:Z

    const/4 p2, 0x1

    if-eqz p1, :cond_6

    return p2

    :cond_6
    iget-object p1, p0, Li4/g;->x:La5/p;

    if-nez p1, :cond_13

    new-instance p1, La5/p;

    const-string v0, "Loader:ExtractorSampleSource"

    invoke-direct {p1, v0}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Li4/g;->x:La5/p;

    :cond_13
    invoke-virtual {p0}, Li4/g;->v()V

    iget-object p1, p0, Li4/g;->h:Li4/l;

    const/4 v0, 0x0

    if-eqz p1, :cond_74

    iget-boolean p1, p0, Li4/g;->g:Z

    if-eqz p1, :cond_74

    iget-object p1, p0, Li4/g;->c:Landroid/util/SparseArray;

    const/4 v1, 0x0

    :goto_22
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_36

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li4/g$d;

    iget-object v2, v2, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v2, :cond_35

    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_35
    return v0

    :cond_36
    iget-object p1, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    new-array v1, p1, [Z

    iput-object v1, p0, Li4/g;->p:[Z

    new-array v1, p1, [Z

    iput-object v1, p0, Li4/g;->o:[Z

    new-array v1, p1, [Z

    iput-object v1, p0, Li4/g;->n:[Z

    new-array v1, p1, [Lcom/google/android/exoplayer/MediaFormat;

    iput-object v1, p0, Li4/g;->l:[Lcom/google/android/exoplayer/MediaFormat;

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Li4/g;->m:J

    :goto_50
    if-ge v0, p1, :cond_71

    iget-object v3, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Li4/g$d;

    iget-object v3, v3, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    iget-object v4, p0, Li4/g;->l:[Lcom/google/android/exoplayer/MediaFormat;

    aput-object v3, v4, v0

    iget-wide v3, v3, Lcom/google/android/exoplayer/MediaFormat;->e:J

    cmp-long v5, v3, v1

    if-eqz v5, :cond_6e

    iget-wide v5, p0, Li4/g;->m:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_6e

    iput-wide v3, p0, Li4/g;->m:J

    :cond_6e
    add-int/lit8 v0, v0, 0x1

    goto :goto_50

    :cond_71
    iput-boolean p2, p0, Li4/g;->j:Z

    return p2

    :cond_74
    return v0
.end method

.method public final k(I)Li4/m;
    .registers 5

    iget-object v0, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/g$d;

    if-nez v1, :cond_14

    new-instance v1, Li4/g$d;

    iget-object v2, p0, Li4/g;->b:La5/h;

    invoke-direct {v1, p0, v2}, Li4/g$d;-><init>(Li4/g;La5/h;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_14
    return-object v1
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 4

    iput-object p2, p0, Li4/g;->z:Ljava/io/IOException;

    iget p1, p0, Li4/g;->D:I

    iget p2, p0, Li4/g;->E:I

    const/4 v0, 0x1

    if-le p1, p2, :cond_a

    goto :goto_d

    :cond_a
    iget p1, p0, Li4/g;->A:I

    add-int/2addr v0, p1

    :goto_d
    iput v0, p0, Li4/g;->A:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Li4/g;->B:J

    iget-object p1, p0, Li4/g;->f:Landroid/os/Handler;

    if-eqz p1, :cond_21

    new-instance p2, Li4/h;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_21
    invoke-virtual {p0}, Li4/g;->v()V

    return-void
.end method

.method public final m(I)V
    .registers 5

    iget-boolean v0, p0, Li4/g;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Li4/g;->p:[Z

    aget-boolean v0, v0, p1

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Li4/g;->k:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Li4/g;->k:I

    iget-object v1, p0, Li4/g;->p:[Z

    const/4 v2, 0x0

    aput-boolean v2, v1, p1

    if-nez v0, :cond_2f

    const-wide/high16 v0, -0x8000000000000000L

    iput-wide v0, p0, Li4/g;->r:J

    iget-object p1, p0, Li4/g;->x:La5/p;

    iget-boolean v0, p1, La5/p;->c:Z

    if-eqz v0, :cond_27

    invoke-virtual {p1}, La5/p;->a()V

    return-void

    :cond_27
    invoke-virtual {p0}, Li4/g;->s()V

    iget-object p1, p0, Li4/g;->b:La5/h;

    invoke-virtual {p1, v2}, La5/h;->f(I)V

    :cond_2f
    return-void
.end method

.method public final n(IJ)V
    .registers 8

    iget-boolean v0, p0, Li4/g;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Li4/g;->p:[Z

    aget-boolean v0, v0, p1

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Li4/g;->k:I

    add-int/2addr v0, v1

    iput v0, p0, Li4/g;->k:I

    iget-object v2, p0, Li4/g;->p:[Z

    aput-boolean v1, v2, p1

    iget-object v2, p0, Li4/g;->n:[Z

    aput-boolean v1, v2, p1

    iget-object v2, p0, Li4/g;->o:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, p1

    if-ne v0, v1, :cond_33

    iget-object p1, p0, Li4/g;->h:Li4/l;

    invoke-interface {p1}, Li4/l;->c()Z

    move-result p1

    if-nez p1, :cond_2c

    const-wide/16 p2, 0x0

    :cond_2c
    iput-wide p2, p0, Li4/g;->r:J

    iput-wide p2, p0, Li4/g;->s:J

    invoke-virtual {p0, p2, p3}, Li4/g;->w(J)V

    :cond_33
    return-void
.end method

.method public final o()Lc4/d0$a;
    .registers 2

    iget v0, p0, Li4/g;->q:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Li4/g;->q:I

    return-object p0
.end method

.method public final p(IJLc4/a0;Lc4/c0;)I
    .registers 8

    iput-wide p2, p0, Li4/g;->r:J

    iget-object p2, p0, Li4/g;->o:[Z

    aget-boolean p2, p2, p1

    if-nez p2, :cond_60

    invoke-virtual {p0}, Li4/g;->u()Z

    move-result p2

    if-eqz p2, :cond_f

    goto :goto_60

    :cond_f
    iget-object p2, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Li4/g$d;

    iget-object p3, p0, Li4/g;->n:[Z

    aget-boolean p3, p3, p1

    const/4 v0, 0x0

    if-eqz p3, :cond_2c

    iget-object p2, p2, Li4/c;->g:Lcom/google/android/exoplayer/MediaFormat;

    iput-object p2, p4, Lc4/a0;->a:Ljava/lang/Object;

    iget-object p2, p0, Li4/g;->i:Lh4/a;

    iput-object p2, p4, Lc4/a0;->b:Ljava/lang/Object;

    iget-object p2, p0, Li4/g;->n:[Z

    aput-boolean v0, p2, p1

    const/4 p1, -0x4

    return p1

    :cond_2c
    invoke-virtual {p2, p5}, Li4/c;->c(Lc4/c0;)Z

    move-result p1

    if-eqz p1, :cond_5a

    iget-wide p1, p5, Lc4/c0;->e:J

    iget-wide p3, p0, Li4/g;->s:J

    cmp-long v1, p1, p3

    if-gez v1, :cond_3c

    const/4 p3, 0x1

    goto :goto_3d

    :cond_3c
    const/4 p3, 0x0

    :goto_3d
    iget p4, p5, Lc4/c0;->d:I

    if-eqz p3, :cond_44

    const/high16 p3, 0x8000000

    goto :goto_45

    :cond_44
    const/4 p3, 0x0

    :goto_45
    or-int/2addr p3, p4

    iput p3, p5, Lc4/c0;->d:I

    iget-boolean p3, p0, Li4/g;->u:Z

    if-eqz p3, :cond_53

    iget-wide p3, p0, Li4/g;->v:J

    sub-long/2addr p3, p1

    iput-wide p3, p0, Li4/g;->w:J

    iput-boolean v0, p0, Li4/g;->u:Z

    :cond_53
    iget-wide p3, p0, Li4/g;->w:J

    add-long/2addr p1, p3

    iput-wide p1, p5, Lc4/c0;->e:J

    const/4 p1, -0x3

    return p1

    :cond_5a
    iget-boolean p1, p0, Li4/g;->C:Z

    if-eqz p1, :cond_60

    const/4 p1, -0x1

    return p1

    :cond_60
    :goto_60
    const/4 p1, -0x2

    return p1
.end method

.method public final q(IJ)Z
    .registers 13

    iget-boolean v0, p0, Li4/g;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Li4/g;->p:[Z

    aget-boolean v0, v0, p1

    invoke-static {v0}, La1/h;->f(Z)V

    iput-wide p2, p0, Li4/g;->r:J

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_10
    iget-object v2, p0, Li4/g;->p:[Z

    array-length v3, v2

    iget-object v4, p0, Li4/g;->c:Landroid/util/SparseArray;

    const/4 v5, 0x1

    if-ge v1, v3, :cond_45

    aget-boolean v2, v2, v1

    if-nez v2, :cond_42

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li4/g$d;

    iget-object v3, v2, Li4/c;->b:Lc4/c0;

    iget-object v4, v2, Li4/c;->a:Li4/k;

    :goto_26
    invoke-virtual {v4, v3}, Li4/k;->b(Lc4/c0;)Z

    move-result v6

    if-eqz v6, :cond_3e

    iget-wide v6, v3, Lc4/c0;->e:J

    cmp-long v8, v6, p2

    if-gez v8, :cond_3e

    iget-object v6, v4, Li4/k;->c:Li4/k$a;

    invoke-virtual {v6}, Li4/k$a;->a()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Li4/k;->a(J)V

    iput-boolean v5, v2, Li4/c;->c:Z

    goto :goto_26

    :cond_3e
    const-wide/high16 v3, -0x8000000000000000L

    iput-wide v3, v2, Li4/c;->d:J

    :cond_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_45
    iget-boolean p2, p0, Li4/g;->C:Z

    if-eqz p2, :cond_4a

    return v5

    :cond_4a
    invoke-virtual {p0}, Li4/g;->v()V

    invoke-virtual {p0}, Li4/g;->u()Z

    move-result p2

    if-eqz p2, :cond_54

    return v0

    :cond_54
    invoke-virtual {v4, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Li4/g$d;

    invoke-virtual {p1}, Li4/c;->a()Z

    move-result p1

    return p1
.end method

.method public final r(La5/p$c;)V
    .registers 2

    const/4 p1, 0x1

    iput-boolean p1, p0, Li4/g;->C:Z

    return-void
.end method

.method public final release()V
    .registers 3

    iget v0, p0, Li4/g;->q:I

    const/4 v1, 0x1

    if-lez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Li4/g;->q:I

    sub-int/2addr v0, v1

    iput v0, p0, Li4/g;->q:I

    if-nez v0, :cond_21

    iget-object v0, p0, Li4/g;->x:La5/p;

    if-eqz v0, :cond_21

    new-instance v1, Li4/g$a;

    invoke-direct {v1, p0}, Li4/g$a;-><init>(Li4/g;)V

    invoke-virtual {v0, v1}, La5/p;->b(Li4/g$a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Li4/g;->x:La5/p;

    :cond_21
    return-void
.end method

.method public final s()V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_16

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li4/g$d;

    invoke-virtual {v2}, Li4/c;->b()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    const/4 v1, 0x0

    iput-object v1, p0, Li4/g;->y:Li4/g$b;

    iput-object v1, p0, Li4/g;->z:Ljava/io/IOException;

    iput v0, p0, Li4/g;->A:I

    return-void
.end method

.method public final t()Li4/g$b;
    .registers 8

    new-instance v0, Li4/g$b;

    iget-object v4, p0, Li4/g;->b:La5/h;

    const-wide/16 v5, 0x0

    iget-object v1, p0, Li4/g;->d:Landroid/net/Uri;

    iget-object v2, p0, Li4/g;->e:La5/l;

    iget-object v3, p0, Li4/g;->a:Li4/g$c;

    invoke-direct/range {v0 .. v6}, Li4/g$b;-><init>(Landroid/net/Uri;La5/l;Li4/g$c;La5/h;J)V

    return-object v0
.end method

.method public final u()Z
    .registers 6

    iget-wide v0, p0, Li4/g;->t:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final v()V
    .registers 18

    move-object/from16 v0, p0

    iget-boolean v1, v0, Li4/g;->C:Z

    if-nez v1, :cond_f0

    iget-object v1, v0, Li4/g;->x:La5/p;

    iget-boolean v1, v1, La5/p;->c:Z

    if-eqz v1, :cond_e

    goto/16 :goto_f0

    :cond_e
    iget-object v1, v0, Li4/g;->z:Ljava/io/IOException;

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_a1

    instance-of v1, v1, Li4/g$e;

    if-eqz v1, :cond_1c

    goto/16 :goto_f0

    :cond_1c
    iget-object v1, v0, Li4/g;->y:Li4/g$b;

    if-eqz v1, :cond_22

    const/4 v1, 0x1

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    :goto_23
    invoke-static {v1}, La1/h;->f(Z)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, v0, Li4/g;->B:J

    sub-long/2addr v6, v8

    iget v1, v0, Li4/g;->A:I

    int-to-long v8, v1

    const-wide/16 v10, 0x1

    sub-long/2addr v8, v10

    const-wide/16 v10, 0x3e8

    mul-long v8, v8, v10

    const-wide/16 v10, 0x1388

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    cmp-long v1, v6, v8

    if-ltz v1, :cond_f0

    const/4 v1, 0x0

    iput-object v1, v0, Li4/g;->z:Ljava/io/IOException;

    iget-boolean v1, v0, Li4/g;->j:Z

    if-nez v1, :cond_65

    :goto_48
    iget-object v1, v0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v4, v1, :cond_5e

    iget-object v1, v0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/g$d;

    invoke-virtual {v1}, Li4/c;->b()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_48

    :cond_5e
    invoke-virtual {v0}, Li4/g;->t()Li4/g$b;

    move-result-object v1

    iput-object v1, v0, Li4/g;->y:Li4/g$b;

    goto :goto_95

    :cond_65
    iget-object v1, v0, Li4/g;->h:Li4/l;

    invoke-interface {v1}, Li4/l;->c()Z

    move-result v1

    if-nez v1, :cond_95

    iget-wide v6, v0, Li4/g;->m:J

    cmp-long v1, v6, v2

    if-nez v1, :cond_95

    :goto_73
    iget-object v1, v0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v4, v1, :cond_89

    iget-object v1, v0, Li4/g;->c:Landroid/util/SparseArray;

    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/g$d;

    invoke-virtual {v1}, Li4/c;->b()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_73

    :cond_89
    invoke-virtual {v0}, Li4/g;->t()Li4/g$b;

    move-result-object v1

    iput-object v1, v0, Li4/g;->y:Li4/g$b;

    iget-wide v1, v0, Li4/g;->r:J

    iput-wide v1, v0, Li4/g;->v:J

    iput-boolean v5, v0, Li4/g;->u:Z

    :cond_95
    :goto_95
    iget v1, v0, Li4/g;->D:I

    iput v1, v0, Li4/g;->E:I

    iget-object v1, v0, Li4/g;->x:La5/p;

    iget-object v2, v0, Li4/g;->y:Li4/g$b;

    invoke-virtual {v1, v2, v0}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_a1
    const-wide/16 v6, 0x0

    iput-wide v6, v0, Li4/g;->w:J

    iput-boolean v4, v0, Li4/g;->u:Z

    iget-boolean v1, v0, Li4/g;->j:Z

    if-nez v1, :cond_b2

    invoke-virtual {v0}, Li4/g;->t()Li4/g$b;

    move-result-object v1

    iput-object v1, v0, Li4/g;->y:Li4/g$b;

    goto :goto_e5

    :cond_b2
    invoke-virtual {v0}, Li4/g;->u()Z

    move-result v1

    invoke-static {v1}, La1/h;->f(Z)V

    iget-wide v6, v0, Li4/g;->m:J

    const-wide/high16 v8, -0x8000000000000000L

    cmp-long v1, v6, v2

    if-eqz v1, :cond_cc

    iget-wide v1, v0, Li4/g;->t:J

    cmp-long v3, v1, v6

    if-ltz v3, :cond_cc

    iput-boolean v5, v0, Li4/g;->C:Z

    iput-wide v8, v0, Li4/g;->t:J

    return-void

    :cond_cc
    iget-wide v1, v0, Li4/g;->t:J

    new-instance v10, Li4/g$b;

    iget-object v11, v0, Li4/g;->d:Landroid/net/Uri;

    iget-object v12, v0, Li4/g;->e:La5/l;

    iget-object v13, v0, Li4/g;->a:Li4/g$c;

    iget-object v14, v0, Li4/g;->b:La5/h;

    iget-object v3, v0, Li4/g;->h:Li4/l;

    invoke-interface {v3, v1, v2}, Li4/l;->h(J)J

    move-result-wide v15

    invoke-direct/range {v10 .. v16}, Li4/g$b;-><init>(Landroid/net/Uri;La5/l;Li4/g$c;La5/h;J)V

    iput-object v10, v0, Li4/g;->y:Li4/g$b;

    iput-wide v8, v0, Li4/g;->t:J

    :goto_e5
    iget v1, v0, Li4/g;->D:I

    iput v1, v0, Li4/g;->E:I

    iget-object v1, v0, Li4/g;->x:La5/p;

    iget-object v2, v0, Li4/g;->y:Li4/g$b;

    invoke-virtual {v1, v2, v0}, La5/p;->c(La5/p$c;La5/p$a;)V

    :cond_f0
    :goto_f0
    return-void
.end method

.method public final w(J)V
    .registers 3

    iput-wide p1, p0, Li4/g;->t:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Li4/g;->C:Z

    iget-object p1, p0, Li4/g;->x:La5/p;

    iget-boolean p2, p1, La5/p;->c:Z

    if-eqz p2, :cond_f

    invoke-virtual {p1}, La5/p;->a()V

    return-void

    :cond_f
    invoke-virtual {p0}, Li4/g;->s()V

    invoke-virtual {p0}, Li4/g;->v()V

    return-void
.end method

###### Class i4.g.a (i4.g$a)
.class public final Li4/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Li4/g;


# direct methods
.method public constructor <init>(Li4/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/g$a;->a:Li4/g;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Li4/g$a;->a:Li4/g;

    iget-object v0, v0, Li4/g;->a:Li4/g$c;

    iget-object v1, v0, Li4/g$c;->c:Li4/e;

    if-eqz v1, :cond_b

    const/4 v1, 0x0

    iput-object v1, v0, Li4/g$c;->c:Li4/e;

    :cond_b
    return-void
.end method

###### Class i4.g.b (i4.g$b)
.class public final Li4/g$b;
.super Ljava/lang/Object;

# interfaces
.implements La5/p$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:La5/l;

.field public final c:Li4/g$c;

.field public final d:La5/h;

.field public final e:Li4/j;

.field public volatile f:Z

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/net/Uri;La5/l;Li4/g$c;La5/h;J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/g$b;->a:Landroid/net/Uri;

    iput-object p2, p0, Li4/g$b;->b:La5/l;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p3, p0, Li4/g$b;->c:Li4/g$c;

    iput-object p4, p0, Li4/g$b;->d:La5/h;

    new-instance p1, Li4/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/g$b;->e:Li4/j;

    iput-wide p5, p1, Li4/j;->a:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Li4/g$b;->g:Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_84

    iget-boolean v2, p0, Li4/g$b;->f:Z

    if-nez v2, :cond_84

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_a
    iget-object v4, p0, Li4/g$b;->e:Li4/j;

    iget-wide v7, v4, Li4/j;->a:J

    iget-object v4, p0, Li4/g$b;->b:La5/l;

    new-instance v5, La5/g;

    iget-object v6, p0, Li4/g$b;->a:Landroid/net/Uri;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v11, -0x1

    move-wide v9, v7

    invoke-direct/range {v5 .. v14}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    invoke-virtual {v4, v5}, La5/l;->a(La5/g;)J

    move-result-wide v4

    const-wide/16 v9, -0x1

    cmp-long v6, v4, v9

    if-eqz v6, :cond_27

    add-long/2addr v4, v7

    :cond_27
    move-wide v9, v4

    new-instance v5, Li4/b;

    iget-object v6, p0, Li4/g$b;->b:La5/l;

    invoke-direct/range {v5 .. v10}, Li4/b;-><init>(La5/e;JJ)V
    :try_end_2f
    .catchall {:try_start_a .. :try_end_2f} :catchall_73

    :try_start_2f
    iget-object v3, p0, Li4/g$b;->c:Li4/g$c;

    invoke-virtual {v3, v5}, Li4/g$c;->a(Li4/b;)Li4/e;

    move-result-object v3

    iget-boolean v4, p0, Li4/g$b;->g:Z

    if-eqz v4, :cond_42

    invoke-interface {v3}, Li4/e;->b()V

    iput-boolean v0, p0, Li4/g$b;->g:Z

    goto :goto_42

    :catchall_3f
    move-exception v0

    move-object v3, v5

    goto :goto_74

    :cond_42
    :goto_42
    if-nez v1, :cond_63

    iget-boolean v4, p0, Li4/g$b;->f:Z

    if-nez v4, :cond_63

    iget-object v4, p0, Li4/g$b;->d:La5/h;

    monitor-enter v4
    :try_end_4b
    .catchall {:try_start_2f .. :try_end_4b} :catchall_3f

    :goto_4b
    :try_start_4b
    invoke-virtual {v4}, La5/h;->a()I

    move-result v6

    const/high16 v7, 0x1000000

    if-le v6, v7, :cond_59

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_56
    .catchall {:try_start_4b .. :try_end_56} :catchall_57

    goto :goto_4b

    :catchall_57
    move-exception v0

    goto :goto_61

    :cond_59
    :try_start_59
    monitor-exit v4

    iget-object v4, p0, Li4/g$b;->e:Li4/j;

    invoke-interface {v3, v5, v4}, Li4/e;->g(Li4/b;Li4/j;)I

    move-result v1
    :try_end_60
    .catchall {:try_start_59 .. :try_end_60} :catchall_3f

    goto :goto_42

    :goto_61
    :try_start_61
    monitor-exit v4
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_57

    :try_start_62
    throw v0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_3f

    :cond_63
    if-ne v1, v2, :cond_67

    const/4 v1, 0x0

    goto :goto_6d

    :cond_67
    iget-object v2, p0, Li4/g$b;->e:Li4/j;

    iget-wide v3, v5, Li4/b;->c:J

    iput-wide v3, v2, Li4/j;->a:J

    :goto_6d
    iget-object v2, p0, Li4/g$b;->b:La5/l;

    invoke-static {v2}, Lb5/r;->d(La5/e;)V

    goto :goto_2

    :catchall_73
    move-exception v0

    :goto_74
    if-eq v1, v2, :cond_7e

    if-eqz v3, :cond_7e

    iget-object v1, p0, Li4/g$b;->e:Li4/j;

    iget-wide v2, v3, Li4/b;->c:J

    iput-wide v2, v1, Li4/j;->a:J

    :cond_7e
    iget-object v1, p0, Li4/g$b;->b:La5/l;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0

    :cond_84
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Li4/g$b;->f:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Li4/g$b;->f:Z

    return v0
.end method

###### Class i4.g.c (i4.g$c)
.class public final Li4/g$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:[Li4/e;

.field public final b:Li4/g;

.field public c:Li4/e;


# direct methods
.method public constructor <init>([Li4/e;Li4/g;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/g$c;->a:[Li4/e;

    iput-object p2, p0, Li4/g$c;->b:Li4/g;

    return-void
.end method


# virtual methods
.method public final a(Li4/b;)Li4/e;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Li4/g$e;,
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Li4/g$c;->c:Li4/e;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Li4/g$c;->a:[Li4/e;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v1, :cond_24

    aget-object v4, v0, v3

    :try_start_e
    invoke-interface {v4, p1}, Li4/e;->e(Li4/b;)Z

    move-result v5

    if-eqz v5, :cond_1b

    iput-object v4, p0, Li4/g$c;->c:Li4/e;
    :try_end_16
    .catch Ljava/io/EOFException; {:try_start_e .. :try_end_16} :catch_1b
    .catchall {:try_start_e .. :try_end_16} :catchall_19

    iput v2, p1, Li4/b;->e:I

    goto :goto_24

    :catchall_19
    move-exception v0

    goto :goto_1e

    :catch_1b
    :cond_1b
    iput v2, p1, Li4/b;->e:I

    goto :goto_21

    :goto_1e
    iput v2, p1, Li4/b;->e:I

    throw v0

    :goto_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_24
    :goto_24
    iget-object p1, p0, Li4/g$c;->c:Li4/e;

    if-nez p1, :cond_69

    new-instance p1, Li4/g$e;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "None of the available extractors ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v3, Lb5/r;->a:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_38
    array-length v4, v0

    if-ge v2, v4, :cond_55

    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v4, v0

    add-int/lit8 v4, v4, -0x1

    if-ge v2, v4, :cond_52

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_38

    :cond_55
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") could read the stream."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_69
    iget-object v0, p0, Li4/g$c;->b:Li4/g;

    invoke-interface {p1, v0}, Li4/e;->f(Li4/f;)V

    iget-object p1, p0, Li4/g$c;->c:Li4/e;

    return-object p1
.end method

###### Class i4.g.d (i4.g$d)
.class public final Li4/g$d;
.super Li4/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final synthetic h:Li4/g;


# direct methods
.method public constructor <init>(Li4/g;La5/h;)V
    .registers 3

    iput-object p1, p0, Li4/g$d;->h:Li4/g;

    invoke-direct {p0, p2}, Li4/c;-><init>(La5/h;)V

    return-void
.end method


# virtual methods
.method public final g(JIII[B)V
    .registers 7

    invoke-super/range {p0 .. p6}, Li4/c;->g(JIII[B)V

    move-object p1, p0

    iget-object p2, p1, Li4/g$d;->h:Li4/g;

    iget p3, p2, Li4/g;->D:I

    add-int/lit8 p3, p3, 0x1

    iput p3, p2, Li4/g;->D:I

    return-void
.end method

###### Class i4.g.e (i4.g$e)
.class public final Li4/g$e;
.super Lc4/b0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation

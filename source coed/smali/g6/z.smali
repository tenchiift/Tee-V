###### Class g6.z (g6.z)
.class public Lg6/z;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/w;


# instance fields
.field public A:Z

.field public B:Lcom/google/android/exoplayer2/Format;

.field public C:Lcom/google/android/exoplayer2/Format;

.field public D:I

.field public E:Z

.field public F:Z

.field public G:J

.field public H:Z

.field public final a:Lg6/y;

.field public final b:Lg6/z$a;

.field public final c:Lg6/e0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lg6/e0<",
            "Lg6/z$b;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lcom/google/android/exoplayer2/drm/e;

.field public final e:Lcom/google/android/exoplayer2/drm/d$a;

.field public final f:Landroid/os/Looper;

.field public g:Lg6/z$c;

.field public h:Lcom/google/android/exoplayer2/Format;

.field public i:Lcom/google/android/exoplayer2/drm/c;

.field public j:I

.field public k:[I

.field public l:[J

.field public m:[I

.field public n:[I

.field public o:[J

.field public p:[Ll5/w$a;

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:J

.field public v:J

.field public w:J

.field public x:Z

.field public y:Z

.field public z:Z


# direct methods
.method public constructor <init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lg6/z;->f:Landroid/os/Looper;

    iput-object p3, p0, Lg6/z;->d:Lcom/google/android/exoplayer2/drm/e;

    iput-object p4, p0, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    new-instance p2, Lg6/y;

    invoke-direct {p2, p1}, Lg6/y;-><init>(Lc7/m;)V

    iput-object p2, p0, Lg6/z;->a:Lg6/y;

    new-instance p1, Lg6/z$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/z;->b:Lg6/z$a;

    const/16 p1, 0x3e8

    iput p1, p0, Lg6/z;->j:I

    new-array p2, p1, [I

    iput-object p2, p0, Lg6/z;->k:[I

    new-array p2, p1, [J

    iput-object p2, p0, Lg6/z;->l:[J

    new-array p2, p1, [J

    iput-object p2, p0, Lg6/z;->o:[J

    new-array p2, p1, [I

    iput-object p2, p0, Lg6/z;->n:[I

    new-array p2, p1, [I

    iput-object p2, p0, Lg6/z;->m:[I

    new-array p1, p1, [Ll5/w$a;

    iput-object p1, p0, Lg6/z;->p:[Ll5/w$a;

    new-instance p1, Lg6/e0;

    new-instance p2, La9/a;

    const/16 p3, 0x8

    invoke-direct {p2, p3}, La9/a;-><init>(I)V

    invoke-direct {p1, p2}, Lg6/e0;-><init>(La9/a;)V

    iput-object p1, p0, Lg6/z;->c:Lg6/e0;

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Lg6/z;->u:J

    iput-wide p1, p0, Lg6/z;->v:J

    iput-wide p1, p0, Lg6/z;->w:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/z;->z:Z

    iput-boolean p1, p0, Lg6/z;->y:Z

    return-void
.end method


# virtual methods
.method public final A()V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lg6/z;->B(Z)V

    iget-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v0, v1}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    :cond_12
    return-void
.end method

.method public final B(Z)V
    .registers 8

    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    iget-object v1, v0, Lg6/y;->d:Lg6/y$a;

    invoke-virtual {v0, v1}, Lg6/y;->a(Lg6/y$a;)V

    new-instance v1, Lg6/y$a;

    iget v2, v0, Lg6/y;->b:I

    const-wide/16 v3, 0x0

    invoke-direct {v1, v2, v3, v4}, Lg6/y$a;-><init>(IJ)V

    iput-object v1, v0, Lg6/y;->d:Lg6/y$a;

    iput-object v1, v0, Lg6/y;->e:Lg6/y$a;

    iput-object v1, v0, Lg6/y;->f:Lg6/y$a;

    iput-wide v3, v0, Lg6/y;->g:J

    iget-object v0, v0, Lg6/y;->a:Lc7/m;

    invoke-virtual {v0}, Lc7/m;->c()V

    const/4 v0, 0x0

    iput v0, p0, Lg6/z;->q:I

    iput v0, p0, Lg6/z;->r:I

    iput v0, p0, Lg6/z;->s:I

    iput v0, p0, Lg6/z;->t:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lg6/z;->y:Z

    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Lg6/z;->u:J

    iput-wide v2, p0, Lg6/z;->v:J

    iput-wide v2, p0, Lg6/z;->w:J

    iput-boolean v0, p0, Lg6/z;->x:Z

    iget-object v2, p0, Lg6/z;->c:Lg6/e0;

    iget-object v3, v2, Lg6/e0;->b:Landroid/util/SparseArray;

    :goto_37
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v0, v4, :cond_49

    iget-object v4, v2, Lg6/e0;->c:La9/a;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, La9/a;->b(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    :cond_49
    const/4 v0, -0x1

    iput v0, v2, Lg6/e0;->a:I

    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    if-eqz p1, :cond_58

    const/4 p1, 0x0

    iput-object p1, p0, Lg6/z;->B:Lcom/google/android/exoplayer2/Format;

    iput-object p1, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    iput-boolean v1, p0, Lg6/z;->z:Z

    :cond_58
    return-void
.end method

.method public final declared-synchronized C()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Lg6/z;->t:I

    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    iget-object v1, v0, Lg6/y;->d:Lg6/y$a;

    iput-object v1, v0, Lg6/y;->e:Lg6/y$a;
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_c

    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method public final D(Lc7/g;IZ)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    invoke-virtual {v0, p2}, Lg6/y;->c(I)I

    move-result p2

    iget-object v1, v0, Lg6/y;->f:Lg6/y$a;

    iget-object v2, v1, Lg6/y$a;->d:Lc7/a;

    iget-object v3, v2, Lc7/a;->a:[B

    iget-wide v4, v0, Lg6/y;->g:J

    iget-wide v6, v1, Lg6/y$a;->a:J

    sub-long/2addr v4, v6

    long-to-int v1, v4

    iget v2, v2, Lc7/a;->b:I

    add-int/2addr v1, v2

    invoke-interface {p1, v3, v1, p2}, Lc7/g;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_25

    if-eqz p3, :cond_1f

    return p2

    :cond_1f
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_25
    iget-wide p2, v0, Lg6/y;->g:J

    int-to-long v1, p1

    add-long/2addr p2, v1

    iput-wide p2, v0, Lg6/y;->g:J

    iget-object v1, v0, Lg6/y;->f:Lg6/y$a;

    iget-wide v2, v1, Lg6/y$a;->b:J

    cmp-long v4, p2, v2

    if-nez v4, :cond_37

    iget-object p2, v1, Lg6/y$a;->e:Lg6/y$a;

    iput-object p2, v0, Lg6/y;->f:Lg6/y$a;

    :cond_37
    return p1
.end method

.method public final declared-synchronized E(JZ)Z
    .registers 13

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Lg6/z;->C()V

    iget v0, p0, Lg6/z;->t:I

    invoke-virtual {p0, v0}, Lg6/z;->r(I)I

    move-result v2

    iget v0, p0, Lg6/z;->t:I

    iget v1, p0, Lg6/z;->q:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eq v0, v1, :cond_14

    const/4 v3, 0x1

    goto :goto_15

    :cond_14
    const/4 v3, 0x0

    :goto_15
    if-eqz v3, :cond_27

    iget-object v3, p0, Lg6/z;->o:[J

    aget-wide v4, v3, v2

    cmp-long v3, p1, v4

    if-ltz v3, :cond_27

    iget-wide v3, p0, Lg6/z;->w:J
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_43

    cmp-long v5, p1, v3

    if-lez v5, :cond_29

    if-nez p3, :cond_29

    :cond_27
    move-object v1, p0

    goto :goto_46

    :cond_29
    sub-int v3, v1, v0

    const/4 v6, 0x1

    move-object v1, p0

    move-wide v4, p1

    :try_start_2e
    invoke-virtual/range {v1 .. v6}, Lg6/z;->l(IIJZ)I

    move-result p1
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_40

    const/4 p2, -0x1

    if-ne p1, p2, :cond_37

    monitor-exit p0

    return v8

    :cond_37
    :try_start_37
    iput-wide v4, v1, Lg6/z;->u:J

    iget p2, v1, Lg6/z;->t:I

    add-int/2addr p2, p1

    iput p2, v1, Lg6/z;->t:I
    :try_end_3e
    .catchall {:try_start_37 .. :try_end_3e} :catchall_40

    monitor-exit p0

    return v7

    :catchall_40
    move-exception v0

    :goto_41
    move-object p1, v0

    goto :goto_48

    :catchall_43
    move-exception v0

    move-object v1, p0

    goto :goto_41

    :goto_46
    monitor-exit p0

    return v8

    :goto_48
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_40

    throw p1
.end method

.method public final declared-synchronized F(I)V
    .registers 4

    monitor-enter p0

    if-ltz p1, :cond_e

    :try_start_3
    iget v0, p0, Lg6/z;->t:I

    add-int/2addr v0, p1

    iget v1, p0, Lg6/z;->q:I

    if-gt v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :catchall_c
    move-exception p1

    goto :goto_19

    :cond_e
    const/4 v0, 0x0

    :goto_f
    invoke-static {v0}, Ld7/a;->b(Z)V

    iget v0, p0, Lg6/z;->t:I

    add-int/2addr v0, p1

    iput v0, p0, Lg6/z;->t:I
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_c

    monitor-exit p0

    return-void

    :goto_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_c

    throw p1
.end method

.method public final a(ILd7/x;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lg6/z;->c(ILd7/x;)V

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/Format;)V
    .registers 7

    invoke-virtual {p0, p1}, Lg6/z;->m(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, p0, Lg6/z;->A:Z

    iput-object p1, p0, Lg6/z;->B:Lcom/google/android/exoplayer2/Format;

    monitor-enter p0

    :try_start_a
    iput-boolean v1, p0, Lg6/z;->z:Z

    iget-object p1, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    invoke-static {v0, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_52

    if-eqz p1, :cond_17

    monitor-exit p0

    goto/16 :goto_113

    :cond_17
    :try_start_17
    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    iget-object p1, p1, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    const/4 v2, 0x1

    if-nez p1, :cond_24

    const/4 p1, 0x1

    goto :goto_25

    :cond_24
    const/4 p1, 0x0

    :goto_25
    if-nez p1, :cond_55

    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    iget-object p1, p1, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg6/z$b;

    iget-object p1, p1, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    iget-object p1, p1, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg6/z$b;

    iget-object p1, p1, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    iput-object p1, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    goto :goto_57

    :catchall_52
    move-exception p1

    goto/16 :goto_11d

    :cond_55
    iput-object v0, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    :goto_57
    iget-object p1, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    sget-object v3, Ld7/s;->a:Ljava/util/ArrayList;
    :try_end_5f
    .catchall {:try_start_17 .. :try_end_5f} :catchall_52

    if-nez v0, :cond_64

    :cond_61
    :goto_61
    const/4 p1, 0x0

    goto/16 :goto_10d

    :cond_64
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_120

    goto/16 :goto_ef

    :sswitch_6e
    const-string v3, "audio/g711-mlaw"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_78

    goto/16 :goto_ef

    :cond_78
    const/16 v4, 0xa

    goto/16 :goto_ef

    :sswitch_7c
    const-string v3, "audio/g711-alaw"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_86

    goto/16 :goto_ef

    :cond_86
    const/16 v4, 0x9

    goto/16 :goto_ef

    :sswitch_8a
    const-string v3, "audio/mpeg"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_94

    goto/16 :goto_ef

    :cond_94
    const/16 v4, 0x8

    goto/16 :goto_ef

    :sswitch_98
    const-string v3, "audio/flac"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a1

    goto :goto_ef

    :cond_a1
    const/4 v4, 0x7

    goto :goto_ef

    :sswitch_a3
    const-string v3, "audio/eac3"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac

    goto :goto_ef

    :cond_ac
    const/4 v4, 0x6

    goto :goto_ef

    :sswitch_ae
    const-string v3, "audio/raw"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b7

    goto :goto_ef

    :cond_b7
    const/4 v4, 0x5

    goto :goto_ef

    :sswitch_b9
    const-string v3, "audio/ac3"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c2

    goto :goto_ef

    :cond_c2
    const/4 v4, 0x4

    goto :goto_ef

    :sswitch_c4
    const-string v3, "audio/mp4a-latm"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cd

    goto :goto_ef

    :cond_cd
    const/4 v4, 0x3

    goto :goto_ef

    :sswitch_cf
    const-string v3, "audio/mpeg-L2"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d8

    goto :goto_ef

    :cond_d8
    const/4 v4, 0x2

    goto :goto_ef

    :sswitch_da
    const-string v3, "audio/mpeg-L1"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e3

    goto :goto_ef

    :cond_e3
    const/4 v4, 0x1

    goto :goto_ef

    :sswitch_e5
    const-string v3, "audio/eac3-joc"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ee

    goto :goto_ef

    :cond_ee
    const/4 v4, 0x0

    :goto_ef
    packed-switch v4, :pswitch_data_14e

    goto/16 :goto_61

    :pswitch_f4
    if-nez p1, :cond_f8

    goto/16 :goto_61

    :cond_f8
    :try_start_f8
    invoke-static {p1}, Ld7/s;->f(Ljava/lang/String;)Ld7/s$b;

    move-result-object p1

    if-nez p1, :cond_100

    goto/16 :goto_61

    :cond_100
    iget p1, p1, Ld7/s$b;->b:I

    invoke-static {p1}, Le5/a;->c(I)I

    move-result p1

    if-eqz p1, :cond_61

    const/16 v0, 0x10

    if-eq p1, v0, :cond_61

    :pswitch_10c
    const/4 p1, 0x1

    :goto_10d
    iput-boolean p1, p0, Lg6/z;->E:Z

    iput-boolean v1, p0, Lg6/z;->F:Z
    :try_end_111
    .catchall {:try_start_f8 .. :try_end_111} :catchall_52

    monitor-exit p0

    const/4 v1, 0x1

    :goto_113
    iget-object p1, p0, Lg6/z;->g:Lg6/z$c;

    if-eqz p1, :cond_11c

    if-eqz v1, :cond_11c

    invoke-interface {p1}, Lg6/z$c;->r()V

    :cond_11c
    return-void

    :goto_11d
    :try_start_11d
    monitor-exit p0
    :try_end_11e
    .catchall {:try_start_11d .. :try_end_11e} :catchall_52

    throw p1

    nop

    :sswitch_data_120
    .sparse-switch
        -0x7e929daa -> :sswitch_e5
        -0x19cc928c -> :sswitch_da
        -0x19cc928b -> :sswitch_cf
        -0x3313c2e -> :sswitch_c4
        0xb269698 -> :sswitch_b9
        0xb26d66f -> :sswitch_ae
        0x59ae0c65 -> :sswitch_a3
        0x59aeaa01 -> :sswitch_98
        0x59b1e81e -> :sswitch_8a
        0x71710385 -> :sswitch_7c
        0x717677f9 -> :sswitch_6e
    .end sparse-switch

    :pswitch_data_14e
    .packed-switch 0x0
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
        :pswitch_f4
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
        :pswitch_10c
    .end packed-switch
.end method

.method public final c(ILd7/x;)V
    .registers 12

    :cond_0
    :goto_0
    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    if-lez p1, :cond_2e

    invoke-virtual {v0, p1}, Lg6/y;->c(I)I

    move-result v1

    iget-object v2, v0, Lg6/y;->f:Lg6/y$a;

    iget-object v3, v2, Lg6/y$a;->d:Lc7/a;

    iget-object v4, v3, Lc7/a;->a:[B

    iget-wide v5, v0, Lg6/y;->g:J

    iget-wide v7, v2, Lg6/y$a;->a:J

    sub-long/2addr v5, v7

    long-to-int v2, v5

    iget v3, v3, Lc7/a;->b:I

    add-int/2addr v2, v3

    invoke-virtual {p2, v2, v4, v1}, Ld7/x;->c(I[BI)V

    sub-int/2addr p1, v1

    iget-wide v2, v0, Lg6/y;->g:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, v0, Lg6/y;->g:J

    iget-object v1, v0, Lg6/y;->f:Lg6/y$a;

    iget-wide v4, v1, Lg6/y$a;->b:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_0

    iget-object v1, v1, Lg6/y$a;->e:Lg6/y$a;

    iput-object v1, v0, Lg6/y;->f:Lg6/y$a;

    goto :goto_0

    :cond_2e
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public d(JIIILl5/w$a;)V
    .registers 20

    iget-boolean v0, p0, Lg6/z;->A:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lg6/z;->B:Lcom/google/android/exoplayer2/Format;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lg6/z;->b(Lcom/google/android/exoplayer2/Format;)V

    :cond_c
    and-int/lit8 v0, p3, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_14

    const/4 v4, 0x1

    goto :goto_15

    :cond_14
    const/4 v4, 0x0

    :goto_15
    iget-boolean v5, p0, Lg6/z;->y:Z

    if-eqz v5, :cond_1f

    if-nez v4, :cond_1d

    goto/16 :goto_a0

    :cond_1d
    iput-boolean v2, p0, Lg6/z;->y:Z

    :cond_1f
    iget-wide v5, p0, Lg6/z;->G:J

    add-long/2addr v5, p1

    iget-boolean v7, p0, Lg6/z;->E:Z

    if-eqz v7, :cond_4e

    iget-wide v7, p0, Lg6/z;->u:J

    cmp-long v9, v5, v7

    if-gez v9, :cond_2e

    goto/16 :goto_a0

    :cond_2e
    if-nez v0, :cond_4e

    iget-boolean v0, p0, Lg6/z;->F:Z

    if-nez v0, :cond_4b

    const-string v0, "SampleQueue"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Overriding unexpected non-sync sample for format: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v3, p0, Lg6/z;->F:Z

    :cond_4b
    or-int/lit8 v0, p3, 0x1

    goto :goto_50

    :cond_4e
    move/from16 v0, p3

    :goto_50
    iget-boolean v7, p0, Lg6/z;->H:Z

    if-eqz v7, :cond_a1

    if-eqz v4, :cond_a0

    monitor-enter p0

    :try_start_57
    iget v4, p0, Lg6/z;->q:I

    if-nez v4, :cond_67

    iget-wide v7, p0, Lg6/z;->v:J
    :try_end_5d
    .catchall {:try_start_57 .. :try_end_5d} :catchall_65

    cmp-long v4, v5, v7

    if-lez v4, :cond_62

    goto :goto_63

    :cond_62
    const/4 v3, 0x0

    :goto_63
    monitor-exit p0

    goto :goto_98

    :catchall_65
    move-exception v0

    goto :goto_9e

    :cond_67
    :try_start_67
    invoke-virtual {p0}, Lg6/z;->o()J

    move-result-wide v7
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_65

    cmp-long v4, v7, v5

    if-ltz v4, :cond_72

    monitor-exit p0

    const/4 v3, 0x0

    goto :goto_98

    :cond_72
    :try_start_72
    iget v4, p0, Lg6/z;->q:I

    add-int/lit8 v7, v4, -0x1

    invoke-virtual {p0, v7}, Lg6/z;->r(I)I

    move-result v7

    :cond_7a
    :goto_7a
    iget v8, p0, Lg6/z;->t:I

    if-le v4, v8, :cond_91

    iget-object v8, p0, Lg6/z;->o:[J

    aget-wide v9, v8, v7

    cmp-long v8, v9, v5

    if-ltz v8, :cond_91

    add-int/lit8 v4, v4, -0x1

    add-int/lit8 v7, v7, -0x1

    const/4 v8, -0x1

    if-ne v7, v8, :cond_7a

    iget v7, p0, Lg6/z;->j:I

    sub-int/2addr v7, v3

    goto :goto_7a

    :cond_91
    iget v7, p0, Lg6/z;->r:I

    add-int/2addr v7, v4

    invoke-virtual {p0, v7}, Lg6/z;->j(I)J
    :try_end_97
    .catchall {:try_start_72 .. :try_end_97} :catchall_65

    monitor-exit p0

    :goto_98
    if-nez v3, :cond_9b

    goto :goto_a0

    :cond_9b
    iput-boolean v2, p0, Lg6/z;->H:Z

    goto :goto_a1

    :goto_9e
    :try_start_9e
    monitor-exit p0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_65

    throw v0

    :cond_a0
    :goto_a0
    return-void

    :cond_a1
    :goto_a1
    iget-object v2, p0, Lg6/z;->a:Lg6/y;

    iget-wide v2, v2, Lg6/y;->g:J

    move/from16 v7, p4

    int-to-long v8, v7

    sub-long/2addr v2, v8

    move/from16 v4, p5

    int-to-long v8, v4

    sub-long/2addr v2, v8

    move-wide v11, v5

    move-wide v5, v2

    move-wide v2, v11

    move-object v1, p0

    move-object/from16 v8, p6

    move v4, v0

    invoke-virtual/range {v1 .. v8}, Lg6/z;->f(JIJILl5/w$a;)V

    return-void
.end method

.method public final e(Lc7/g;IZ)I
    .registers 4

    invoke-virtual {p0, p1, p2, p3}, Lg6/z;->D(Lc7/g;IZ)I

    move-result p1

    return p1
.end method

.method public final declared-synchronized f(JIJILl5/w$a;)V
    .registers 16

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lg6/z;->q:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_24

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lg6/z;->r(I)I

    move-result v0

    iget-object v3, p0, Lg6/z;->l:[J

    aget-wide v4, v3, v0

    iget-object v3, p0, Lg6/z;->m:[I

    aget v0, v3, v0

    int-to-long v6, v0

    add-long/2addr v4, v6

    cmp-long v0, v4, p4

    if-gtz v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    invoke-static {v0}, Ld7/a;->b(Z)V

    goto :goto_24

    :catchall_21
    move-exception p1

    goto/16 :goto_156

    :cond_24
    :goto_24
    const/high16 v0, 0x20000000

    and-int/2addr v0, p3

    if-eqz v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    iput-boolean v0, p0, Lg6/z;->x:Z

    iget-wide v3, p0, Lg6/z;->w:J

    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lg6/z;->w:J

    iget v0, p0, Lg6/z;->q:I

    invoke-virtual {p0, v0}, Lg6/z;->r(I)I

    move-result v0

    iget-object v3, p0, Lg6/z;->o:[J

    aput-wide p1, v3, v0

    iget-object p1, p0, Lg6/z;->l:[J

    aput-wide p4, p1, v0

    iget-object p1, p0, Lg6/z;->m:[I

    aput p6, p1, v0

    iget-object p1, p0, Lg6/z;->n:[I

    aput p3, p1, v0

    iget-object p1, p0, Lg6/z;->p:[Ll5/w$a;

    aput-object p7, p1, v0

    iget-object p1, p0, Lg6/z;->k:[I

    iget p2, p0, Lg6/z;->D:I

    aput p2, p1, v0

    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    iget-object p1, p1, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_62

    const/4 p1, 0x1

    goto :goto_63

    :cond_62
    const/4 p1, 0x0

    :goto_63
    if-nez p1, :cond_7e

    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    iget-object p1, p1, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    sub-int/2addr p2, v1

    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg6/z$b;

    iget-object p1, p1, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    iget-object p2, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p1, p2}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e2

    :cond_7e
    iget-object p1, p0, Lg6/z;->d:Lcom/google/android/exoplayer2/drm/e;

    if-eqz p1, :cond_90

    iget-object p2, p0, Lg6/z;->f:Landroid/os/Looper;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p3, p0, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p4, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2, p3, p4}, Lcom/google/android/exoplayer2/drm/e;->b(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/drm/e$b;

    move-result-object p1

    goto :goto_92

    :cond_90
    sget-object p1, Lcom/google/android/exoplayer2/drm/e$b;->Y8:Landroidx/appcompat/app/s;

    :goto_92
    iget-object p2, p0, Lg6/z;->c:Lg6/e0;

    iget p3, p0, Lg6/z;->r:I

    iget p4, p0, Lg6/z;->q:I

    add-int/2addr p3, p4

    new-instance p4, Lg6/z$b;

    iget-object p5, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p4, p5, p1}, Lg6/z$b;-><init>(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/drm/e$b;)V

    iget-object p1, p2, Lg6/e0;->b:Landroid/util/SparseArray;

    iget p5, p2, Lg6/e0;->a:I

    const/4 p6, -0x1

    if-ne p5, p6, :cond_b8

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p5

    if-nez p5, :cond_b2

    const/4 p5, 0x1

    goto :goto_b3

    :cond_b2
    const/4 p5, 0x0

    :goto_b3
    invoke-static {p5}, Ld7/a;->d(Z)V

    iput v2, p2, Lg6/e0;->a:I

    :cond_b8
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p5

    if-lez p5, :cond_df

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p5

    sub-int/2addr p5, v1

    invoke-virtual {p1, p5}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p5

    if-lt p3, p5, :cond_cb

    const/4 p6, 0x1

    goto :goto_cc

    :cond_cb
    const/4 p6, 0x0

    :goto_cc
    invoke-static {p6}, Ld7/a;->b(Z)V

    if-ne p5, p3, :cond_df

    iget-object p2, p2, Lg6/e0;->c:La9/a;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p5

    sub-int/2addr p5, v1

    invoke-virtual {p1, p5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p5

    invoke-virtual {p2, p5}, La9/a;->b(Ljava/lang/Object;)V

    :cond_df
    invoke-virtual {p1, p3, p4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    :cond_e2
    iget p1, p0, Lg6/z;->q:I

    add-int/2addr p1, v1

    iput p1, p0, Lg6/z;->q:I

    iget p2, p0, Lg6/z;->j:I

    if-ne p1, p2, :cond_154

    add-int/lit16 p1, p2, 0x3e8

    new-array p3, p1, [I

    new-array p4, p1, [J

    new-array p5, p1, [J

    new-array p6, p1, [I

    new-array p7, p1, [I

    new-array v0, p1, [Ll5/w$a;

    iget v1, p0, Lg6/z;->s:I

    sub-int/2addr p2, v1

    iget-object v3, p0, Lg6/z;->l:[J

    invoke-static {v3, v1, p4, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lg6/z;->o:[J

    iget v3, p0, Lg6/z;->s:I

    invoke-static {v1, v3, p5, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lg6/z;->n:[I

    iget v3, p0, Lg6/z;->s:I

    invoke-static {v1, v3, p6, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lg6/z;->m:[I

    iget v3, p0, Lg6/z;->s:I

    invoke-static {v1, v3, p7, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lg6/z;->p:[Ll5/w$a;

    iget v3, p0, Lg6/z;->s:I

    invoke-static {v1, v3, v0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lg6/z;->k:[I

    iget v3, p0, Lg6/z;->s:I

    invoke-static {v1, v3, p3, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, p0, Lg6/z;->s:I

    iget-object v3, p0, Lg6/z;->l:[J

    invoke-static {v3, v2, p4, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lg6/z;->o:[J

    invoke-static {v3, v2, p5, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lg6/z;->n:[I

    invoke-static {v3, v2, p6, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lg6/z;->m:[I

    invoke-static {v3, v2, p7, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lg6/z;->p:[Ll5/w$a;

    invoke-static {v3, v2, v0, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Lg6/z;->k:[I

    invoke-static {v3, v2, p3, p2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object p4, p0, Lg6/z;->l:[J

    iput-object p5, p0, Lg6/z;->o:[J

    iput-object p6, p0, Lg6/z;->n:[I

    iput-object p7, p0, Lg6/z;->m:[I

    iput-object v0, p0, Lg6/z;->p:[Ll5/w$a;

    iput-object p3, p0, Lg6/z;->k:[I

    iput v2, p0, Lg6/z;->s:I

    iput p1, p0, Lg6/z;->j:I
    :try_end_154
    .catchall {:try_start_1 .. :try_end_154} :catchall_21

    :cond_154
    monitor-exit p0

    return-void

    :goto_156
    :try_start_156
    monitor-exit p0
    :try_end_157
    .catchall {:try_start_156 .. :try_end_157} :catchall_21

    throw p1
.end method

.method public final g(I)J
    .registers 8

    iget-wide v0, p0, Lg6/z;->v:J

    invoke-virtual {p0, p1}, Lg6/z;->p(I)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lg6/z;->v:J

    iget v0, p0, Lg6/z;->q:I

    sub-int/2addr v0, p1

    iput v0, p0, Lg6/z;->q:I

    iget v0, p0, Lg6/z;->r:I

    add-int/2addr v0, p1

    iput v0, p0, Lg6/z;->r:I

    iget v1, p0, Lg6/z;->s:I

    add-int/2addr v1, p1

    iput v1, p0, Lg6/z;->s:I

    iget v2, p0, Lg6/z;->j:I

    if-lt v1, v2, :cond_22

    sub-int/2addr v1, v2

    iput v1, p0, Lg6/z;->s:I

    :cond_22
    iget v1, p0, Lg6/z;->t:I

    sub-int/2addr v1, p1

    iput v1, p0, Lg6/z;->t:I

    const/4 p1, 0x0

    if-gez v1, :cond_2c

    iput p1, p0, Lg6/z;->t:I

    :cond_2c
    iget-object v1, p0, Lg6/z;->c:Lg6/e0;

    iget-object v2, v1, Lg6/e0;->b:Landroid/util/SparseArray;

    :goto_30
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge p1, v3, :cond_56

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    if-lt v0, v4, :cond_56

    iget-object v4, v1, Lg6/e0;->c:La9/a;

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, La9/a;->b(Ljava/lang/Object;)V

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->removeAt(I)V

    iget p1, v1, Lg6/e0;->a:I

    if-lez p1, :cond_54

    add-int/lit8 p1, p1, -0x1

    iput p1, v1, Lg6/e0;->a:I

    :cond_54
    move p1, v3

    goto :goto_30

    :cond_56
    iget p1, p0, Lg6/z;->q:I

    if-nez p1, :cond_6d

    iget p1, p0, Lg6/z;->s:I

    if-nez p1, :cond_60

    iget p1, p0, Lg6/z;->j:I

    :cond_60
    add-int/lit8 p1, p1, -0x1

    iget-object v0, p0, Lg6/z;->l:[J

    aget-wide v1, v0, p1

    iget-object v0, p0, Lg6/z;->m:[I

    aget p1, v0, p1

    int-to-long v3, p1

    add-long/2addr v1, v3

    return-wide v1

    :cond_6d
    iget-object p1, p0, Lg6/z;->l:[J

    iget v0, p0, Lg6/z;->s:I

    aget-wide v0, p1, v0

    return-wide v0
.end method

.method public final h(JZZ)V
    .registers 16

    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    monitor-enter p0

    :try_start_3
    iget v1, p0, Lg6/z;->q:I

    const-wide/16 v2, -0x1

    if-eqz v1, :cond_13

    iget-object v4, p0, Lg6/z;->o:[J

    iget v6, p0, Lg6/z;->s:I

    aget-wide v7, v4, v6
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_38

    cmp-long v4, p1, v7

    if-gez v4, :cond_15

    :cond_13
    move-object v5, p0

    goto :goto_3b

    :cond_15
    if-eqz p4, :cond_1d

    :try_start_17
    iget p4, p0, Lg6/z;->t:I
    :try_end_19
    .catchall {:try_start_17 .. :try_end_19} :catchall_22

    if-eq p4, v1, :cond_1d

    add-int/lit8 v1, p4, 0x1

    :cond_1d
    move-object v5, p0

    move-wide v8, p1

    move v10, p3

    move v7, v1

    goto :goto_26

    :catchall_22
    move-exception v0

    move-object p1, v0

    move-object v5, p0

    goto :goto_40

    :goto_26
    :try_start_26
    invoke-virtual/range {v5 .. v10}, Lg6/z;->l(IIJZ)I

    move-result p1
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_35

    const/4 p2, -0x1

    if-ne p1, p2, :cond_2f

    monitor-exit p0

    goto :goto_3c

    :cond_2f
    :try_start_2f
    invoke-virtual {p0, p1}, Lg6/z;->g(I)J

    move-result-wide v2
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_35

    monitor-exit p0

    goto :goto_3c

    :catchall_35
    move-exception v0

    :goto_36
    move-object p1, v0

    goto :goto_40

    :catchall_38
    move-exception v0

    move-object v5, p0

    goto :goto_36

    :goto_3b
    monitor-exit p0

    :goto_3c
    invoke-virtual {v0, v2, v3}, Lg6/y;->b(J)V

    return-void

    :goto_40
    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_35

    throw p1
.end method

.method public final i()V
    .registers 4

    iget-object v0, p0, Lg6/z;->a:Lg6/y;

    monitor-enter p0

    :try_start_3
    iget v1, p0, Lg6/z;->q:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_14

    if-nez v1, :cond_b

    monitor-exit p0

    const-wide/16 v1, -0x1

    goto :goto_10

    :cond_b
    :try_start_b
    invoke-virtual {p0, v1}, Lg6/z;->g(I)J

    move-result-wide v1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_14

    monitor-exit p0

    :goto_10
    invoke-virtual {v0, v1, v2}, Lg6/y;->b(J)V

    return-void

    :catchall_14
    move-exception v0

    :try_start_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v0
.end method

.method public final j(I)J
    .registers 10

    iget v0, p0, Lg6/z;->r:I

    iget v1, p0, Lg6/z;->q:I

    add-int/2addr v0, v1

    sub-int/2addr v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ltz v0, :cond_11

    iget v4, p0, Lg6/z;->t:I

    sub-int/2addr v1, v4

    if-gt v0, v1, :cond_11

    const/4 v1, 0x1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    invoke-static {v1}, Ld7/a;->b(Z)V

    iget v1, p0, Lg6/z;->q:I

    sub-int/2addr v1, v0

    iput v1, p0, Lg6/z;->q:I

    iget-wide v4, p0, Lg6/z;->v:J

    invoke-virtual {p0, v1}, Lg6/z;->p(I)J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, p0, Lg6/z;->w:J

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lg6/z;->x:Z

    if-eqz v0, :cond_2d

    const/4 v2, 0x1

    :cond_2d
    iput-boolean v2, p0, Lg6/z;->x:Z

    iget-object v0, p0, Lg6/z;->c:Lg6/e0;

    iget-object v1, v0, Lg6/e0;->b:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    sub-int/2addr v2, v3

    :goto_38
    if-ltz v2, :cond_4f

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    if-ge p1, v4, :cond_4f

    iget-object v4, v0, Lg6/e0;->c:La9/a;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, La9/a;->b(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->removeAt(I)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_38

    :cond_4f
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-lez p1, :cond_61

    iget p1, v0, Lg6/e0;->a:I

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_62

    :cond_61
    const/4 p1, -0x1

    :goto_62
    iput p1, v0, Lg6/e0;->a:I

    iget p1, p0, Lg6/z;->q:I

    if-eqz p1, :cond_78

    sub-int/2addr p1, v3

    invoke-virtual {p0, p1}, Lg6/z;->r(I)I

    move-result p1

    iget-object v0, p0, Lg6/z;->l:[J

    aget-wide v1, v0, p1

    iget-object v0, p0, Lg6/z;->m:[I

    aget p1, v0, p1

    int-to-long v3, p1

    add-long/2addr v1, v3

    return-wide v1

    :cond_78
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final k(I)V
    .registers 10

    invoke-virtual {p0, p1}, Lg6/z;->j(I)J

    move-result-wide v0

    iget-object p1, p0, Lg6/z;->a:Lg6/y;

    iget v2, p1, Lg6/y;->b:I

    iput-wide v0, p1, Lg6/y;->g:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_40

    iget-object v3, p1, Lg6/y;->d:Lg6/y$a;

    iget-wide v4, v3, Lg6/y$a;->a:J

    cmp-long v6, v0, v4

    if-nez v6, :cond_19

    goto :goto_40

    :cond_19
    :goto_19
    iget-wide v0, p1, Lg6/y;->g:J

    iget-wide v4, v3, Lg6/y$a;->b:J

    cmp-long v6, v0, v4

    if-lez v6, :cond_24

    iget-object v3, v3, Lg6/y$a;->e:Lg6/y$a;

    goto :goto_19

    :cond_24
    iget-object v0, v3, Lg6/y$a;->e:Lg6/y$a;

    invoke-virtual {p1, v0}, Lg6/y;->a(Lg6/y$a;)V

    new-instance v1, Lg6/y$a;

    invoke-direct {v1, v2, v4, v5}, Lg6/y$a;-><init>(IJ)V

    iput-object v1, v3, Lg6/y$a;->e:Lg6/y$a;

    iget-wide v6, p1, Lg6/y;->g:J

    cmp-long v2, v6, v4

    if-nez v2, :cond_37

    move-object v3, v1

    :cond_37
    iput-object v3, p1, Lg6/y;->f:Lg6/y$a;

    iget-object v2, p1, Lg6/y;->e:Lg6/y$a;

    if-ne v2, v0, :cond_3f

    iput-object v1, p1, Lg6/y;->e:Lg6/y$a;

    :cond_3f
    return-void

    :cond_40
    :goto_40
    iget-object v0, p1, Lg6/y;->d:Lg6/y$a;

    invoke-virtual {p1, v0}, Lg6/y;->a(Lg6/y$a;)V

    new-instance v0, Lg6/y$a;

    iget-wide v3, p1, Lg6/y;->g:J

    invoke-direct {v0, v2, v3, v4}, Lg6/y$a;-><init>(IJ)V

    iput-object v0, p1, Lg6/y;->d:Lg6/y$a;

    iput-object v0, p1, Lg6/y;->e:Lg6/y$a;

    iput-object v0, p1, Lg6/y;->f:Lg6/y$a;

    return-void
.end method

.method public final l(IIJZ)I
    .registers 12

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, p2, :cond_27

    iget-object v3, p0, Lg6/z;->o:[J

    aget-wide v4, v3, p1

    cmp-long v3, v4, p3

    if-gtz v3, :cond_27

    if-eqz p5, :cond_17

    iget-object v3, p0, Lg6/z;->n:[I

    aget v3, v3, p1

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_1d

    :cond_17
    cmp-long v0, v4, p3

    if-nez v0, :cond_1c

    return v2

    :cond_1c
    move v0, v2

    :cond_1d
    add-int/lit8 p1, p1, 0x1

    iget v3, p0, Lg6/z;->j:I

    if-ne p1, v3, :cond_24

    const/4 p1, 0x0

    :cond_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_27
    return v0
.end method

.method public m(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;
    .registers 7

    iget-wide v0, p0, Lg6/z;->G:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_23

    iget-wide v0, p1, Lcom/google/android/exoplayer2/Format;->p:J

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, v0, v2

    if-eqz v4, :cond_23

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v0

    iget-wide v1, p1, Lcom/google/android/exoplayer2/Format;->p:J

    iget-wide v3, p0, Lg6/z;->G:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/google/android/exoplayer2/Format$b;->o:J

    new-instance p1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    :cond_23
    return-object p1
.end method

.method public final declared-synchronized n()J
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lg6/z;->w:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public final declared-synchronized o()J
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, Lg6/z;->v:J

    iget v2, p0, Lg6/z;->t:I

    invoke-virtual {p0, v2}, Lg6/z;->p(I)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_f

    monitor-exit p0

    return-wide v0

    :catchall_f
    move-exception v0

    :try_start_10
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw v0
.end method

.method public final p(I)J
    .registers 9

    const-wide/high16 v0, -0x8000000000000000L

    if-nez p1, :cond_5

    return-wide v0

    :cond_5
    add-int/lit8 v2, p1, -0x1

    invoke-virtual {p0, v2}, Lg6/z;->r(I)I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, p1, :cond_2b

    iget-object v4, p0, Lg6/z;->o:[J

    aget-wide v5, v4, v2

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iget-object v4, p0, Lg6/z;->n:[I

    aget v4, v4, v2

    and-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_1f

    return-wide v0

    :cond_1f
    add-int/lit8 v2, v2, -0x1

    const/4 v4, -0x1

    if-ne v2, v4, :cond_28

    iget v2, p0, Lg6/z;->j:I

    add-int/lit8 v2, v2, -0x1

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_2b
    return-wide v0
.end method

.method public final q()I
    .registers 3

    iget v0, p0, Lg6/z;->r:I

    iget v1, p0, Lg6/z;->t:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final r(I)I
    .registers 3

    iget v0, p0, Lg6/z;->s:I

    add-int/2addr v0, p1

    iget p1, p0, Lg6/z;->j:I

    if-ge v0, p1, :cond_8

    return v0

    :cond_8
    sub-int/2addr v0, p1

    return v0
.end method

.method public final declared-synchronized s(JZ)I
    .registers 12

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lg6/z;->t:I

    invoke-virtual {p0, v0}, Lg6/z;->r(I)I

    move-result v2

    iget v0, p0, Lg6/z;->t:I

    iget v1, p0, Lg6/z;->q:I

    const/4 v7, 0x0

    if-eq v0, v1, :cond_10

    const/4 v3, 0x1

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    if-eqz v3, :cond_1b

    iget-object v3, p0, Lg6/z;->o:[J

    aget-wide v4, v3, v2

    cmp-long v3, p1, v4

    if-gez v3, :cond_1d

    :cond_1b
    move-object v1, p0

    goto :goto_3e

    :cond_1d
    iget-wide v3, p0, Lg6/z;->w:J
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_3b

    cmp-long v5, p1, v3

    if-lez v5, :cond_28

    if-eqz p3, :cond_28

    sub-int/2addr v1, v0

    monitor-exit p0

    return v1

    :cond_28
    sub-int v3, v1, v0

    const/4 v6, 0x1

    move-object v1, p0

    move-wide v4, p1

    :try_start_2d
    invoke-virtual/range {v1 .. v6}, Lg6/z;->l(IIJZ)I

    move-result p1
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_38

    const/4 p2, -0x1

    if-ne p1, p2, :cond_36

    monitor-exit p0

    return v7

    :cond_36
    monitor-exit p0

    return p1

    :catchall_38
    move-exception v0

    :goto_39
    move-object p1, v0

    goto :goto_40

    :catchall_3b
    move-exception v0

    move-object v1, p0

    goto :goto_39

    :goto_3e
    monitor-exit p0

    return v7

    :goto_40
    :try_start_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_38

    throw p1
.end method

.method public final declared-synchronized t()Lcom/google/android/exoplayer2/Format;
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lg6/z;->z:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    :goto_9
    monitor-exit p0

    return-object v0

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public final declared-synchronized u(Z)Z
    .registers 6

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lg6/z;->t:I

    iget v1, p0, Lg6/z;->q:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    if-nez v0, :cond_22

    if-nez p1, :cond_1f

    iget-boolean p1, p0, Lg6/z;->x:Z

    if-nez p1, :cond_1f

    iget-object p1, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    if-eqz p1, :cond_20

    iget-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1d

    if-eq p1, v0, :cond_20

    goto :goto_1f

    :catchall_1d
    move-exception p1

    goto :goto_42

    :cond_1f
    :goto_1f
    const/4 v2, 0x1

    :cond_20
    monitor-exit p0

    return v2

    :cond_22
    :try_start_22
    iget-object p1, p0, Lg6/z;->c:Lg6/e0;

    invoke-virtual {p0}, Lg6/z;->q()I

    move-result v0

    invoke-virtual {p1, v0}, Lg6/e0;->a(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg6/z$b;

    iget-object p1, p1, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    iget-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;
    :try_end_32
    .catchall {:try_start_22 .. :try_end_32} :catchall_1d

    if-eq p1, v0, :cond_36

    monitor-exit p0

    return v3

    :cond_36
    :try_start_36
    iget p1, p0, Lg6/z;->t:I

    invoke-virtual {p0, p1}, Lg6/z;->r(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lg6/z;->v(I)Z

    move-result p1
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_1d

    monitor-exit p0

    return p1

    :goto_42
    :try_start_42
    monitor-exit p0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_1d

    throw p1
.end method

.method public final v(I)Z
    .registers 4

    iget-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v0, :cond_1f

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getState()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1f

    iget-object v0, p0, Lg6/z;->n:[I

    aget p1, v0, p1

    const/high16 v0, 0x40000000    # 2.0f

    and-int/2addr p1, v0

    if-nez p1, :cond_1d

    iget-object p1, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/c;->d()Z

    move-result p1

    if-eqz p1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    return p1

    :cond_1f
    :goto_1f
    const/4 p1, 0x1

    return p1
.end method

.method public final w()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_c

    goto :goto_16

    :cond_c
    iget-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/c;->getError()Lcom/google/android/exoplayer2/drm/c$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v0

    :cond_16
    :goto_16
    return-void
.end method

.method public final x(Lcom/google/android/exoplayer2/Format;Lc5/p0;)V
    .registers 9

    iget-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    if-nez v0, :cond_6

    const/4 v1, 0x1

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_b

    const/4 v0, 0x0

    goto :goto_d

    :cond_b
    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    :goto_d
    iput-object p1, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    iget-object v2, p1, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iget-object v3, p0, Lg6/z;->d:Lcom/google/android/exoplayer2/drm/e;

    if-eqz v3, :cond_25

    invoke-interface {v3, p1}, Lcom/google/android/exoplayer2/drm/e;->c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v5

    iput-object v4, v5, Lcom/google/android/exoplayer2/Format$b;->D:Ljava/lang/Class;

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    goto :goto_26

    :cond_25
    move-object v4, p1

    :goto_26
    iput-object v4, p2, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v4, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object v4, p2, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    if-nez v3, :cond_2f

    goto :goto_4e

    :cond_2f
    if-nez v1, :cond_38

    invoke-static {v0, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    goto :goto_4e

    :cond_38
    iget-object v0, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iget-object v1, p0, Lg6/z;->f:Landroid/os/Looper;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lg6/z;->e:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-interface {v3, v1, v2, p1}, Lcom/google/android/exoplayer2/drm/e;->a(Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/d$a;Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/drm/c;

    move-result-object p1

    iput-object p1, p0, Lg6/z;->i:Lcom/google/android/exoplayer2/drm/c;

    iput-object p1, p2, Lc5/p0;->a:Lcom/google/android/exoplayer2/drm/c;

    if-eqz v0, :cond_4e

    invoke-interface {v0, v2}, Lcom/google/android/exoplayer2/drm/c;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    :cond_4e
    :goto_4e
    return-void
.end method

.method public final declared-synchronized y()I
    .registers 4

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lg6/z;->t:I

    invoke-virtual {p0, v0}, Lg6/z;->r(I)I

    move-result v0

    iget v1, p0, Lg6/z;->t:I

    iget v2, p0, Lg6/z;->q:I

    if-eq v1, v2, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    if-eqz v1, :cond_19

    iget-object v1, p0, Lg6/z;->k:[I

    aget v0, v1, v0

    goto :goto_1b

    :catchall_17
    move-exception v0

    goto :goto_1d

    :cond_19
    iget v0, p0, Lg6/z;->D:I
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_17

    :goto_1b
    monitor-exit p0

    return v0

    :goto_1d
    :try_start_1d
    monitor-exit p0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_17

    throw v0
.end method

.method public final z(Lc5/p0;Lf5/g;IZ)I
    .registers 16

    and-int/lit8 v0, p3, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    iget-object v3, p0, Lg6/z;->b:Lg6/z$a;

    monitor-enter p0

    :try_start_c
    iput-boolean v1, p2, Lf5/g;->d:Z

    iget v4, p0, Lg6/z;->t:I

    iget v5, p0, Lg6/z;->q:I

    if-eq v4, v5, :cond_16

    const/4 v4, 0x1

    goto :goto_17

    :cond_16
    const/4 v4, 0x0

    :goto_17
    const/4 v5, -0x4

    const/4 v6, 0x4

    const/4 v7, -0x3

    const/4 v8, -0x5

    if-nez v4, :cond_3f

    if-nez p4, :cond_3a

    iget-boolean p4, p0, Lg6/z;->x:Z

    if-eqz p4, :cond_24

    goto :goto_3a

    :cond_24
    iget-object p4, p0, Lg6/z;->C:Lcom/google/android/exoplayer2/Format;

    if-eqz p4, :cond_38

    if-nez v0, :cond_32

    iget-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    if-eq p4, v0, :cond_38

    goto :goto_32

    :catchall_2f
    move-exception p1

    goto/16 :goto_c9

    :cond_32
    :goto_32
    invoke-virtual {p0, p4, p1}, Lg6/z;->x(Lcom/google/android/exoplayer2/Format;Lc5/p0;)V
    :try_end_35
    .catchall {:try_start_c .. :try_end_35} :catchall_2f

    monitor-exit p0

    :goto_36
    const/4 v7, -0x5

    goto :goto_94

    :cond_38
    monitor-exit p0

    goto :goto_94

    :cond_3a
    :goto_3a
    :try_start_3a
    iput v6, p2, Lf5/a;->a:I
    :try_end_3c
    .catchall {:try_start_3a .. :try_end_3c} :catchall_2f

    monitor-exit p0

    :goto_3d
    const/4 v7, -0x4

    goto :goto_94

    :cond_3f
    :try_start_3f
    iget-object p4, p0, Lg6/z;->c:Lg6/e0;

    invoke-virtual {p0}, Lg6/z;->q()I

    move-result v4

    invoke-virtual {p4, v4}, Lg6/e0;->a(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lg6/z$b;

    iget-object p4, p4, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    if-nez v0, :cond_8f

    iget-object v0, p0, Lg6/z;->h:Lcom/google/android/exoplayer2/Format;

    if-eq p4, v0, :cond_54

    goto :goto_8f

    :cond_54
    iget p1, p0, Lg6/z;->t:I

    invoke-virtual {p0, p1}, Lg6/z;->r(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lg6/z;->v(I)Z

    move-result p4

    if-nez p4, :cond_64

    iput-boolean v2, p2, Lf5/g;->d:Z
    :try_end_62
    .catchall {:try_start_3f .. :try_end_62} :catchall_2f

    monitor-exit p0

    goto :goto_94

    :cond_64
    :try_start_64
    iget-object p4, p0, Lg6/z;->n:[I

    aget p4, p4, p1

    iput p4, p2, Lf5/a;->a:I

    iget-object p4, p0, Lg6/z;->o:[J

    aget-wide v7, p4, p1

    iput-wide v7, p2, Lf5/g;->e:J

    iget-wide v9, p0, Lg6/z;->u:J

    cmp-long p4, v7, v9

    if-gez p4, :cond_7b

    const/high16 p4, -0x80000000

    invoke-virtual {p2, p4}, Lf5/a;->c(I)V

    :cond_7b
    iget-object p4, p0, Lg6/z;->m:[I

    aget p4, p4, p1

    iput p4, v3, Lg6/z$a;->a:I

    iget-object p4, p0, Lg6/z;->l:[J

    aget-wide v7, p4, p1

    iput-wide v7, v3, Lg6/z$a;->b:J

    iget-object p4, p0, Lg6/z;->p:[Ll5/w$a;

    aget-object p1, p4, p1

    iput-object p1, v3, Lg6/z$a;->c:Ll5/w$a;
    :try_end_8d
    .catchall {:try_start_64 .. :try_end_8d} :catchall_2f

    monitor-exit p0

    goto :goto_3d

    :cond_8f
    :goto_8f
    :try_start_8f
    invoke-virtual {p0, p4, p1}, Lg6/z;->x(Lcom/google/android/exoplayer2/Format;Lc5/p0;)V
    :try_end_92
    .catchall {:try_start_8f .. :try_end_92} :catchall_2f

    monitor-exit p0

    goto :goto_36

    :goto_94
    if-ne v7, v5, :cond_c8

    invoke-virtual {p2, v6}, Lf5/a;->g(I)Z

    move-result p1

    if-nez p1, :cond_c8

    and-int/lit8 p1, p3, 0x1

    if-eqz p1, :cond_a1

    const/4 v1, 0x1

    :cond_a1
    and-int/lit8 p1, p3, 0x4

    if-nez p1, :cond_c1

    if-eqz v1, :cond_b3

    iget-object p1, p0, Lg6/z;->a:Lg6/y;

    iget-object p3, p0, Lg6/z;->b:Lg6/z$a;

    iget-object p4, p1, Lg6/y;->e:Lg6/y$a;

    iget-object p1, p1, Lg6/y;->c:Ld7/x;

    invoke-static {p4, p2, p3, p1}, Lg6/y;->f(Lg6/y$a;Lf5/g;Lg6/z$a;Ld7/x;)Lg6/y$a;

    goto :goto_c1

    :cond_b3
    iget-object p1, p0, Lg6/z;->a:Lg6/y;

    iget-object p3, p0, Lg6/z;->b:Lg6/z$a;

    iget-object p4, p1, Lg6/y;->e:Lg6/y$a;

    iget-object v0, p1, Lg6/y;->c:Ld7/x;

    invoke-static {p4, p2, p3, v0}, Lg6/y;->f(Lg6/y$a;Lf5/g;Lg6/z$a;Ld7/x;)Lg6/y$a;

    move-result-object p2

    iput-object p2, p1, Lg6/y;->e:Lg6/y$a;

    :cond_c1
    :goto_c1
    if-nez v1, :cond_c8

    iget p1, p0, Lg6/z;->t:I

    add-int/2addr p1, v2

    iput p1, p0, Lg6/z;->t:I

    :cond_c8
    return v7

    :goto_c9
    :try_start_c9
    monitor-exit p0
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_2f

    throw p1
.end method

###### Class g6.z.a (g6.z$a)
.class public final Lg6/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:J

.field public c:Ll5/w$a;

###### Class g6.z.b (g6.z$b)
.class public final Lg6/z$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/Format;

.field public final b:Lcom/google/android/exoplayer2/drm/e$b;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/drm/e$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/z$b;->a:Lcom/google/android/exoplayer2/Format;

    iput-object p2, p0, Lg6/z$b;->b:Lcom/google/android/exoplayer2/drm/e$b;

    return-void
.end method

###### Class g6.z.c (g6.z$c)
.class public interface abstract Lg6/z$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract r()V
.end method

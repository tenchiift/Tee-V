###### Class com.google.android.exoplayer2.source.smoothstreaming.c (com.google.android.exoplayer2.source.smoothstreaming.c)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/c;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Lg6/b0$a;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/smoothstreaming/b$a;

.field public final b:Lc7/c0;

.field public final c:Lc7/y;

.field public final d:Lcom/google/android/exoplayer2/drm/e;

.field public final e:Lcom/google/android/exoplayer2/drm/d$a;

.field public final f:Lc7/w;

.field public final g:Lg6/u$a;

.field public final h:Lc7/m;

.field public final i:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public final j:La1/h;

.field public k:Lg6/o$a;

.field public l:Lq6/a;

.field public m:[Li6/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Li6/h<",
            "Lcom/google/android/exoplayer2/source/smoothstreaming/b;",
            ">;"
        }
    .end annotation
.end field

.field public n:Lcom/google/android/exoplayer2/ui/b;


# direct methods
.method public constructor <init>(Lq6/a;Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;Lc7/c0;La1/h;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lc7/y;Lc7/m;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->l:Lq6/a;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->a:Lcom/google/android/exoplayer2/source/smoothstreaming/b$a;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->b:Lc7/c0;

    iput-object p9, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->c:Lc7/y;

    iput-object p5, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->d:Lcom/google/android/exoplayer2/drm/e;

    iput-object p6, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->e:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p7, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->f:Lc7/w;

    iput-object p8, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->g:Lg6/u$a;

    iput-object p10, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->h:Lc7/m;

    iput-object p4, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->j:La1/h;

    iget-object p2, p1, Lq6/a;->f:[Lq6/a$b;

    array-length p2, p2

    new-array p2, p2, [Lcom/google/android/exoplayer2/source/TrackGroup;

    const/4 p3, 0x0

    const/4 p6, 0x0

    :goto_1e
    iget-object p7, p1, Lq6/a;->f:[Lq6/a$b;

    array-length p8, p7

    if-ge p6, p8, :cond_4e

    aget-object p7, p7, p6

    iget-object p7, p7, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    array-length p8, p7

    new-array p8, p8, [Lcom/google/android/exoplayer2/Format;

    const/4 p9, 0x0

    :goto_2b
    array-length p10, p7

    if-ge p9, p10, :cond_44

    aget-object p10, p7, p9

    invoke-interface {p5, p10}, Lcom/google/android/exoplayer2/drm/e;->c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p10}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object p10

    iput-object v0, p10, Lcom/google/android/exoplayer2/Format$b;->D:Ljava/lang/Class;

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, p10}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aput-object v0, p8, p9

    add-int/lit8 p9, p9, 0x1

    goto :goto_2b

    :cond_44
    new-instance p7, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {p7, p8}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object p7, p2, p6

    add-int/lit8 p6, p6, 0x1

    goto :goto_1e

    :cond_4e
    new-instance p1, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {p1, p2}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->i:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    new-array p1, p3, [Li6/h;

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {p2, p1}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    return-void
.end method


# virtual methods
.method public final a(Lg6/b0;)V
    .registers 2

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->k:Lg6/o$a;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final c(J)J
    .registers 7

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-virtual {v3, p1, p2}, Li6/h;->A(J)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    return-wide p1
.end method

.method public final f(JLc5/m1;)J
    .registers 10

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_17

    aget-object v3, v0, v2

    iget v4, v3, Li6/h;->a:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_14

    iget-object v0, v3, Li6/h;->e:Li6/i;

    invoke-interface {v0, p1, p2, p3}, Li6/i;->f(JLc5/m1;)J

    move-result-wide p1

    return-wide p1

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_17
    return-wide p1
.end method

.method public final g()J
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final h(Lg6/o$a;J)V
    .registers 4

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->k:Lg6/o$a;

    invoke-interface {p1, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void
.end method

.method public final i()J
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->i()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->isLoading()Z

    move-result v0

    return v0
.end method

.method public final k()J
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 23

    move-object/from16 v5, p0

    move-object/from16 v13, p1

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_b
    array-length v0, v13

    if-ge v15, v0, :cond_72

    aget-object v0, p3, v15

    if-eqz v0, :cond_2e

    check-cast v0, Li6/h;

    aget-object v1, v13, v15

    if-eqz v1, :cond_28

    aget-boolean v2, p2, v15

    if-nez v2, :cond_1d

    goto :goto_28

    :cond_1d
    iget-object v2, v0, Li6/h;->e:Li6/i;

    check-cast v2, Lcom/google/android/exoplayer2/source/smoothstreaming/b;

    invoke-interface {v2, v1}, Lcom/google/android/exoplayer2/source/smoothstreaming/b;->b(Lcom/google/android/exoplayer2/trackselection/b;)V

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_28
    :goto_28
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Li6/h;->z(Lcom/google/android/exoplayer2/source/dash/b;)V

    aput-object v1, p3, v15

    :cond_2e
    :goto_2e
    aget-object v0, p3, v15

    if-nez v0, :cond_6f

    aget-object v10, v13, v15

    if-eqz v10, :cond_6f

    iget-object v0, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->i:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-interface {v10}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v9

    iget-object v8, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->l:Lq6/a;

    iget-object v11, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->b:Lc7/c0;

    iget-object v6, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->a:Lcom/google/android/exoplayer2/source/smoothstreaming/b$a;

    iget-object v7, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->c:Lc7/y;

    invoke-interface/range {v6 .. v11}, Lcom/google/android/exoplayer2/source/smoothstreaming/b$a;->a(Lc7/y;Lq6/a;ILcom/google/android/exoplayer2/trackselection/b;Lc7/c0;)Lcom/google/android/exoplayer2/source/smoothstreaming/a;

    move-result-object v4

    new-instance v0, Li6/h;

    iget-object v1, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->l:Lq6/a;

    iget-object v1, v1, Lq6/a;->f:[Lq6/a$b;

    aget-object v1, v1, v9

    iget v1, v1, Lq6/a$b;->a:I

    iget-object v11, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->f:Lc7/w;

    iget-object v12, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->g:Lg6/u$a;

    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v6, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->h:Lc7/m;

    iget-object v9, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->d:Lcom/google/android/exoplayer2/drm/e;

    iget-object v10, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->e:Lcom/google/android/exoplayer2/drm/d$a;

    move-wide/from16 v7, p5

    invoke-direct/range {v0 .. v12}, Li6/h;-><init>(I[I[Lcom/google/android/exoplayer2/Format;Li6/i;Lg6/b0$a;Lc7/m;JLcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;)V

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    aput-object v0, p3, v15

    const/4 v0, 0x1

    aput-boolean v0, p4, v15

    :cond_6f
    add-int/lit8 v15, v15, 0x1

    goto :goto_b

    :cond_72
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Li6/h;

    iput-object v0, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    iget-object v0, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    iget-object v1, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->j:La1/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object v1, v5, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    return-wide p5
.end method

.method public final n()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->c:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void
.end method

.method public final o(J)Z
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->o(J)Z

    move-result p1

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->i:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final s(JZ)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->m:[Li6/h;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-virtual {v3, p1, p2, p3}, Li6/h;->s(JZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public final t(J)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/c;->n:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->t(J)V

    return-void
.end method

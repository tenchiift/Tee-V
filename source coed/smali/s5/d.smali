###### Class s5.d (s5.d)
.class public final Ls5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# static fields
.field public static final I:[B

.field public static final J:Lcom/google/android/exoplayer2/Format;


# instance fields
.field public A:I

.field public B:I

.field public C:I

.field public D:Z

.field public E:Ll5/j;

.field public F:[Ll5/w;

.field public G:[Ll5/w;

.field public H:Z

.field public final a:I

.field public final b:Ls5/j;

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ls5/d$b;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ld7/x;

.field public final f:Ld7/x;

.field public final g:Ld7/x;

.field public final h:[B

.field public final i:Ld7/x;

.field public final j:Ld7/g0;

.field public final k:La6/b;

.field public final l:Ld7/x;

.field public final m:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ls5/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ls5/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Ll5/w;

.field public p:I

.field public q:I

.field public r:J

.field public s:I

.field public t:Ld7/x;

.field public u:J

.field public v:I

.field public w:J

.field public x:J

.field public y:J

.field public z:Ls5/d$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_1a

    sput-object v0, Ls5/d;->I:[B

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "application/x-emsg"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sput-object v1, Ls5/d;->J:Lcom/google/android/exoplayer2/Format;

    return-void

    :array_1a
    .array-data 1
        -0x5et
        0x39t
        0x4ft
        0x52t
        0x5at
        -0x65t
        0x4ft
        0x14t
        -0x5et
        0x44t
        0x6ct
        0x42t
        0x7ct
        0x64t
        -0x73t
        -0xct
    .end array-data
.end method

.method public constructor <init>(ILd7/g0;Ls5/j;Ljava/util/List;Lcom/google/android/exoplayer2/source/dash/d$c;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ls5/d;->a:I

    iput-object p2, p0, Ls5/d;->j:Ld7/g0;

    iput-object p3, p0, Ls5/d;->b:Ls5/j;

    invoke-static {p4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ls5/d;->c:Ljava/util/List;

    iput-object p5, p0, Ls5/d;->o:Ll5/w;

    new-instance p1, La6/b;

    invoke-direct {p1}, La6/b;-><init>()V

    iput-object p1, p0, Ls5/d;->k:La6/b;

    new-instance p1, Ld7/x;

    const/16 p2, 0x10

    invoke-direct {p1, p2}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Ls5/d;->l:Ld7/x;

    new-instance p1, Ld7/x;

    sget-object p3, Ld7/t;->a:[B

    invoke-direct {p1, p3}, Ld7/x;-><init>([B)V

    iput-object p1, p0, Ls5/d;->e:Ld7/x;

    new-instance p1, Ld7/x;

    const/4 p3, 0x5

    invoke-direct {p1, p3}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Ls5/d;->f:Ld7/x;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Ls5/d;->g:Ld7/x;

    new-array p1, p2, [B

    iput-object p1, p0, Ls5/d;->h:[B

    new-instance p2, Ld7/x;

    invoke-direct {p2, p1}, Ld7/x;-><init>([B)V

    iput-object p2, p0, Ls5/d;->i:Ld7/x;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Ls5/d;->m:Ljava/util/ArrayDeque;

    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Ls5/d;->n:Ljava/util/ArrayDeque;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ls5/d;->d:Landroid/util/SparseArray;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Ls5/d;->x:J

    iput-wide p1, p0, Ls5/d;->w:J

    iput-wide p1, p0, Ls5/d;->y:J

    sget-object p1, Ll5/j;->Z8:Ll5/j$a;

    iput-object p1, p0, Ls5/d;->E:Ll5/j;

    const/4 p1, 0x0

    new-array p2, p1, [Ll5/w;

    iput-object p2, p0, Ls5/d;->F:[Ll5/w;

    new-array p1, p1, [Ll5/w;

    iput-object p1, p0, Ls5/d;->G:[Ll5/w;

    return-void
.end method

.method public static a(Ljava/util/List;)Lcom/google/android/exoplayer2/drm/DrmInitData;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ls5/a$b;",
            ">;)",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v4, v1

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_43

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls5/a$b;

    iget v6, v5, Ls5/a;->a:I

    const v7, 0x70737368    # 3.013775E29f

    if-ne v6, v7, :cond_40

    if-nez v4, :cond_1e

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_1e
    iget-object v5, v5, Ls5/a$b;->b:Ld7/x;

    iget-object v5, v5, Ld7/x;->a:[B

    invoke-static {v5}, Ls5/g;->b([B)Ls5/g$a;

    move-result-object v6

    if-nez v6, :cond_2a

    move-object v6, v1

    goto :goto_2c

    :cond_2a
    iget-object v6, v6, Ls5/g$a;->a:Ljava/util/UUID;

    :goto_2c
    if-nez v6, :cond_36

    const-string v5, "FragmentedMp4Extractor"

    const-string v6, "Skipped pssh atom (failed to extract uuid)"

    invoke-static {v5, v6}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_40

    :cond_36
    new-instance v7, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    const-string v8, "video/mp4"

    invoke-direct {v7, v6, v1, v8, v5}, Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;-><init>(Ljava/util/UUID;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_40
    :goto_40
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_43
    if-nez v4, :cond_46

    return-object v1

    :cond_46
    new-instance p0, Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-array v0, v2, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-interface {v4, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;

    invoke-direct {p0, v1, v2, v0}, Lcom/google/android/exoplayer2/drm/DrmInitData;-><init>(Ljava/lang/String;Z[Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;)V

    return-object p0
.end method

.method public static c(Ld7/x;ILs5/l;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    add-int/lit8 p1, p1, 0x8

    invoke-virtual {p0, p1}, Ld7/x;->A(I)V

    invoke-virtual {p0}, Ld7/x;->d()I

    move-result p1

    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_5e

    and-int/lit8 p1, p1, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    invoke-virtual {p0}, Ld7/x;->t()I

    move-result v2

    if-nez v2, :cond_24

    iget-object p0, p2, Ls5/l;->m:[Z

    iget p1, p2, Ls5/l;->e:I

    invoke-static {p0, v0, p1, v0}, Ljava/util/Arrays;->fill([ZIIZ)V

    return-void

    :cond_24
    iget v3, p2, Ls5/l;->e:I

    iget-object v4, p2, Ls5/l;->o:Ld7/x;

    if-ne v2, v3, :cond_47

    iget-object v3, p2, Ls5/l;->m:[Z

    invoke-static {v3, v0, v2, p1}, Ljava/util/Arrays;->fill([ZIIZ)V

    invoke-virtual {p0}, Ld7/x;->a()I

    move-result p1

    invoke-virtual {v4, p1}, Ld7/x;->x(I)V

    iput-boolean v1, p2, Ls5/l;->l:Z

    iput-boolean v1, p2, Ls5/l;->p:Z

    iget-object p1, v4, Ld7/x;->a:[B

    iget v1, v4, Ld7/x;->c:I

    invoke-virtual {p0, v0, p1, v1}, Ld7/x;->c(I[BI)V

    invoke-virtual {v4, v0}, Ld7/x;->A(I)V

    iput-boolean v0, p2, Ls5/l;->p:Z

    return-void

    :cond_47
    const-string p0, "Senc sample count "

    const-string p1, " is different from fragment sample count"

    invoke-static {v2, p0, p1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget p1, p2, Ls5/l;->e:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0

    :cond_5e
    const-string p0, "Overriding TrackEncryptionBox parameters is unsupported."

    invoke-static {p0}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public final b(JJ)V
    .registers 8

    iget-object p1, p0, Ls5/d;->d:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    if-ge v1, p2, :cond_16

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls5/d$b;

    invoke-virtual {v2}, Ls5/d$b;->d()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_16
    iget-object p1, p0, Ls5/d;->n:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    iput v0, p0, Ls5/d;->v:I

    iput-wide p3, p0, Ls5/d;->w:J

    iget-object p1, p0, Ls5/d;->m:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->clear()V

    iput v0, p0, Ls5/d;->p:I

    iput v0, p0, Ls5/d;->s:I

    return-void
.end method

.method public final d(J)V
    .registers 56
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    :cond_2
    :goto_2
    iget-object v1, v0, Ls5/d;->m:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_794

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls5/a$a;

    iget-wide v4, v2, Ls5/a$a;->b:J

    cmp-long v2, v4, p1

    if-nez v2, :cond_794

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ls5/a$a;

    iget v2, v4, Ls5/a;->a:I

    iget-object v5, v4, Ls5/a$a;->d:Ljava/util/ArrayList;

    iget-object v6, v4, Ls5/a$a;->c:Ljava/util/ArrayList;

    const v7, 0x6d6f6f76

    iget v8, v0, Ls5/d;->a:I

    const/16 v10, 0xc

    iget-object v11, v0, Ls5/d;->b:Ls5/j;

    iget-object v15, v0, Ls5/d;->d:Landroid/util/SparseArray;

    if-ne v2, v7, :cond_18d

    if-nez v11, :cond_34

    const/4 v1, 0x1

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    if-eqz v1, :cond_185

    move v7, v8

    invoke-static {v6}, Ls5/d;->a(Ljava/util/List;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v8

    const v1, 0x6d766578

    invoke-virtual {v4, v1}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Ls5/a$a;->c:Ljava/util/ArrayList;

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    :goto_57
    if-ge v6, v5, :cond_c9

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ls5/a$b;

    iget v3, v11, Ls5/a;->a:I

    iget-object v11, v11, Ls5/a$b;->b:Ld7/x;

    const/16 v17, 0x1

    const v12, 0x74726578

    if-ne v3, v12, :cond_a2

    invoke-virtual {v11, v10}, Ld7/x;->A(I)V

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v3

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v10

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v9

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v18, v1

    new-instance v1, Ls5/c;

    invoke-direct {v1, v12, v10, v9, v11}, Ls5/c;-><init>(IIII)V

    invoke-static {v3, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ls5/c;

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_c2

    :cond_a2
    move-object/from16 v18, v1

    const v1, 0x6d656864

    if-ne v3, v1, :cond_c2

    const/16 v1, 0x8

    invoke-virtual {v11, v1}, Ld7/x;->A(I)V

    invoke-virtual {v11}, Ld7/x;->d()I

    move-result v1

    invoke-static {v1}, Ls5/a;->b(I)I

    move-result v1

    if-nez v1, :cond_bd

    invoke-virtual {v11}, Ld7/x;->r()J

    move-result-wide v9

    goto :goto_c1

    :cond_bd
    invoke-virtual {v11}, Ld7/x;->u()J

    move-result-wide v9

    :goto_c1
    move-wide v13, v9

    :cond_c2
    :goto_c2
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, v18

    const/16 v10, 0xc

    goto :goto_57

    :cond_c9
    const/16 v17, 0x1

    new-instance v5, Ll5/q;

    invoke-direct {v5}, Ll5/q;-><init>()V

    and-int/lit8 v1, v7, 0x10

    if-eqz v1, :cond_d6

    const/4 v9, 0x1

    goto :goto_d7

    :cond_d6
    const/4 v9, 0x0

    :goto_d7
    new-instance v11, Lc5/t;

    const/4 v1, 0x3

    invoke-direct {v11, v0, v1}, Lc5/t;-><init>(Ljava/lang/Object;I)V

    const/4 v10, 0x0

    move-wide v6, v13

    invoke-static/range {v4 .. v11}, Ls5/b;->e(Ls5/a$a;Ll5/q;JLcom/google/android/exoplayer2/drm/DrmInitData;ZZLp9/d;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v15}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-nez v4, :cond_139

    const/4 v4, 0x0

    :goto_ee
    if-ge v4, v3, :cond_132

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls5/m;

    iget-object v6, v5, Ls5/m;->a:Ls5/j;

    new-instance v7, Ls5/d$b;

    iget-object v8, v0, Ls5/d;->E:Ll5/j;

    iget v9, v6, Ls5/j;->b:I

    iget v10, v6, Ls5/j;->a:I

    invoke-interface {v8, v4, v9}, Ll5/j;->b(II)Ll5/w;

    move-result-object v8

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v9

    const/4 v11, 0x1

    if-ne v9, v11, :cond_113

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ls5/c;

    goto :goto_11d

    :cond_113
    invoke-virtual {v2, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Ls5/c;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_11d
    invoke-direct {v7, v8, v5, v11}, Ls5/d$b;-><init>(Ll5/w;Ls5/m;Ls5/c;)V

    invoke-virtual {v15, v10, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-wide v7, v0, Ls5/d;->x:J

    iget-wide v5, v6, Ls5/j;->e:J

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    iput-wide v5, v0, Ls5/d;->x:J

    add-int/lit8 v4, v4, 0x1

    const/16 v17, 0x1

    goto :goto_ee

    :cond_132
    iget-object v1, v0, Ls5/d;->E:Ll5/j;

    invoke-interface {v1}, Ll5/j;->e()V

    goto/16 :goto_2

    :cond_139
    invoke-virtual {v15}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ne v4, v3, :cond_141

    const/4 v4, 0x1

    goto :goto_142

    :cond_141
    const/4 v4, 0x0

    :goto_142
    invoke-static {v4}, Ld7/a;->d(Z)V

    const/4 v4, 0x0

    :goto_146
    if-ge v4, v3, :cond_2

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls5/m;

    iget-object v6, v5, Ls5/m;->a:Ls5/j;

    iget v7, v6, Ls5/j;->a:I

    invoke-virtual {v15, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ls5/d$b;

    iget v6, v6, Ls5/j;->a:I

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v8

    const/4 v11, 0x1

    if-ne v8, v11, :cond_169

    const/4 v9, 0x0

    invoke-virtual {v2, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ls5/c;

    goto :goto_172

    :cond_169
    invoke-virtual {v2, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ls5/c;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_172
    iput-object v5, v7, Ls5/d$b;->d:Ls5/m;

    iput-object v6, v7, Ls5/d$b;->e:Ls5/c;

    iget-object v6, v7, Ls5/d$b;->a:Ll5/w;

    iget-object v5, v5, Ls5/m;->a:Ls5/j;

    iget-object v5, v5, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v6, v5}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    invoke-virtual {v7}, Ls5/d$b;->d()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_146

    :cond_185
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Unexpected moov box."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_18d
    move v7, v8

    const v3, 0x6d6f6f66

    if-ne v2, v3, :cond_781

    if-eqz v11, :cond_197

    const/4 v11, 0x1

    goto :goto_198

    :cond_197
    const/4 v11, 0x0

    :goto_198
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v9, 0x0

    :goto_19d
    if-ge v9, v1, :cond_6ee

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/a$a;

    iget v4, v3, Ls5/a;->a:I

    const v8, 0x74726166

    if-ne v4, v8, :cond_6ce

    const v4, 0x74666864

    invoke-virtual {v3, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    iget-object v8, v3, Ls5/a$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v4, Ls5/a$b;->b:Ld7/x;

    const/16 v10, 0x8

    invoke-virtual {v4, v10}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v10

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v12

    if-eqz v11, :cond_1d6

    const/4 v13, 0x0

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v15, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    :goto_1d3
    check-cast v12, Ls5/d$b;

    goto :goto_1e0

    :cond_1d6
    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v15, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    goto :goto_1d3

    :goto_1e0
    if-nez v12, :cond_1e8

    move/from16 v22, v1

    move-object/from16 v20, v3

    const/4 v12, 0x0

    goto :goto_23b

    :cond_1e8
    iget-object v13, v12, Ls5/d$b;->b:Ls5/l;

    and-int/lit8 v14, v10, 0x1

    move-object/from16 v20, v3

    if-eqz v14, :cond_1f8

    invoke-virtual {v4}, Ld7/x;->u()J

    move-result-wide v2

    iput-wide v2, v13, Ls5/l;->b:J

    iput-wide v2, v13, Ls5/l;->c:J

    :cond_1f8
    iget-object v2, v12, Ls5/d$b;->e:Ls5/c;

    and-int/lit8 v3, v10, 0x2

    if-eqz v3, :cond_207

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v3

    const/16 v17, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_209

    :cond_207
    iget v3, v2, Ls5/c;->a:I

    :goto_209
    and-int/lit8 v21, v10, 0x8

    if-eqz v21, :cond_214

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v21

    move/from16 v14, v21

    goto :goto_216

    :cond_214
    iget v14, v2, Ls5/c;->b:I

    :goto_216
    and-int/lit8 v22, v10, 0x10

    if-eqz v22, :cond_225

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v22

    move/from16 v52, v22

    move/from16 v22, v1

    move/from16 v1, v52

    goto :goto_229

    :cond_225
    move/from16 v22, v1

    iget v1, v2, Ls5/c;->c:I

    :goto_229
    and-int/lit8 v10, v10, 0x20

    if-eqz v10, :cond_232

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v2

    goto :goto_234

    :cond_232
    iget v2, v2, Ls5/c;->d:I

    :goto_234
    new-instance v4, Ls5/c;

    invoke-direct {v4, v3, v14, v1, v2}, Ls5/c;-><init>(IIII)V

    iput-object v4, v13, Ls5/l;->a:Ls5/c;

    :goto_23b
    if-nez v12, :cond_24c

    move-object/from16 v20, v5

    move-object/from16 v48, v6

    move/from16 v49, v7

    move/from16 v43, v9

    const/16 v7, 0xc

    const/4 v10, 0x1

    :cond_248
    const/16 v13, 0x8

    goto/16 :goto_6e2

    :cond_24c
    iget-object v1, v12, Ls5/d$b;->b:Ls5/l;

    iget-wide v2, v1, Ls5/l;->q:J

    iget-boolean v4, v1, Ls5/l;->r:Z

    invoke-virtual {v12}, Ls5/d$b;->d()V

    const/4 v10, 0x1

    iput-boolean v10, v12, Ls5/d$b;->l:Z

    const v13, 0x74666474

    move-object/from16 v14, v20

    invoke-virtual {v14, v13}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v13

    if-eqz v13, :cond_286

    and-int/lit8 v17, v7, 0x2

    if-nez v17, :cond_286

    iget-object v2, v13, Ls5/a$b;->b:Ld7/x;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v3

    invoke-static {v3}, Ls5/a;->b(I)I

    move-result v3

    if-ne v3, v10, :cond_27d

    invoke-virtual {v2}, Ld7/x;->u()J

    move-result-wide v2

    goto :goto_281

    :cond_27d
    invoke-virtual {v2}, Ld7/x;->r()J

    move-result-wide v2

    :goto_281
    iput-wide v2, v1, Ls5/l;->q:J

    iput-boolean v10, v1, Ls5/l;->r:Z

    goto :goto_28a

    :cond_286
    iput-wide v2, v1, Ls5/l;->q:J

    iput-boolean v4, v1, Ls5/l;->r:Z

    :goto_28a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v10, 0x0

    :goto_291
    const v13, 0x7472756e

    if-ge v3, v2, :cond_2bb

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v20

    move/from16 v23, v3

    move-object/from16 v3, v20

    check-cast v3, Ls5/a$b;

    move-object/from16 v20, v5

    iget v5, v3, Ls5/a;->a:I

    if-ne v5, v13, :cond_2b6

    iget-object v3, v3, Ls5/a$b;->b:Ld7/x;

    const/16 v5, 0xc

    invoke-virtual {v3, v5}, Ld7/x;->A(I)V

    invoke-virtual {v3}, Ld7/x;->t()I

    move-result v3

    if-lez v3, :cond_2b6

    add-int/2addr v10, v3

    add-int/lit8 v4, v4, 0x1

    :cond_2b6
    add-int/lit8 v3, v23, 0x1

    move-object/from16 v5, v20

    goto :goto_291

    :cond_2bb
    move-object/from16 v20, v5

    const/4 v3, 0x0

    iput v3, v12, Ls5/d$b;->h:I

    iput v3, v12, Ls5/d$b;->g:I

    iput v3, v12, Ls5/d$b;->f:I

    iput v4, v1, Ls5/l;->d:I

    iput v10, v1, Ls5/l;->e:I

    iget-object v3, v1, Ls5/l;->g:[I

    array-length v3, v3

    if-ge v3, v4, :cond_2d5

    new-array v3, v4, [J

    iput-object v3, v1, Ls5/l;->f:[J

    new-array v3, v4, [I

    iput-object v3, v1, Ls5/l;->g:[I

    :cond_2d5
    iget-object v3, v1, Ls5/l;->h:[I

    array-length v3, v3

    if-ge v3, v10, :cond_2f2

    mul-int/lit8 v10, v10, 0x7d

    div-int/lit8 v10, v10, 0x64

    new-array v3, v10, [I

    iput-object v3, v1, Ls5/l;->h:[I

    new-array v3, v10, [I

    iput-object v3, v1, Ls5/l;->i:[I

    new-array v3, v10, [J

    iput-object v3, v1, Ls5/l;->j:[J

    new-array v3, v10, [Z

    iput-object v3, v1, Ls5/l;->k:[Z

    new-array v3, v10, [Z

    iput-object v3, v1, Ls5/l;->m:[Z

    :cond_2f2
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_2f5
    const-wide/16 v23, 0x0

    const/16 v25, 0x10

    if-ge v3, v2, :cond_4b4

    invoke-virtual {v8, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    move-object/from16 v10, v26

    check-cast v10, Ls5/a$b;

    move/from16 v26, v2

    iget v2, v10, Ls5/a;->a:I

    if-ne v2, v13, :cond_497

    add-int/lit8 v2, v4, 0x1

    iget-object v10, v10, Ls5/a$b;->b:Ld7/x;

    const/16 v13, 0x8

    invoke-virtual {v10, v13}, Ld7/x;->A(I)V

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v13

    move/from16 v29, v2

    iget-object v2, v12, Ls5/d$b;->d:Ls5/m;

    iget-object v2, v2, Ls5/m;->a:Ls5/j;

    move/from16 v30, v3

    iget-object v3, v1, Ls5/l;->a:Ls5/c;

    sget v31, Ld7/j0;->a:I

    move/from16 v31, v4

    iget-object v4, v1, Ls5/l;->g:[I

    invoke-virtual {v10}, Ld7/x;->t()I

    move-result v32

    aput v32, v4, v31

    iget-object v4, v1, Ls5/l;->f:[J

    move-object/from16 v33, v4

    move/from16 v32, v5

    iget-wide v4, v1, Ls5/l;->b:J

    aput-wide v4, v33, v31

    and-int/lit8 v34, v13, 0x1

    if-eqz v34, :cond_345

    move-wide/from16 v34, v4

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v4

    int-to-long v4, v4

    add-long v4, v34, v4

    aput-wide v4, v33, v31

    :cond_345
    and-int/lit8 v4, v13, 0x4

    if-eqz v4, :cond_34b

    const/4 v4, 0x1

    goto :goto_34c

    :cond_34b
    const/4 v4, 0x0

    :goto_34c
    iget v5, v3, Ls5/c;->d:I

    if-eqz v4, :cond_354

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v5

    :cond_354
    move/from16 v33, v4

    and-int/lit16 v4, v13, 0x100

    if-eqz v4, :cond_35c

    const/4 v4, 0x1

    goto :goto_35d

    :cond_35c
    const/4 v4, 0x0

    :goto_35d
    move/from16 v34, v4

    and-int/lit16 v4, v13, 0x200

    if-eqz v4, :cond_365

    const/4 v4, 0x1

    goto :goto_366

    :cond_365
    const/4 v4, 0x0

    :goto_366
    move/from16 v35, v4

    and-int/lit16 v4, v13, 0x400

    if-eqz v4, :cond_36e

    const/4 v4, 0x1

    goto :goto_36f

    :cond_36e
    const/4 v4, 0x0

    :goto_36f
    and-int/lit16 v13, v13, 0x800

    if-eqz v13, :cond_377

    const/4 v13, 0x1

    :goto_374
    move/from16 v36, v4

    goto :goto_379

    :cond_377
    const/4 v13, 0x0

    goto :goto_374

    :goto_379
    iget-object v4, v2, Ls5/j;->h:[J

    move/from16 v37, v5

    if-eqz v4, :cond_39c

    array-length v5, v4

    move-object/from16 v38, v4

    const/4 v4, 0x1

    if-ne v5, v4, :cond_39c

    const/16 v16, 0x0

    aget-wide v4, v38, v16

    cmp-long v38, v4, v23

    if-nez v38, :cond_39c

    iget-object v4, v2, Ls5/j;->i:[J

    aget-wide v38, v4, v16

    const-wide/32 v40, 0xf4240

    iget-wide v4, v2, Ls5/j;->c:J

    move-wide/from16 v42, v4

    invoke-static/range {v38 .. v43}, Ld7/j0;->K(JJJ)J

    move-result-wide v23

    :cond_39c
    iget-object v4, v1, Ls5/l;->h:[I

    iget-object v5, v1, Ls5/l;->i:[I

    move-object/from16 v38, v4

    iget-object v4, v1, Ls5/l;->j:[J

    move-object/from16 v39, v4

    iget-object v4, v1, Ls5/l;->k:[Z

    move-object/from16 v40, v4

    iget v4, v2, Ls5/j;->b:I

    move-object/from16 v41, v5

    const/4 v5, 0x2

    if-ne v4, v5, :cond_3b7

    and-int/lit8 v4, v7, 0x1

    if-eqz v4, :cond_3b7

    const/4 v4, 0x1

    goto :goto_3b8

    :cond_3b7
    const/4 v4, 0x0

    :goto_3b8
    iget-object v5, v1, Ls5/l;->g:[I

    aget v5, v5, v31

    add-int v5, v32, v5

    move-object/from16 v48, v6

    move/from16 v49, v7

    iget-wide v6, v2, Ls5/j;->c:J

    move-wide/from16 v46, v6

    iget-wide v6, v1, Ls5/l;->q:J

    move-wide/from16 v42, v6

    move/from16 v2, v32

    :goto_3cc
    if-ge v2, v5, :cond_48b

    if-eqz v34, :cond_3d5

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v6

    goto :goto_3d7

    :cond_3d5
    iget v6, v3, Ls5/c;->b:I

    :goto_3d7
    const-string v7, "Unexpected negative value: "

    if-ltz v6, :cond_479

    if-eqz v35, :cond_3e8

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v27

    move/from16 v52, v27

    move/from16 v27, v2

    move/from16 v2, v52

    goto :goto_3ec

    :cond_3e8
    move/from16 v27, v2

    iget v2, v3, Ls5/c;->c:I

    :goto_3ec
    if-ltz v2, :cond_467

    if-eqz v36, :cond_3f5

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v7

    goto :goto_3fe

    :cond_3f5
    if-nez v27, :cond_3fc

    if-eqz v33, :cond_3fc

    move/from16 v7, v37

    goto :goto_3fe

    :cond_3fc
    iget v7, v3, Ls5/c;->d:I

    :goto_3fe
    if-eqz v13, :cond_414

    move-object/from16 v50, v3

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v3

    move/from16 v51, v4

    int-to-long v3, v3

    const-wide/32 v31, 0xf4240

    mul-long v3, v3, v31

    div-long v3, v3, v46

    long-to-int v4, v3

    aput v4, v41, v27

    goto :goto_41c

    :cond_414
    move-object/from16 v50, v3

    move/from16 v51, v4

    const/16 v16, 0x0

    aput v16, v41, v27

    :goto_41c
    const-wide/32 v44, 0xf4240

    invoke-static/range {v42 .. v47}, Ld7/j0;->K(JJJ)J

    move-result-wide v3

    move-wide/from16 v31, v3

    move-wide/from16 v3, v42

    sub-long v31, v31, v23

    aput-wide v31, v39, v27

    move/from16 v42, v5

    iget-boolean v5, v1, Ls5/l;->r:Z

    if-nez v5, :cond_43e

    iget-object v5, v12, Ls5/d$b;->d:Ls5/m;

    move/from16 v43, v9

    move-object/from16 v44, v10

    iget-wide v9, v5, Ls5/m;->h:J

    add-long v31, v31, v9

    aput-wide v31, v39, v27

    goto :goto_442

    :cond_43e
    move/from16 v43, v9

    move-object/from16 v44, v10

    :goto_442
    aput v2, v38, v27

    shr-int/lit8 v2, v7, 0x10

    const/16 v17, 0x1

    and-int/lit8 v2, v2, 0x1

    if-nez v2, :cond_452

    if-eqz v51, :cond_450

    if-nez v27, :cond_452

    :cond_450
    const/4 v2, 0x1

    goto :goto_453

    :cond_452
    const/4 v2, 0x0

    :goto_453
    aput-boolean v2, v40, v27

    int-to-long v5, v6

    add-long/2addr v3, v5

    add-int/lit8 v2, v27, 0x1

    move/from16 v5, v42

    move/from16 v9, v43

    move-object/from16 v10, v44

    move-wide/from16 v42, v3

    move-object/from16 v3, v50

    move/from16 v4, v51

    goto/16 :goto_3cc

    :cond_467
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-static {v14, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_479
    const/4 v14, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_48b
    move-object v2, v14

    move-wide/from16 v3, v42

    move/from16 v42, v5

    move/from16 v43, v9

    iput-wide v3, v1, Ls5/l;->q:J

    move/from16 v4, v29

    goto :goto_4a4

    :cond_497
    move/from16 v30, v3

    move/from16 v31, v4

    move/from16 v32, v5

    move-object/from16 v48, v6

    move/from16 v49, v7

    move/from16 v43, v9

    move-object v2, v14

    :goto_4a4
    add-int/lit8 v3, v30, 0x1

    move-object v14, v2

    move/from16 v2, v26

    move/from16 v9, v43

    move-object/from16 v6, v48

    move/from16 v7, v49

    const v13, 0x7472756e

    goto/16 :goto_2f5

    :cond_4b4
    move-object/from16 v48, v6

    move/from16 v49, v7

    move/from16 v43, v9

    move-object v2, v14

    iget-object v3, v12, Ls5/d$b;->d:Ls5/m;

    iget-object v3, v3, Ls5/m;->a:Ls5/j;

    iget-object v4, v1, Ls5/l;->a:Ls5/c;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v4, v4, Ls5/c;->a:I

    iget-object v3, v3, Ls5/j;->k:[Ls5/k;

    if-nez v3, :cond_4cc

    const/4 v3, 0x0

    goto :goto_4ce

    :cond_4cc
    aget-object v3, v3, v4

    :goto_4ce
    const v4, 0x7361697a

    invoke-virtual {v2, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    if-eqz v4, :cond_54b

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v4, Ls5/a$b;->b:Ld7/x;

    iget v5, v3, Ls5/k;->d:I

    const/16 v13, 0x8

    invoke-virtual {v4, v13}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v6

    const/4 v10, 0x1

    and-int/2addr v6, v10

    if-ne v6, v10, :cond_4ee

    invoke-virtual {v4, v13}, Ld7/x;->B(I)V

    :cond_4ee
    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v6

    invoke-virtual {v4}, Ld7/x;->t()I

    move-result v7

    iget v9, v1, Ls5/l;->e:I

    if-gt v7, v9, :cond_534

    if-nez v6, :cond_513

    iget-object v6, v1, Ls5/l;->m:[Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_500
    if-ge v9, v7, :cond_511

    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v12

    add-int/2addr v10, v12

    if-le v12, v5, :cond_50b

    const/4 v12, 0x1

    goto :goto_50c

    :cond_50b
    const/4 v12, 0x0

    :goto_50c
    aput-boolean v12, v6, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_500

    :cond_511
    const/4 v9, 0x0

    goto :goto_520

    :cond_513
    if-le v6, v5, :cond_517

    const/4 v4, 0x1

    goto :goto_518

    :cond_517
    const/4 v4, 0x0

    :goto_518
    mul-int v10, v6, v7

    iget-object v5, v1, Ls5/l;->m:[Z

    const/4 v9, 0x0

    invoke-static {v5, v9, v7, v4}, Ljava/util/Arrays;->fill([ZIIZ)V

    :goto_520
    iget-object v4, v1, Ls5/l;->m:[Z

    iget v5, v1, Ls5/l;->e:I

    invoke-static {v4, v7, v5, v9}, Ljava/util/Arrays;->fill([ZIIZ)V

    if-lez v10, :cond_54b

    iget-object v4, v1, Ls5/l;->o:Ld7/x;

    invoke-virtual {v4, v10}, Ld7/x;->x(I)V

    const/4 v10, 0x1

    iput-boolean v10, v1, Ls5/l;->l:Z

    iput-boolean v10, v1, Ls5/l;->p:Z

    goto :goto_54b

    :cond_534
    const-string v2, "Saiz sample count "

    const-string v3, " is greater than fragment sample count"

    invoke-static {v7, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v1, v1, Ls5/l;->e:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-static {v14, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_54b
    :goto_54b
    const v4, 0x7361696f

    invoke-virtual {v2, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    if-eqz v4, :cond_581

    iget-object v4, v4, Ls5/a$b;->b:Ld7/x;

    const/16 v13, 0x8

    invoke-virtual {v4, v13}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v5

    and-int/lit8 v6, v5, 0x1

    const/4 v10, 0x1

    if-ne v6, v10, :cond_567

    invoke-virtual {v4, v13}, Ld7/x;->B(I)V

    :cond_567
    invoke-virtual {v4}, Ld7/x;->t()I

    move-result v6

    if-ne v6, v10, :cond_583

    invoke-static {v5}, Ls5/a;->b(I)I

    move-result v5

    iget-wide v6, v1, Ls5/l;->c:J

    if-nez v5, :cond_57a

    invoke-virtual {v4}, Ld7/x;->r()J

    move-result-wide v4

    goto :goto_57e

    :cond_57a
    invoke-virtual {v4}, Ld7/x;->u()J

    move-result-wide v4

    :goto_57e
    add-long/2addr v6, v4

    iput-wide v6, v1, Ls5/l;->c:J

    :cond_581
    const/4 v14, 0x0

    goto :goto_597

    :cond_583
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected saio entry count: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v14, 0x0

    invoke-static {v14, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :goto_597
    const v4, 0x73656e63

    invoke-virtual {v2, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v2

    if-eqz v2, :cond_5a6

    iget-object v2, v2, Ls5/a$b;->b:Ld7/x;

    const/4 v9, 0x0

    invoke-static {v2, v9, v1}, Ls5/d;->c(Ld7/x;ILs5/l;)V

    :cond_5a6
    if-eqz v3, :cond_5ad

    iget-object v2, v3, Ls5/k;->b:Ljava/lang/String;

    move-object/from16 v30, v2

    goto :goto_5af

    :cond_5ad
    move-object/from16 v30, v14

    :goto_5af
    move-object v3, v14

    move-object v4, v3

    const/4 v2, 0x0

    :goto_5b2
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_5eb

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls5/a$b;

    iget-object v6, v5, Ls5/a$b;->b:Ld7/x;

    iget v5, v5, Ls5/a;->a:I

    const v7, 0x73626770

    const v9, 0x73656967

    if-ne v5, v7, :cond_5d7

    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v5

    if-ne v5, v9, :cond_5e8

    move-object v3, v6

    goto :goto_5e8

    :cond_5d7
    const/16 v7, 0xc

    const v10, 0x73677064

    if-ne v5, v10, :cond_5e8

    invoke-virtual {v6, v7}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v5

    if-ne v5, v9, :cond_5e8

    move-object v4, v6

    :cond_5e8
    :goto_5e8
    add-int/lit8 v2, v2, 0x1

    goto :goto_5b2

    :cond_5eb
    const/16 v7, 0xc

    if-eqz v3, :cond_5f1

    if-nez v4, :cond_5f4

    :cond_5f1
    :goto_5f1
    const/4 v10, 0x1

    goto/16 :goto_697

    :cond_5f4
    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Ld7/x;->A(I)V

    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v2

    invoke-static {v2}, Ls5/a;->b(I)I

    move-result v2

    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Ld7/x;->B(I)V

    const/4 v10, 0x1

    if-ne v2, v10, :cond_60b

    invoke-virtual {v3, v5}, Ld7/x;->B(I)V

    :cond_60b
    invoke-virtual {v3}, Ld7/x;->d()I

    move-result v2

    if-ne v2, v10, :cond_690

    invoke-virtual {v4, v13}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v2

    invoke-static {v2}, Ls5/a;->b(I)I

    move-result v2

    invoke-virtual {v4, v5}, Ld7/x;->B(I)V

    if-ne v2, v10, :cond_631

    invoke-virtual {v4}, Ld7/x;->r()J

    move-result-wide v2

    cmp-long v6, v2, v23

    if-eqz v6, :cond_62a

    goto :goto_637

    :cond_62a
    const-string v1, "Variable length description in sgpd found (unsupported)"

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_631
    const/4 v3, 0x2

    if-lt v2, v3, :cond_637

    invoke-virtual {v4, v5}, Ld7/x;->B(I)V

    :cond_637
    :goto_637
    invoke-virtual {v4}, Ld7/x;->r()J

    move-result-wide v2

    const-wide/16 v9, 0x1

    cmp-long v6, v2, v9

    if-nez v6, :cond_689

    const/4 v10, 0x1

    invoke-virtual {v4, v10}, Ld7/x;->B(I)V

    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v2

    and-int/lit16 v3, v2, 0xf0

    shr-int/lit8 v33, v3, 0x4

    and-int/lit8 v34, v2, 0xf

    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v2

    if-ne v2, v10, :cond_658

    const/16 v29, 0x1

    goto :goto_65a

    :cond_658
    const/16 v29, 0x0

    :goto_65a
    if-nez v29, :cond_65d

    goto :goto_5f1

    :cond_65d
    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v31

    const/16 v2, 0x10

    new-array v3, v2, [B

    const/4 v9, 0x0

    invoke-virtual {v4, v9, v3, v2}, Ld7/x;->c(I[BI)V

    if-nez v31, :cond_678

    invoke-virtual {v4}, Ld7/x;->q()I

    move-result v2

    new-array v5, v2, [B

    invoke-virtual {v4, v9, v5, v2}, Ld7/x;->c(I[BI)V

    move-object/from16 v35, v5

    :goto_676
    const/4 v10, 0x1

    goto :goto_67b

    :cond_678
    move-object/from16 v35, v14

    goto :goto_676

    :goto_67b
    iput-boolean v10, v1, Ls5/l;->l:Z

    new-instance v28, Ls5/k;

    move-object/from16 v32, v3

    invoke-direct/range {v28 .. v35}, Ls5/k;-><init>(ZLjava/lang/String;I[BII[B)V

    move-object/from16 v2, v28

    iput-object v2, v1, Ls5/l;->n:Ls5/k;

    goto :goto_697

    :cond_689
    const-string v1, "Entry count in sgpd != 1 (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_690
    const-string v1, "Entry count in sbgp != 1 (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :goto_697
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v9, 0x0

    :goto_69c
    if-ge v9, v2, :cond_248

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/a$b;

    iget v4, v3, Ls5/a;->a:I

    const v5, 0x75756964

    if-ne v4, v5, :cond_6c7

    iget-object v3, v3, Ls5/a$b;->b:Ld7/x;

    const/16 v13, 0x8

    invoke-virtual {v3, v13}, Ld7/x;->A(I)V

    iget-object v4, v0, Ls5/d;->h:[B

    const/4 v5, 0x0

    const/16 v6, 0x10

    invoke-virtual {v3, v5, v4, v6}, Ld7/x;->c(I[BI)V

    sget-object v5, Ls5/d;->I:[B

    invoke-static {v4, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_6c3

    goto :goto_6cb

    :cond_6c3
    invoke-static {v3, v6, v1}, Ls5/d;->c(Ld7/x;ILs5/l;)V

    goto :goto_6cb

    :cond_6c7
    const/16 v6, 0x10

    const/16 v13, 0x8

    :goto_6cb
    add-int/lit8 v9, v9, 0x1

    goto :goto_69c

    :cond_6ce
    move/from16 v22, v1

    move-object/from16 v20, v5

    move-object/from16 v48, v6

    move/from16 v49, v7

    move/from16 v43, v9

    const/16 v7, 0xc

    const/4 v10, 0x1

    const/16 v13, 0x8

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    :goto_6e2
    add-int/lit8 v9, v43, 0x1

    move-object/from16 v5, v20

    move/from16 v1, v22

    move-object/from16 v6, v48

    move/from16 v7, v49

    goto/16 :goto_19d

    :cond_6ee
    move-object/from16 v48, v6

    const/4 v14, 0x0

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    invoke-static/range {v48 .. v48}, Ls5/d;->a(Ljava/util/List;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v1

    if-eqz v1, :cond_742

    invoke-virtual {v15}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v9, 0x0

    :goto_701
    if-ge v9, v2, :cond_742

    invoke-virtual {v15, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/d$b;

    iget-object v4, v3, Ls5/d$b;->d:Ls5/m;

    iget-object v4, v4, Ls5/m;->a:Ls5/j;

    iget-object v5, v3, Ls5/d$b;->b:Ls5/l;

    iget-object v5, v5, Ls5/l;->a:Ls5/c;

    sget v6, Ld7/j0;->a:I

    iget v5, v5, Ls5/c;->a:I

    iget-object v4, v4, Ls5/j;->k:[Ls5/k;

    if-nez v4, :cond_71b

    move-object v4, v14

    goto :goto_71f

    :cond_71b
    aget-object v21, v4, v5

    move-object/from16 v4, v21

    :goto_71f
    if-eqz v4, :cond_724

    iget-object v4, v4, Ls5/k;->b:Ljava/lang/String;

    goto :goto_725

    :cond_724
    move-object v4, v14

    :goto_725
    invoke-virtual {v1, v4}, Lcom/google/android/exoplayer2/drm/DrmInitData;->a(Ljava/lang/String;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v4

    iget-object v5, v3, Ls5/d$b;->d:Ls5/m;

    iget-object v5, v5, Ls5/m;->a:Ls5/j;

    iget-object v5, v5, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v5}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v5

    iput-object v4, v5, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v3, v3, Ls5/d$b;->a:Ll5/w;

    invoke-interface {v3, v4}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_701

    :cond_742
    iget-wide v1, v0, Ls5/d;->w:J

    cmp-long v3, v1, v18

    if-eqz v3, :cond_2

    invoke-virtual {v15}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_74d
    if-ge v3, v1, :cond_77b

    invoke-virtual {v15, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls5/d$b;

    iget-wide v4, v0, Ls5/d;->w:J

    iget-object v6, v2, Ls5/d$b;->b:Ls5/l;

    iget v7, v2, Ls5/d$b;->f:I

    :goto_75b
    iget v8, v6, Ls5/l;->e:I

    if-ge v7, v8, :cond_778

    iget-object v8, v6, Ls5/l;->j:[J

    aget-wide v9, v8, v7

    iget-object v8, v6, Ls5/l;->i:[I

    aget v8, v8, v7

    int-to-long v11, v8

    add-long/2addr v9, v11

    cmp-long v8, v9, v4

    if-gez v8, :cond_778

    iget-object v8, v6, Ls5/l;->k:[Z

    aget-boolean v8, v8, v7

    if-eqz v8, :cond_775

    iput v7, v2, Ls5/d$b;->i:I

    :cond_775
    add-int/lit8 v7, v7, 0x1

    goto :goto_75b

    :cond_778
    add-int/lit8 v3, v3, 0x1

    goto :goto_74d

    :cond_77b
    move-wide/from16 v2, v18

    iput-wide v2, v0, Ls5/d;->w:J

    goto/16 :goto_2

    :cond_781
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls5/a$a;

    iget-object v1, v1, Ls5/a$a;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_794
    const/4 v9, 0x0

    iput v9, v0, Ls5/d;->p:I

    iput v9, v0, Ls5/d;->s:I

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 14

    iput-object p1, p0, Ls5/d;->E:Ll5/j;

    const/4 v0, 0x0

    iput v0, p0, Ls5/d;->p:I

    iput v0, p0, Ls5/d;->s:I

    const/4 v1, 0x2

    new-array v1, v1, [Ll5/w;

    iput-object v1, p0, Ls5/d;->F:[Ll5/w;

    iget-object v2, p0, Ls5/d;->o:Ll5/w;

    if-eqz v2, :cond_14

    aput-object v2, v1, v0

    const/4 v2, 0x1

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    iget v3, p0, Ls5/d;->a:I

    and-int/lit8 v3, v3, 0x4

    const/16 v4, 0x64

    if-eqz v3, :cond_29

    add-int/lit8 v3, v2, 0x1

    const/4 v5, 0x5

    invoke-interface {p1, v4, v5}, Ll5/j;->b(II)Ll5/w;

    move-result-object v4

    aput-object v4, v1, v2

    const/16 v4, 0x65

    move v2, v3

    :cond_29
    iget-object v1, p0, Ls5/d;->F:[Ll5/w;

    invoke-static {v2, v1}, Ld7/j0;->G(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ll5/w;

    iput-object v1, p0, Ls5/d;->F:[Ll5/w;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v2, :cond_41

    aget-object v5, v1, v3

    sget-object v6, Ls5/d;->J:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v5, v6}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_41
    iget-object v1, p0, Ls5/d;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ll5/w;

    iput-object v2, p0, Ls5/d;->G:[Ll5/w;

    const/4 v2, 0x0

    :goto_4c
    iget-object v3, p0, Ls5/d;->G:[Ll5/w;

    array-length v3, v3

    if-ge v2, v3, :cond_6b

    iget-object v3, p0, Ls5/d;->E:Ll5/j;

    add-int/lit8 v5, v4, 0x1

    const/4 v6, 0x3

    invoke-interface {v3, v4, v6}, Ll5/j;->b(II)Ll5/w;

    move-result-object v3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/Format;

    invoke-interface {v3, v4}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iget-object v4, p0, Ls5/d;->G:[Ll5/w;

    aput-object v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    move v4, v5

    goto :goto_4c

    :cond_6b
    iget-object v1, p0, Ls5/d;->b:Ls5/j;

    if-eqz v1, :cond_9b

    new-instance v2, Ls5/d$b;

    iget v1, v1, Ls5/j;->b:I

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    new-instance v3, Ls5/m;

    new-array v5, v0, [J

    new-array v6, v0, [I

    new-array v8, v0, [J

    new-array v9, v0, [I

    const-wide/16 v10, 0x0

    iget-object v4, p0, Ls5/d;->b:Ls5/j;

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v11}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    new-instance v1, Ls5/c;

    invoke-direct {v1, v0, v0, v0, v0}, Ls5/c;-><init>(IIII)V

    invoke-direct {v2, p1, v3, v1}, Ls5/d$b;-><init>(Ll5/w;Ls5/m;Ls5/c;)V

    iget-object p1, p0, Ls5/d;->d:Landroid/util/SparseArray;

    invoke-virtual {p1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object p1, p0, Ls5/d;->E:Ll5/j;

    invoke-interface {p1}, Ll5/j;->e()V

    :cond_9b
    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Ls5/i;->a(Ll5/i;ZZ)Z

    move-result p1

    return p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :goto_4
    iget v2, v0, Ls5/d;->p:I

    const v3, 0x656d7367

    const v4, 0x73696478

    iget-object v5, v0, Ls5/d;->m:Ljava/util/ArrayDeque;

    iget-object v6, v0, Ls5/d;->d:Landroid/util/SparseArray;

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v2, :cond_548

    iget-object v12, v0, Ls5/d;->n:Ljava/util/ArrayDeque;

    const-string v13, "FragmentedMp4Extractor"

    iget-object v15, v0, Ls5/d;->j:Ld7/g0;

    if-eq v2, v11, :cond_351

    const-wide v3, 0x7fffffffffffffffL

    if-eq v2, v9, :cond_2ff

    iget-object v2, v0, Ls5/d;->z:Ls5/d$b;

    if-nez v2, :cond_bd

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    move-wide/from16 v16, v3

    move-object v3, v8

    const/4 v4, 0x0

    :goto_31
    if-ge v4, v2, :cond_73

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v18

    const/16 p2, 0x2

    move-object/from16 v9, v18

    check-cast v9, Ls5/d$b;

    iget-boolean v14, v9, Ls5/d$b;->l:Z

    const/16 v19, 0x8

    iget-object v7, v9, Ls5/d$b;->b:Ls5/l;

    if-nez v14, :cond_4d

    iget v11, v9, Ls5/d$b;->f:I

    iget-object v5, v9, Ls5/d$b;->d:Ls5/m;

    iget v5, v5, Ls5/m;->b:I

    if-eq v11, v5, :cond_6e

    :cond_4d
    if-eqz v14, :cond_56

    iget v5, v9, Ls5/d$b;->h:I

    iget v11, v7, Ls5/l;->d:I

    if-ne v5, v11, :cond_56

    goto :goto_6e

    :cond_56
    if-nez v14, :cond_61

    iget-object v5, v9, Ls5/d$b;->d:Ls5/m;

    iget-object v5, v5, Ls5/m;->c:[J

    iget v7, v9, Ls5/d$b;->f:I

    aget-wide v22, v5, v7

    goto :goto_67

    :cond_61
    iget-object v5, v7, Ls5/l;->f:[J

    iget v7, v9, Ls5/d$b;->h:I

    aget-wide v22, v5, v7

    :goto_67
    cmp-long v5, v22, v16

    if-gez v5, :cond_6e

    move-object v3, v9

    move-wide/from16 v16, v22

    :cond_6e
    :goto_6e
    add-int/lit8 v4, v4, 0x1

    const/4 v9, 0x2

    const/4 v11, 0x1

    goto :goto_31

    :cond_73
    const/16 p2, 0x2

    const/16 v19, 0x8

    if-nez v3, :cond_93

    iget-wide v2, v0, Ls5/d;->u:J

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v3, v2

    if-ltz v3, :cond_8c

    invoke-interface {v1, v3}, Ll5/i;->n(I)V

    iput v10, v0, Ls5/d;->p:I

    iput v10, v0, Ls5/d;->s:I

    goto/16 :goto_4

    :cond_8c
    const-string v1, "Offset to end of mdat was negative."

    invoke-static {v8, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_93
    iget-boolean v2, v3, Ls5/d$b;->l:Z

    if-nez v2, :cond_a0

    iget-object v2, v3, Ls5/d$b;->d:Ls5/m;

    iget-object v2, v2, Ls5/m;->c:[J

    iget v4, v3, Ls5/d$b;->f:I

    aget-wide v4, v2, v4

    goto :goto_a8

    :cond_a0
    iget-object v2, v3, Ls5/d$b;->b:Ls5/l;

    iget-object v2, v2, Ls5/l;->f:[J

    iget v4, v3, Ls5/d$b;->h:I

    aget-wide v4, v2, v4

    :goto_a8
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v6

    sub-long/2addr v4, v6

    long-to-int v2, v4

    if-gez v2, :cond_b6

    const-string v2, "Ignoring negative offset to sample data."

    invoke-static {v13, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_b6
    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    iput-object v3, v0, Ls5/d;->z:Ls5/d$b;

    move-object v2, v3

    goto :goto_c1

    :cond_bd
    const/16 p2, 0x2

    const/16 v19, 0x8

    :goto_c1
    iget-object v3, v2, Ls5/d$b;->b:Ls5/l;

    iget v4, v0, Ls5/d;->p:I

    const/4 v5, 0x6

    const/4 v6, 0x3

    if-ne v4, v6, :cond_169

    iget-boolean v4, v2, Ls5/d$b;->l:Z

    if-nez v4, :cond_d6

    iget-object v4, v2, Ls5/d$b;->d:Ls5/m;

    iget-object v4, v4, Ls5/m;->d:[I

    iget v6, v2, Ls5/d$b;->f:I

    aget v4, v4, v6

    goto :goto_dc

    :cond_d6
    iget-object v4, v3, Ls5/l;->h:[I

    iget v6, v2, Ls5/d$b;->f:I

    aget v4, v4, v6

    :goto_dc
    iput v4, v0, Ls5/d;->A:I

    iget v6, v2, Ls5/d$b;->f:I

    iget v7, v2, Ls5/d$b;->i:I

    if-ge v6, v7, :cond_118

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    invoke-virtual {v2}, Ls5/d$b;->a()Ls5/k;

    move-result-object v1

    if-nez v1, :cond_ee

    goto :goto_10c

    :cond_ee
    iget-object v4, v3, Ls5/l;->o:Ld7/x;

    iget v1, v1, Ls5/k;->d:I

    if-eqz v1, :cond_f7

    invoke-virtual {v4, v1}, Ld7/x;->B(I)V

    :cond_f7
    iget v1, v2, Ls5/d$b;->f:I

    iget-boolean v6, v3, Ls5/l;->l:Z

    if-eqz v6, :cond_10c

    iget-object v3, v3, Ls5/l;->m:[Z

    aget-boolean v1, v3, v1

    if-eqz v1, :cond_10c

    invoke-virtual {v4}, Ld7/x;->v()I

    move-result v1

    mul-int/lit8 v1, v1, 0x6

    invoke-virtual {v4, v1}, Ld7/x;->B(I)V

    :cond_10c
    :goto_10c
    invoke-virtual {v2}, Ls5/d$b;->b()Z

    move-result v1

    if-nez v1, :cond_114

    iput-object v8, v0, Ls5/d;->z:Ls5/d$b;

    :cond_114
    const/4 v6, 0x3

    iput v6, v0, Ls5/d;->p:I

    return v10

    :cond_118
    iget-object v6, v2, Ls5/d$b;->d:Ls5/m;

    iget-object v6, v6, Ls5/m;->a:Ls5/j;

    iget v6, v6, Ls5/j;->g:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_12a

    add-int/lit8 v4, v4, -0x8

    iput v4, v0, Ls5/d;->A:I

    const/16 v4, 0x8

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    :cond_12a
    iget-object v4, v2, Ls5/d$b;->d:Ls5/m;

    iget-object v4, v4, Ls5/m;->a:Ls5/j;

    iget-object v4, v4, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    iget-object v4, v4, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v6, "audio/ac4"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_155

    iget v4, v0, Ls5/d;->A:I

    const/4 v6, 0x7

    invoke-virtual {v2, v4, v6}, Ls5/d$b;->c(II)I

    move-result v4

    iput v4, v0, Ls5/d;->B:I

    iget v4, v0, Ls5/d;->A:I

    iget-object v7, v0, Ls5/d;->i:Ld7/x;

    invoke-static {v4, v7}, Le5/c;->a(ILd7/x;)V

    iget-object v4, v2, Ls5/d$b;->a:Ll5/w;

    invoke-interface {v4, v6, v7}, Ll5/w;->a(ILd7/x;)V

    iget v4, v0, Ls5/d;->B:I

    add-int/2addr v4, v6

    iput v4, v0, Ls5/d;->B:I

    goto :goto_15d

    :cond_155
    iget v4, v0, Ls5/d;->A:I

    invoke-virtual {v2, v4, v10}, Ls5/d$b;->c(II)I

    move-result v4

    iput v4, v0, Ls5/d;->B:I

    :goto_15d
    iget v4, v0, Ls5/d;->A:I

    iget v6, v0, Ls5/d;->B:I

    add-int/2addr v4, v6

    iput v4, v0, Ls5/d;->A:I

    const/4 v4, 0x4

    iput v4, v0, Ls5/d;->p:I

    iput v10, v0, Ls5/d;->C:I

    :cond_169
    iget-object v4, v2, Ls5/d$b;->d:Ls5/m;

    iget-object v6, v4, Ls5/m;->a:Ls5/j;

    iget-object v7, v2, Ls5/d$b;->a:Ll5/w;

    iget-boolean v9, v2, Ls5/d$b;->l:Z

    if-nez v9, :cond_17a

    iget-object v4, v4, Ls5/m;->f:[J

    iget v9, v2, Ls5/d$b;->f:I

    aget-wide v13, v4, v9

    goto :goto_186

    :cond_17a
    iget v4, v2, Ls5/d$b;->f:I

    iget-object v9, v3, Ls5/l;->j:[J

    aget-wide v13, v9, v4

    iget-object v9, v3, Ls5/l;->i:[I

    aget v4, v9, v4

    int-to-long v8, v4

    add-long/2addr v13, v8

    :goto_186
    if-eqz v15, :cond_18c

    invoke-virtual {v15, v13, v14}, Ld7/g0;->a(J)J

    move-result-wide v13

    :cond_18c
    iget v4, v6, Ls5/j;->j:I

    iget-object v6, v6, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    if-eqz v4, :cond_26f

    iget-object v8, v0, Ls5/d;->f:Ld7/x;

    iget-object v9, v8, Ld7/x;->a:[B

    aput-byte v10, v9, v10

    const/16 v20, 0x1

    aput-byte v10, v9, v20

    aput-byte v10, v9, p2

    add-int/lit8 v11, v4, 0x1

    const/16 v18, 0x4

    rsub-int/lit8 v4, v4, 0x4

    :goto_1a4
    iget v5, v0, Ls5/d;->B:I

    iget v10, v0, Ls5/d;->A:I

    if-ge v5, v10, :cond_281

    iget v5, v0, Ls5/d;->C:I

    const-string v10, "video/hevc"

    if-nez v5, :cond_220

    invoke-interface {v1, v9, v4, v11}, Ll5/i;->readFully([BII)V

    const/4 v5, 0x0

    invoke-virtual {v8, v5}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v5

    move/from16 p2, v4

    const/4 v4, 0x1

    if-lt v5, v4, :cond_218

    add-int/lit8 v5, v5, -0x1

    iput v5, v0, Ls5/d;->C:I

    iget-object v5, v0, Ls5/d;->e:Ld7/x;

    const/4 v4, 0x0

    invoke-virtual {v5, v4}, Ld7/x;->A(I)V

    const/4 v4, 0x4

    invoke-interface {v7, v4, v5}, Ll5/w;->a(ILd7/x;)V

    const/4 v5, 0x1

    invoke-interface {v7, v5, v8}, Ll5/w;->a(ILd7/x;)V

    iget-object v5, v0, Ls5/d;->G:[Ll5/w;

    array-length v5, v5

    if-lez v5, :cond_200

    iget-object v5, v6, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    aget-byte v19, v9, v4

    const-string v4, "video/avc"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1eb

    and-int/lit8 v4, v19, 0x1f

    move-object/from16 v22, v8

    const/4 v8, 0x6

    if-eq v4, v8, :cond_1fe

    goto :goto_1ee

    :cond_1eb
    move-object/from16 v22, v8

    const/4 v8, 0x6

    :goto_1ee
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_203

    and-int/lit8 v4, v19, 0x7e

    const/16 v20, 0x1

    shr-int/lit8 v4, v4, 0x1

    const/16 v5, 0x27

    if-ne v4, v5, :cond_203

    :cond_1fe
    const/4 v4, 0x1

    goto :goto_204

    :cond_200
    move-object/from16 v22, v8

    const/4 v8, 0x6

    :cond_203
    const/4 v4, 0x0

    :goto_204
    iput-boolean v4, v0, Ls5/d;->D:Z

    iget v4, v0, Ls5/d;->B:I

    add-int/lit8 v4, v4, 0x5

    iput v4, v0, Ls5/d;->B:I

    iget v4, v0, Ls5/d;->A:I

    add-int v4, v4, p2

    iput v4, v0, Ls5/d;->A:I

    move/from16 v4, p2

    :goto_214
    move-object/from16 v8, v22

    const/4 v10, 0x0

    goto :goto_1a4

    :cond_218
    const-string v1, "Invalid NAL length"

    const/4 v11, 0x0

    invoke-static {v11, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_220
    move/from16 p2, v4

    move-object/from16 v22, v8

    const/4 v8, 0x6

    iget-boolean v4, v0, Ls5/d;->D:Z

    if-eqz v4, :cond_259

    iget-object v4, v0, Ls5/d;->g:Ld7/x;

    invoke-virtual {v4, v5}, Ld7/x;->x(I)V

    iget-object v5, v4, Ld7/x;->a:[B

    iget v8, v0, Ls5/d;->C:I

    move-object/from16 v19, v9

    const/4 v9, 0x0

    invoke-interface {v1, v5, v9, v8}, Ll5/i;->readFully([BII)V

    iget v5, v0, Ls5/d;->C:I

    invoke-interface {v7, v5, v4}, Ll5/w;->a(ILd7/x;)V

    iget v5, v0, Ls5/d;->C:I

    iget-object v8, v4, Ld7/x;->a:[B

    iget v9, v4, Ld7/x;->c:I

    invoke-static {v9, v8}, Ld7/t;->d(I[B)I

    move-result v8

    iget-object v9, v6, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v4, v9}, Ld7/x;->A(I)V

    invoke-virtual {v4, v8}, Ld7/x;->z(I)V

    iget-object v8, v0, Ls5/d;->G:[Ll5/w;

    invoke-static {v13, v14, v4, v8}, Ll5/b;->a(JLd7/x;[Ll5/w;)V

    goto :goto_260

    :cond_259
    move-object/from16 v19, v9

    const/4 v4, 0x0

    invoke-interface {v7, v1, v5, v4}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v5

    :goto_260
    iget v4, v0, Ls5/d;->B:I

    add-int/2addr v4, v5

    iput v4, v0, Ls5/d;->B:I

    iget v4, v0, Ls5/d;->C:I

    sub-int/2addr v4, v5

    iput v4, v0, Ls5/d;->C:I

    move/from16 v4, p2

    move-object/from16 v9, v19

    goto :goto_214

    :cond_26f
    :goto_26f
    iget v4, v0, Ls5/d;->B:I

    iget v5, v0, Ls5/d;->A:I

    if-ge v4, v5, :cond_281

    sub-int/2addr v5, v4

    const/4 v4, 0x0

    invoke-interface {v7, v1, v5, v4}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v5

    iget v4, v0, Ls5/d;->B:I

    add-int/2addr v4, v5

    iput v4, v0, Ls5/d;->B:I

    goto :goto_26f

    :cond_281
    iget-boolean v1, v2, Ls5/d$b;->l:Z

    if-nez v1, :cond_28e

    iget-object v1, v2, Ls5/d$b;->d:Ls5/m;

    iget-object v1, v1, Ls5/m;->g:[I

    iget v3, v2, Ls5/d$b;->f:I

    aget v11, v1, v3

    goto :goto_299

    :cond_28e
    iget-object v1, v3, Ls5/l;->k:[Z

    iget v3, v2, Ls5/d$b;->f:I

    aget-boolean v1, v1, v3

    if-eqz v1, :cond_298

    const/4 v11, 0x1

    goto :goto_299

    :cond_298
    const/4 v11, 0x0

    :goto_299
    invoke-virtual {v2}, Ls5/d$b;->a()Ls5/k;

    move-result-object v1

    if-eqz v1, :cond_2a2

    const/high16 v1, 0x40000000    # 2.0f

    or-int/2addr v11, v1

    :cond_2a2
    move/from16 v25, v11

    invoke-virtual {v2}, Ls5/d$b;->a()Ls5/k;

    move-result-object v1

    if-eqz v1, :cond_2af

    iget-object v11, v1, Ls5/k;->c:Ll5/w$a;

    move-object/from16 v28, v11

    goto :goto_2b1

    :cond_2af
    const/16 v28, 0x0

    :goto_2b1
    iget v1, v0, Ls5/d;->A:I

    const/16 v27, 0x0

    move/from16 v26, v1

    move-object/from16 v22, v7

    move-wide/from16 v23, v13

    invoke-interface/range {v22 .. v28}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_2be
    invoke-virtual {v12}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2f0

    invoke-virtual {v12}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls5/d$a;

    iget v3, v0, Ls5/d;->v:I

    iget v4, v1, Ls5/d$a;->b:I

    sub-int/2addr v3, v4

    iput v3, v0, Ls5/d;->v:I

    iget-wide v3, v1, Ls5/d$a;->a:J

    add-long v13, v23, v3

    if-eqz v15, :cond_2db

    invoke-virtual {v15, v13, v14}, Ld7/g0;->a(J)J

    move-result-wide v13

    :cond_2db
    move-wide v4, v13

    iget-object v10, v0, Ls5/d;->F:[Ll5/w;

    array-length v11, v10

    const/4 v13, 0x0

    :goto_2e0
    if-ge v13, v11, :cond_2be

    aget-object v3, v10, v13

    iget v7, v1, Ls5/d$a;->b:I

    iget v8, v0, Ls5/d;->v:I

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Ll5/w;->d(JIIILl5/w$a;)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_2e0

    :cond_2f0
    invoke-virtual {v2}, Ls5/d$b;->b()Z

    move-result v1

    if-nez v1, :cond_2f9

    const/4 v11, 0x0

    iput-object v11, v0, Ls5/d;->z:Ls5/d$b;

    :cond_2f9
    const/4 v6, 0x3

    iput v6, v0, Ls5/d;->p:I

    const/16 v29, 0x0

    return v29

    :cond_2ff
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v5, 0x0

    const/4 v7, 0x0

    :goto_305
    if-ge v7, v2, :cond_324

    invoke-virtual {v6, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ls5/d$b;

    iget-object v8, v8, Ls5/d$b;->b:Ls5/l;

    iget-boolean v9, v8, Ls5/l;->p:Z

    if-eqz v9, :cond_321

    iget-wide v8, v8, Ls5/l;->c:J

    cmp-long v10, v8, v3

    if-gez v10, :cond_321

    invoke-virtual {v6, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/d$b;

    move-object v5, v3

    move-wide v3, v8

    :cond_321
    add-int/lit8 v7, v7, 0x1

    goto :goto_305

    :cond_324
    if-nez v5, :cond_32b

    const/4 v6, 0x3

    iput v6, v0, Ls5/d;->p:I

    goto/16 :goto_4

    :cond_32b
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v6

    sub-long/2addr v3, v6

    long-to-int v2, v3

    if-ltz v2, :cond_349

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    iget-object v2, v5, Ls5/d$b;->b:Ls5/l;

    iget-object v3, v2, Ls5/l;->o:Ld7/x;

    iget-object v4, v3, Ld7/x;->a:[B

    iget v5, v3, Ld7/x;->c:I

    const/4 v9, 0x0

    invoke-interface {v1, v4, v9, v5}, Ll5/i;->readFully([BII)V

    invoke-virtual {v3, v9}, Ld7/x;->A(I)V

    iput-boolean v9, v2, Ls5/l;->p:Z

    goto/16 :goto_4

    :cond_349
    const-string v1, "Offset to encryption data was negative."

    const/4 v11, 0x0

    invoke-static {v11, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_351
    const/16 p2, 0x2

    iget-wide v6, v0, Ls5/d;->r:J

    long-to-int v2, v6

    iget v6, v0, Ls5/d;->s:I

    sub-int/2addr v2, v6

    iget-object v6, v0, Ls5/d;->t:Ld7/x;

    if-eqz v6, :cond_53c

    iget-object v7, v6, Ld7/x;->a:[B

    const/16 v8, 0x8

    invoke-interface {v1, v7, v8, v2}, Ll5/i;->readFully([BII)V

    new-instance v2, Ls5/a$b;

    iget v7, v0, Ls5/d;->q:I

    invoke-direct {v2, v7, v6}, Ls5/a$b;-><init>(ILd7/x;)V

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v8

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_382

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ls5/a$a;

    iget-object v3, v3, Ls5/a$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_53f

    :cond_382
    if-ne v7, v4, :cond_434

    const/16 v4, 0x8

    invoke-virtual {v6, v4}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v2

    invoke-static {v2}, Ls5/a;->b(I)I

    move-result v2

    const/4 v4, 0x4

    invoke-virtual {v6, v4}, Ld7/x;->B(I)V

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v16

    if-nez v2, :cond_3a6

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v2

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v4

    :goto_3a3
    add-long/2addr v4, v8

    move-wide v12, v2

    goto :goto_3af

    :cond_3a6
    invoke-virtual {v6}, Ld7/x;->u()J

    move-result-wide v2

    invoke-virtual {v6}, Ld7/x;->u()J

    move-result-wide v4

    goto :goto_3a3

    :goto_3af
    const-wide/32 v14, 0xf4240

    invoke-static/range {v12 .. v17}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Ld7/x;->B(I)V

    invoke-virtual {v6}, Ld7/x;->v()I

    move-result v7

    new-array v8, v7, [I

    new-array v9, v7, [J

    new-array v10, v7, [J

    new-array v14, v7, [J

    move-wide/from16 v23, v2

    move-wide/from16 v21, v12

    const/4 v12, 0x0

    :goto_3cb
    if-ge v12, v7, :cond_40e

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v13

    const/high16 v15, -0x80000000

    and-int/2addr v15, v13

    if-nez v15, :cond_406

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v25

    const v15, 0x7fffffff

    and-int/2addr v13, v15

    aput v13, v8, v12

    aput-wide v4, v9, v12

    aput-wide v23, v14, v12

    add-long v21, v21, v25

    move-object v13, v14

    const-wide/32 v14, 0xf4240

    move/from16 v29, v12

    move-object v11, v13

    move-wide/from16 v12, v21

    invoke-static/range {v12 .. v17}, Ld7/j0;->K(JJJ)J

    move-result-wide v23

    aget-wide v14, v11, v29

    sub-long v14, v23, v14

    aput-wide v14, v10, v29

    const/4 v14, 0x4

    invoke-virtual {v6, v14}, Ld7/x;->B(I)V

    aget v15, v8, v29

    int-to-long v14, v15

    add-long/2addr v4, v14

    add-int/lit8 v14, v29, 0x1

    move v12, v14

    move-object v14, v11

    goto :goto_3cb

    :cond_406
    const-string v1, "Unhandled indirect reference"

    const/4 v11, 0x0

    invoke-static {v11, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_40e
    move-object v11, v14

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-instance v3, Ll5/c;

    invoke-direct {v3, v8, v9, v10, v11}, Ll5/c;-><init>([I[J[J[J)V

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iput-wide v3, v0, Ls5/d;->y:J

    iget-object v3, v0, Ls5/d;->E:Ll5/j;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ll5/u;

    invoke-interface {v3, v2}, Ll5/j;->a(Ll5/u;)V

    const/4 v4, 0x1

    iput-boolean v4, v0, Ls5/d;->H:Z

    goto/16 :goto_53f

    :cond_434
    if-ne v7, v3, :cond_53f

    iget-object v2, v0, Ls5/d;->F:[Ll5/w;

    array-length v2, v2

    if-nez v2, :cond_43d

    goto/16 :goto_53f

    :cond_43d
    const/16 v4, 0x8

    invoke-virtual {v6, v4}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->d()I

    move-result v2

    invoke-static {v2}, Ls5/a;->b(I)I

    move-result v2

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_490

    const/4 v5, 0x1

    if-eq v2, v5, :cond_45b

    const-string v3, "Skipping unsupported emsg version: "

    invoke-static {v2, v3, v13}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_53f

    :cond_45b
    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v20

    invoke-virtual {v6}, Ld7/x;->u()J

    move-result-wide v16

    const-wide/32 v18, 0xf4240

    invoke-static/range {v16 .. v21}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v16

    const-wide/16 v18, 0x3e8

    invoke-static/range {v16 .. v21}, Ld7/j0;->K(JJJ)J

    move-result-wide v9

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v13

    invoke-virtual {v6}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-wide/from16 v21, v9

    move-wide/from16 v23, v13

    move-wide v9, v3

    :goto_48b
    move-object/from16 v19, v2

    move-object/from16 v20, v5

    goto :goto_4ce

    :cond_490
    invoke-virtual {v6}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v20

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v16

    const-wide/32 v18, 0xf4240

    invoke-static/range {v16 .. v21}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    iget-wide v9, v0, Ls5/d;->y:J

    cmp-long v11, v9, v3

    if-eqz v11, :cond_4b5

    add-long/2addr v9, v7

    goto :goto_4b6

    :cond_4b5
    move-wide v9, v3

    :goto_4b6
    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v16

    const-wide/16 v18, 0x3e8

    invoke-static/range {v16 .. v21}, Ld7/j0;->K(JJJ)J

    move-result-wide v13

    invoke-virtual {v6}, Ld7/x;->r()J

    move-result-wide v16

    move-wide/from16 v19, v9

    move-wide v9, v7

    move-wide/from16 v7, v19

    move-wide/from16 v21, v13

    move-wide/from16 v23, v16

    goto :goto_48b

    :goto_4ce
    invoke-virtual {v6}, Ld7/x;->a()I

    move-result v2

    new-array v2, v2, [B

    invoke-virtual {v6}, Ld7/x;->a()I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v6, v11, v2, v5}, Ld7/x;->c(I[BI)V

    new-instance v18, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    move-object/from16 v25, v2

    invoke-direct/range {v18 .. v25}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;-><init>(Ljava/lang/String;Ljava/lang/String;JJ[B)V

    move-object/from16 v2, v18

    new-instance v5, Ld7/x;

    iget-object v6, v0, Ls5/d;->k:La6/b;

    invoke-virtual {v6, v2}, La6/b;->a(Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;)[B

    move-result-object v2

    invoke-direct {v5, v2}, Ld7/x;-><init>([B)V

    invoke-virtual {v5}, Ld7/x;->a()I

    move-result v2

    iget-object v6, v0, Ls5/d;->F:[Ll5/w;

    array-length v11, v6

    const/4 v13, 0x0

    :goto_4f8
    if-ge v13, v11, :cond_50a

    aget-object v14, v6, v13

    move-wide/from16 v16, v3

    const/4 v3, 0x0

    invoke-virtual {v5, v3}, Ld7/x;->A(I)V

    invoke-interface {v14, v2, v5}, Ll5/w;->a(ILd7/x;)V

    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v3, v16

    goto :goto_4f8

    :cond_50a
    move-wide/from16 v16, v3

    cmp-long v3, v7, v16

    if-nez v3, :cond_51e

    new-instance v3, Ls5/d$a;

    invoke-direct {v3, v2, v9, v10}, Ls5/d$a;-><init>(IJ)V

    invoke-virtual {v12, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    iget v3, v0, Ls5/d;->v:I

    add-int/2addr v3, v2

    iput v3, v0, Ls5/d;->v:I

    goto :goto_53f

    :cond_51e
    if-eqz v15, :cond_524

    invoke-virtual {v15, v7, v8}, Ld7/g0;->a(J)J

    move-result-wide v7

    :cond_524
    move-wide/from16 v17, v7

    iget-object v3, v0, Ls5/d;->F:[Ll5/w;

    array-length v4, v3

    const/4 v10, 0x0

    :goto_52a
    if-ge v10, v4, :cond_53f

    aget-object v16, v3, v10

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v19, 0x1

    move/from16 v20, v2

    invoke-interface/range {v16 .. v22}, Ll5/w;->d(JIIILl5/w$a;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_52a

    :cond_53c
    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    :cond_53f
    :goto_53f
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ls5/d;->d(J)V

    goto/16 :goto_4

    :cond_548
    iget v2, v0, Ls5/d;->s:I

    iget-object v7, v0, Ls5/d;->l:Ld7/x;

    if-nez v2, :cond_56d

    iget-object v2, v7, Ld7/x;->a:[B

    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-interface {v1, v2, v9, v8, v10}, Ll5/i;->e([BIIZ)Z

    move-result v2

    if-nez v2, :cond_55c

    const/4 v1, -0x1

    return v1

    :cond_55c
    iput v8, v0, Ls5/d;->s:I

    invoke-virtual {v7, v9}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->r()J

    move-result-wide v8

    iput-wide v8, v0, Ls5/d;->r:J

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v2

    iput v2, v0, Ls5/d;->q:I

    :cond_56d
    iget-wide v8, v0, Ls5/d;->r:J

    const-wide/16 v12, 0x1

    cmp-long v2, v8, v12

    if-nez v2, :cond_588

    iget-object v2, v7, Ld7/x;->a:[B

    const/16 v8, 0x8

    invoke-interface {v1, v2, v8, v8}, Ll5/i;->readFully([BII)V

    iget v2, v0, Ls5/d;->s:I

    add-int/2addr v2, v8

    iput v2, v0, Ls5/d;->s:I

    invoke-virtual {v7}, Ld7/x;->u()J

    move-result-wide v8

    iput-wide v8, v0, Ls5/d;->r:J

    goto :goto_5b5

    :cond_588
    const-wide/16 v12, 0x0

    cmp-long v2, v8, v12

    if-nez v2, :cond_5b5

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v8

    const-wide/16 v12, -0x1

    cmp-long v2, v8, v12

    if-nez v2, :cond_5a6

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5a6

    invoke-virtual {v5}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ls5/a$a;

    iget-wide v8, v2, Ls5/a$a;->b:J

    :cond_5a6
    cmp-long v2, v8, v12

    if-eqz v2, :cond_5b5

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v12

    sub-long/2addr v8, v12

    iget v2, v0, Ls5/d;->s:I

    int-to-long v12, v2

    add-long/2addr v8, v12

    iput-wide v8, v0, Ls5/d;->r:J

    :cond_5b5
    :goto_5b5
    iget-wide v8, v0, Ls5/d;->r:J

    iget v2, v0, Ls5/d;->s:I

    int-to-long v12, v2

    cmp-long v2, v8, v12

    if-ltz v2, :cond_736

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v8

    iget v2, v0, Ls5/d;->s:I

    int-to-long v12, v2

    sub-long/2addr v8, v12

    iget v2, v0, Ls5/d;->q:I

    const v10, 0x6d646174

    const v12, 0x6d6f6f66

    if-eq v2, v12, :cond_5d2

    if-ne v2, v10, :cond_5e5

    :cond_5d2
    iget-boolean v2, v0, Ls5/d;->H:Z

    if-nez v2, :cond_5e5

    iget-object v2, v0, Ls5/d;->E:Ll5/j;

    new-instance v13, Ll5/u$b;

    iget-wide v14, v0, Ls5/d;->x:J

    invoke-direct {v13, v14, v15, v8, v9}, Ll5/u$b;-><init>(JJ)V

    invoke-interface {v2, v13}, Ll5/j;->a(Ll5/u;)V

    const/4 v2, 0x1

    iput-boolean v2, v0, Ls5/d;->H:Z

    :cond_5e5
    iget v2, v0, Ls5/d;->q:I

    if-ne v2, v12, :cond_602

    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v13, 0x0

    :goto_5ee
    if-ge v13, v2, :cond_602

    invoke-virtual {v6, v13}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ls5/d$b;

    iget-object v14, v14, Ls5/d$b;->b:Ls5/l;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-wide v8, v14, Ls5/l;->c:J

    iput-wide v8, v14, Ls5/l;->b:J

    add-int/lit8 v13, v13, 0x1

    goto :goto_5ee

    :cond_602
    iget v2, v0, Ls5/d;->q:I

    if-ne v2, v10, :cond_613

    const/4 v11, 0x0

    iput-object v11, v0, Ls5/d;->z:Ls5/d$b;

    iget-wide v2, v0, Ls5/d;->r:J

    add-long/2addr v8, v2

    iput-wide v8, v0, Ls5/d;->u:J

    const/4 v7, 0x2

    iput v7, v0, Ls5/d;->p:I

    goto/16 :goto_4

    :cond_613
    const v6, 0x6d6f6f76

    if-eq v2, v6, :cond_70d

    const v6, 0x7472616b

    if-eq v2, v6, :cond_70d

    const v6, 0x6d646961

    if-eq v2, v6, :cond_70d

    const v6, 0x6d696e66

    if-eq v2, v6, :cond_70d

    const v6, 0x7374626c

    if-eq v2, v6, :cond_70d

    if-eq v2, v12, :cond_70d

    const v6, 0x74726166

    if-eq v2, v6, :cond_70d

    const v6, 0x6d766578

    if-eq v2, v6, :cond_70d

    const v6, 0x65647473

    if-ne v2, v6, :cond_63f

    goto/16 :goto_70d

    :cond_63f
    const v5, 0x68646c72    # 4.3148E24f

    const-wide/32 v8, 0x7fffffff

    if-eq v2, v5, :cond_6de

    const v5, 0x6d646864

    if-eq v2, v5, :cond_6de

    const v5, 0x6d766864

    if-eq v2, v5, :cond_6de

    if-eq v2, v4, :cond_6de

    const v4, 0x73747364

    if-eq v2, v4, :cond_6de

    const v4, 0x73747473

    if-eq v2, v4, :cond_6de

    const v4, 0x63747473

    if-eq v2, v4, :cond_6de

    const v4, 0x73747363

    if-eq v2, v4, :cond_6de

    const v4, 0x7374737a

    if-eq v2, v4, :cond_6de

    const v4, 0x73747a32

    if-eq v2, v4, :cond_6de

    const v4, 0x7374636f

    if-eq v2, v4, :cond_6de

    const v4, 0x636f3634

    if-eq v2, v4, :cond_6de

    const v4, 0x73747373

    if-eq v2, v4, :cond_6de

    const v4, 0x74666474

    if-eq v2, v4, :cond_6de

    const v4, 0x74666864

    if-eq v2, v4, :cond_6de

    const v4, 0x746b6864

    if-eq v2, v4, :cond_6de

    const v4, 0x74726578

    if-eq v2, v4, :cond_6de

    const v4, 0x7472756e

    if-eq v2, v4, :cond_6de

    const v4, 0x70737368    # 3.013775E29f

    if-eq v2, v4, :cond_6de

    const v4, 0x7361697a

    if-eq v2, v4, :cond_6de

    const v4, 0x7361696f

    if-eq v2, v4, :cond_6de

    const v4, 0x73656e63

    if-eq v2, v4, :cond_6de

    const v4, 0x75756964

    if-eq v2, v4, :cond_6de

    const v4, 0x73626770

    if-eq v2, v4, :cond_6de

    const v4, 0x73677064

    if-eq v2, v4, :cond_6de

    const v4, 0x656c7374

    if-eq v2, v4, :cond_6de

    const v4, 0x6d656864

    if-eq v2, v4, :cond_6de

    if-ne v2, v3, :cond_6c9

    goto :goto_6de

    :cond_6c9
    iget-wide v2, v0, Ls5/d;->r:J

    cmp-long v4, v2, v8

    if-gtz v4, :cond_6d7

    const/4 v11, 0x0

    iput-object v11, v0, Ls5/d;->t:Ld7/x;

    const/4 v4, 0x1

    iput v4, v0, Ls5/d;->p:I

    goto/16 :goto_4

    :cond_6d7
    const-string v1, "Skipping atom with length > 2147483647 (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_6de
    :goto_6de
    iget v2, v0, Ls5/d;->s:I

    const/16 v4, 0x8

    if-ne v2, v4, :cond_706

    iget-wide v2, v0, Ls5/d;->r:J

    cmp-long v5, v2, v8

    if-gtz v5, :cond_6ff

    new-instance v5, Ld7/x;

    long-to-int v3, v2

    invoke-direct {v5, v3}, Ld7/x;-><init>(I)V

    iget-object v2, v7, Ld7/x;->a:[B

    iget-object v3, v5, Ld7/x;->a:[B

    const/4 v9, 0x0

    invoke-static {v2, v9, v3, v9, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-object v5, v0, Ls5/d;->t:Ld7/x;

    const/4 v4, 0x1

    iput v4, v0, Ls5/d;->p:I

    goto/16 :goto_4

    :cond_6ff
    const-string v1, "Leaf atom with length > 2147483647 (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_706
    const-string v1, "Leaf atom defines extended atom size (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_70d
    :goto_70d
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iget-wide v6, v0, Ls5/d;->r:J

    add-long/2addr v2, v6

    const-wide/16 v6, 0x8

    sub-long/2addr v2, v6

    new-instance v4, Ls5/a$a;

    iget v6, v0, Ls5/d;->q:I

    invoke-direct {v4, v6, v2, v3}, Ls5/a$a;-><init>(IJ)V

    invoke-virtual {v5, v4}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    iget-wide v4, v0, Ls5/d;->r:J

    iget v6, v0, Ls5/d;->s:I

    int-to-long v6, v6

    cmp-long v8, v4, v6

    if-nez v8, :cond_72f

    invoke-virtual {v0, v2, v3}, Ls5/d;->d(J)V

    goto/16 :goto_4

    :cond_72f
    const/4 v9, 0x0

    iput v9, v0, Ls5/d;->p:I

    iput v9, v0, Ls5/d;->s:I

    goto/16 :goto_4

    :cond_736
    const-string v1, "Atom size less than header length (unsupported)."

    invoke-static {v1}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class s5.d.a (s5.d$a)
.class public final Ls5/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:I


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Ls5/d$a;->a:J

    iput p1, p0, Ls5/d$a;->b:I

    return-void
.end method

###### Class s5.d.b (s5.d$b)
.class public final Ls5/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ll5/w;

.field public final b:Ls5/l;

.field public final c:Ld7/x;

.field public d:Ls5/m;

.field public e:Ls5/c;

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public final j:Ld7/x;

.field public final k:Ld7/x;

.field public l:Z


# direct methods
.method public constructor <init>(Ll5/w;Ls5/m;Ls5/c;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls5/d$b;->a:Ll5/w;

    iput-object p2, p0, Ls5/d$b;->d:Ls5/m;

    iput-object p3, p0, Ls5/d$b;->e:Ls5/c;

    new-instance v0, Ls5/l;

    invoke-direct {v0}, Ls5/l;-><init>()V

    iput-object v0, p0, Ls5/d$b;->b:Ls5/l;

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Ls5/d$b;->c:Ld7/x;

    new-instance v0, Ld7/x;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Ls5/d$b;->j:Ld7/x;

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Ls5/d$b;->k:Ld7/x;

    iput-object p2, p0, Ls5/d$b;->d:Ls5/m;

    iput-object p3, p0, Ls5/d$b;->e:Ls5/c;

    iget-object p2, p2, Ls5/m;->a:Ls5/j;

    iget-object p2, p2, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    invoke-virtual {p0}, Ls5/d$b;->d()V

    return-void
.end method


# virtual methods
.method public final a()Ls5/k;
    .registers 5

    iget-boolean v0, p0, Ls5/d$b;->l:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_26

    :cond_6
    iget-object v0, p0, Ls5/d$b;->b:Ls5/l;

    iget-object v2, v0, Ls5/l;->a:Ls5/c;

    sget v3, Ld7/j0;->a:I

    iget v2, v2, Ls5/c;->a:I

    iget-object v0, v0, Ls5/l;->n:Ls5/k;

    if-eqz v0, :cond_13

    goto :goto_1f

    :cond_13
    iget-object v0, p0, Ls5/d$b;->d:Ls5/m;

    iget-object v0, v0, Ls5/m;->a:Ls5/j;

    iget-object v0, v0, Ls5/j;->k:[Ls5/k;

    if-nez v0, :cond_1d

    move-object v0, v1

    goto :goto_1f

    :cond_1d
    aget-object v0, v0, v2

    :goto_1f
    if-eqz v0, :cond_26

    iget-boolean v2, v0, Ls5/k;->a:Z

    if-eqz v2, :cond_26

    return-object v0

    :cond_26
    :goto_26
    return-object v1
.end method

.method public final b()Z
    .registers 6

    iget v0, p0, Ls5/d$b;->f:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ls5/d$b;->f:I

    iget-boolean v0, p0, Ls5/d$b;->l:Z

    const/4 v2, 0x0

    if-nez v0, :cond_c

    return v2

    :cond_c
    iget v0, p0, Ls5/d$b;->g:I

    add-int/2addr v0, v1

    iput v0, p0, Ls5/d$b;->g:I

    iget-object v3, p0, Ls5/d$b;->b:Ls5/l;

    iget-object v3, v3, Ls5/l;->g:[I

    iget v4, p0, Ls5/d$b;->h:I

    aget v3, v3, v4

    if-ne v0, v3, :cond_21

    add-int/2addr v4, v1

    iput v4, p0, Ls5/d$b;->h:I

    iput v2, p0, Ls5/d$b;->g:I

    return v2

    :cond_21
    return v1
.end method

.method public final c(II)I
    .registers 14

    invoke-virtual {p0}, Ls5/d$b;->a()Ls5/k;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget v2, v0, Ls5/k;->d:I

    iget-object v3, p0, Ls5/d$b;->b:Ls5/l;

    if-eqz v2, :cond_11

    iget-object v0, v3, Ls5/l;->o:Ld7/x;

    goto :goto_1d

    :cond_11
    iget-object v0, v0, Ls5/k;->e:[B

    sget v2, Ld7/j0;->a:I

    array-length v2, v0

    iget-object v4, p0, Ls5/d$b;->k:Ld7/x;

    invoke-virtual {v4, v2, v0}, Ld7/x;->y(I[B)V

    array-length v2, v0

    move-object v0, v4

    :goto_1d
    iget v4, p0, Ls5/d$b;->f:I

    iget-boolean v5, v3, Ls5/l;->l:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_2c

    iget-object v5, v3, Ls5/l;->m:[Z

    aget-boolean v4, v5, v4

    if-eqz v4, :cond_2c

    const/4 v4, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v4, 0x0

    :goto_2d
    if-nez v4, :cond_34

    if-eqz p2, :cond_32

    goto :goto_34

    :cond_32
    const/4 v5, 0x0

    goto :goto_35

    :cond_34
    :goto_34
    const/4 v5, 0x1

    :goto_35
    iget-object v7, p0, Ls5/d$b;->j:Ld7/x;

    iget-object v8, v7, Ld7/x;->a:[B

    if-eqz v5, :cond_3e

    const/16 v9, 0x80

    goto :goto_3f

    :cond_3e
    const/4 v9, 0x0

    :goto_3f
    or-int/2addr v9, v2

    int-to-byte v9, v9

    aput-byte v9, v8, v1

    invoke-virtual {v7, v1}, Ld7/x;->A(I)V

    iget-object v8, p0, Ls5/d$b;->a:Ll5/w;

    invoke-interface {v8, v6, v7}, Ll5/w;->c(ILd7/x;)V

    invoke-interface {v8, v2, v0}, Ll5/w;->c(ILd7/x;)V

    if-nez v5, :cond_52

    add-int/2addr v2, v6

    return v2

    :cond_52
    const/4 v0, 0x6

    const/4 v5, 0x3

    const/4 v7, 0x2

    iget-object v9, p0, Ls5/d$b;->c:Ld7/x;

    const/16 v10, 0x8

    if-nez v4, :cond_8f

    invoke-virtual {v9, v10}, Ld7/x;->x(I)V

    iget-object v3, v9, Ld7/x;->a:[B

    aput-byte v1, v3, v1

    aput-byte v6, v3, v6

    int-to-byte v1, v1

    aput-byte v1, v3, v7

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, v3, v5

    shr-int/lit8 p2, p1, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    const/4 v1, 0x4

    aput-byte p2, v3, v1

    shr-int/lit8 p2, p1, 0x10

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    const/4 v1, 0x5

    aput-byte p2, v3, v1

    shr-int/lit8 p2, p1, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, v3, v0

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 p2, 0x7

    aput-byte p1, v3, p2

    invoke-interface {v8, v10, v9}, Ll5/w;->c(ILd7/x;)V

    add-int/lit8 v2, v2, 0x9

    return v2

    :cond_8f
    iget-object p1, v3, Ls5/l;->o:Ld7/x;

    invoke-virtual {p1}, Ld7/x;->v()I

    move-result v3

    const/4 v4, -0x2

    invoke-virtual {p1, v4}, Ld7/x;->B(I)V

    mul-int/lit8 v3, v3, 0x6

    add-int/2addr v3, v7

    if-eqz p2, :cond_be

    invoke-virtual {v9, v3}, Ld7/x;->x(I)V

    iget-object v0, v9, Ld7/x;->a:[B

    invoke-virtual {p1, v1, v0, v3}, Ld7/x;->c(I[BI)V

    aget-byte p1, v0, v7

    and-int/lit16 p1, p1, 0xff

    shl-int/2addr p1, v10

    aget-byte v1, v0, v5

    and-int/lit16 v1, v1, 0xff

    or-int/2addr p1, v1

    add-int/2addr p1, p2

    shr-int/lit8 p2, p1, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, v0, v7

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v0, v5

    goto :goto_bf

    :cond_be
    move-object v9, p1

    :goto_bf
    invoke-interface {v8, v3, v9}, Ll5/w;->c(ILd7/x;)V

    add-int/2addr v2, v6

    add-int/2addr v2, v3

    return v2
.end method

.method public final d()V
    .registers 5

    iget-object v0, p0, Ls5/d$b;->b:Ls5/l;

    const/4 v1, 0x0

    iput v1, v0, Ls5/l;->d:I

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Ls5/l;->q:J

    iput-boolean v1, v0, Ls5/l;->r:Z

    iput-boolean v1, v0, Ls5/l;->l:Z

    iput-boolean v1, v0, Ls5/l;->p:Z

    const/4 v2, 0x0

    iput-object v2, v0, Ls5/l;->n:Ls5/k;

    iput v1, p0, Ls5/d$b;->f:I

    iput v1, p0, Ls5/d$b;->h:I

    iput v1, p0, Ls5/d$b;->g:I

    iput v1, p0, Ls5/d$b;->i:I

    iput-boolean v1, p0, Ls5/d$b;->l:Z

    return-void
.end method

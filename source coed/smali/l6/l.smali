###### Class l6.l (l6.l)
.class public final Ll6/l;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$a;
.implements Lc7/x$e;
.implements Lg6/b0;
.implements Ll5/j;
.implements Lg6/z$c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc7/x$a<",
        "Li6/e;",
        ">;",
        "Lc7/x$e;",
        "Lg6/b0;",
        "Ll5/j;",
        "Lg6/z$c;"
    }
.end annotation


# static fields
.field public static final X:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public A:I

.field public B:Z

.field public C:Z

.field public D:I

.field public E:Lcom/google/android/exoplayer2/Format;

.field public F:Lcom/google/android/exoplayer2/Format;

.field public G:Z

.field public H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public I:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/exoplayer2/source/TrackGroup;",
            ">;"
        }
    .end annotation
.end field

.field public J:[I

.field public K:I

.field public L:Z

.field public M:[Z

.field public N:[Z

.field public O:J

.field public P:J

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:Z

.field public U:J

.field public V:Lcom/google/android/exoplayer2/drm/DrmInitData;

.field public W:Ll6/i;

.field public final a:I

.field public final b:Ll6/j;

.field public final c:Ll6/f;

.field public final d:Lc7/m;

.field public final e:Lcom/google/android/exoplayer2/Format;

.field public final f:Lcom/google/android/exoplayer2/drm/e;

.field public final g:Lcom/google/android/exoplayer2/drm/d$a;

.field public final h:Lc7/w;

.field public final i:Lc7/x;

.field public final j:Lg6/u$a;

.field public final k:I

.field public final l:Ll6/f$b;

.field public final m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ll6/i;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ll6/i;",
            ">;"
        }
    .end annotation
.end field

.field public final o:Lcom/applovin/impl/a9;

.field public final p:Lah/o;

.field public final q:Landroid/os/Handler;

.field public final r:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ll6/k;",
            ">;"
        }
    .end annotation
.end field

.field public final s:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            ">;"
        }
    .end annotation
.end field

.field public t:Li6/e;

.field public u:[Ll6/l$b;

.field public v:[I

.field public final w:Ljava/util/HashSet;

.field public final x:Landroid/util/SparseIntArray;

.field public y:Ll6/l$a;

.field public z:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/util/HashSet;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Integer;

    const/4 v7, 0x0

    aput-object v2, v6, v7

    aput-object v4, v6, v1

    aput-object v5, v6, v3

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Ll6/l;->X:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(ILl6/j;Ll6/f;Ljava/util/Map;Lc7/m;JLcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;I)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ll6/l;->a:I

    iput-object p2, p0, Ll6/l;->b:Ll6/j;

    iput-object p3, p0, Ll6/l;->c:Ll6/f;

    iput-object p4, p0, Ll6/l;->s:Ljava/util/Map;

    iput-object p5, p0, Ll6/l;->d:Lc7/m;

    iput-object p8, p0, Ll6/l;->e:Lcom/google/android/exoplayer2/Format;

    iput-object p9, p0, Ll6/l;->f:Lcom/google/android/exoplayer2/drm/e;

    iput-object p10, p0, Ll6/l;->g:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p11, p0, Ll6/l;->h:Lc7/w;

    iput-object p12, p0, Ll6/l;->j:Lg6/u$a;

    iput p13, p0, Ll6/l;->k:I

    new-instance p1, Lc7/x;

    const-string p2, "Loader:HlsSampleStreamWrapper"

    invoke-direct {p1, p2}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Ll6/l;->i:Lc7/x;

    new-instance p1, Ll6/f$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x0

    iput-object p2, p1, Ll6/f$b;->a:Li6/e;

    const/4 p3, 0x0

    iput-boolean p3, p1, Ll6/f$b;->b:Z

    iput-object p2, p1, Ll6/f$b;->c:Landroid/net/Uri;

    iput-object p1, p0, Ll6/l;->l:Ll6/f$b;

    new-array p1, p3, [I

    iput-object p1, p0, Ll6/l;->v:[I

    new-instance p1, Ljava/util/HashSet;

    sget-object p4, Ll6/l;->X:Ljava/util/Set;

    invoke-interface {p4}, Ljava/util/Set;->size()I

    move-result p5

    invoke-direct {p1, p5}, Ljava/util/HashSet;-><init>(I)V

    iput-object p1, p0, Ll6/l;->w:Ljava/util/HashSet;

    new-instance p1, Landroid/util/SparseIntArray;

    invoke-interface {p4}, Ljava/util/Set;->size()I

    move-result p4

    invoke-direct {p1, p4}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object p1, p0, Ll6/l;->x:Landroid/util/SparseIntArray;

    new-array p1, p3, [Ll6/l$b;

    iput-object p1, p0, Ll6/l;->u:[Ll6/l$b;

    new-array p1, p3, [Z

    iput-object p1, p0, Ll6/l;->N:[Z

    new-array p1, p3, [Z

    iput-object p1, p0, Ll6/l;->M:[Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ll6/l;->n:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ll6/l;->r:Ljava/util/ArrayList;

    new-instance p1, Lcom/applovin/impl/a9;

    const/4 p3, 0x5

    invoke-direct {p1, p0, p3}, Lcom/applovin/impl/a9;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Ll6/l;->o:Lcom/applovin/impl/a9;

    new-instance p1, Lah/o;

    const/4 p3, 0x7

    invoke-direct {p1, p0, p3}, Lah/o;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Ll6/l;->p:Lah/o;

    invoke-static {p2}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Ll6/l;->q:Landroid/os/Handler;

    iput-wide p6, p0, Ll6/l;->O:J

    iput-wide p6, p0, Ll6/l;->P:J

    return-void
.end method

.method public static w(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/Format;
    .registers 10

    if-nez p0, :cond_3

    return-object p1

    :cond_3
    iget-object v0, p0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v1}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2, v0}, Ld7/j0;->q(ILjava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1b

    invoke-static {v2, v0}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld7/s;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1f

    :cond_1b
    invoke-static {v0, v1}, Ld7/s;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1f
    invoke-virtual {p1}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v3

    iget-object v5, p0, Lcom/google/android/exoplayer2/Format;->a:Ljava/lang/String;

    iput-object v5, v3, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/android/exoplayer2/Format;->b:Ljava/lang/String;

    iput-object v5, v3, Lcom/google/android/exoplayer2/Format$b;->b:Ljava/lang/String;

    iget-object v5, p0, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    iput-object v5, v3, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iget v5, p0, Lcom/google/android/exoplayer2/Format;->d:I

    iput v5, v3, Lcom/google/android/exoplayer2/Format$b;->d:I

    iget v5, p0, Lcom/google/android/exoplayer2/Format;->e:I

    iput v5, v3, Lcom/google/android/exoplayer2/Format$b;->e:I

    const/4 v5, -0x1

    if-eqz p2, :cond_3d

    iget v6, p0, Lcom/google/android/exoplayer2/Format;->f:I

    goto :goto_3e

    :cond_3d
    const/4 v6, -0x1

    :goto_3e
    iput v6, v3, Lcom/google/android/exoplayer2/Format$b;->f:I

    if-eqz p2, :cond_45

    iget p2, p0, Lcom/google/android/exoplayer2/Format;->g:I

    goto :goto_46

    :cond_45
    const/4 p2, -0x1

    :goto_46
    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->g:I

    iput-object v0, v3, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    const/4 p2, 0x2

    if-ne v2, p2, :cond_59

    iget p2, p0, Lcom/google/android/exoplayer2/Format;->q:I

    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->p:I

    iget p2, p0, Lcom/google/android/exoplayer2/Format;->r:I

    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->q:I

    iget p2, p0, Lcom/google/android/exoplayer2/Format;->s:F

    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->r:F

    :cond_59
    if-eqz v1, :cond_5d

    iput-object v1, v3, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    :cond_5d
    iget p2, p0, Lcom/google/android/exoplayer2/Format;->y:I

    if-eq p2, v5, :cond_65

    if-ne v2, v4, :cond_65

    iput p2, v3, Lcom/google/android/exoplayer2/Format$b;->x:I

    :cond_65
    iget-object p0, p0, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz p0, :cond_8d

    iget-object p1, p1, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz p1, :cond_8b

    iget-object p0, p0, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length p2, p0

    if-nez p2, :cond_74

    move-object p0, p1

    goto :goto_8b

    :cond_74
    new-instance p2, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object p1, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v0, p1

    array-length v1, p0

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    array-length p1, p1

    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v0, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {p2, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object p0, p2

    :cond_8b
    :goto_8b
    iput-object p0, v3, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    :cond_8d
    new-instance p0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p0, v3}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    return-object p0
.end method

.method public static z(I)I
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_d

    const/4 v2, 0x3

    if-eq p0, v0, :cond_c

    if-eq p0, v2, :cond_b

    const/4 p0, 0x0

    return p0

    :cond_b
    return v1

    :cond_c
    return v2

    :cond_d
    return v0
.end method


# virtual methods
.method public final A()Z
    .registers 6

    iget-wide v0, p0, Ll6/l;->P:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final B()V
    .registers 15

    iget-boolean v0, p0, Ll6/l;->G:Z

    if-nez v0, :cond_167

    iget-object v0, p0, Ll6/l;->J:[I

    if-nez v0, :cond_167

    iget-boolean v0, p0, Ll6/l;->B:Z

    if-nez v0, :cond_e

    goto/16 :goto_167

    :cond_e
    iget-object v0, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v1, :cond_22

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    if-nez v4, :cond_1f

    goto/16 :goto_167

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_22
    iget-object v0, p0, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    const/4 v1, 0x3

    const/4 v3, -0x1

    if-eqz v0, :cond_9a

    iget v0, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    new-array v4, v0, [I

    iput-object v4, p0, Ll6/l;->J:[I

    invoke-static {v4, v3}, Ljava/util/Arrays;->fill([II)V

    const/4 v3, 0x0

    :goto_32
    if-ge v3, v0, :cond_86

    const/4 v4, 0x0

    :goto_35
    iget-object v5, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v6, v5

    if-ge v4, v6, :cond_83

    aget-object v5, v5, v4

    invoke-virtual {v5}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v5

    invoke-static {v5}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v6, p0, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v6, v6, v3

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v6, v6, v2

    iget-object v7, v5, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v8, v6, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v7}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v9

    if-eq v9, v1, :cond_5e

    invoke-static {v8}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v5

    if-ne v9, v5, :cond_80

    goto :goto_7b

    :cond_5e
    invoke-static {v7, v8}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_65

    goto :goto_80

    :cond_65
    const-string v8, "application/cea-608"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_75

    const-string v8, "application/cea-708"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7b

    :cond_75
    iget v5, v5, Lcom/google/android/exoplayer2/Format;->D:I

    iget v6, v6, Lcom/google/android/exoplayer2/Format;->D:I

    if-ne v5, v6, :cond_80

    :cond_7b
    :goto_7b
    iget-object v5, p0, Ll6/l;->J:[I

    aput v4, v5, v3

    goto :goto_83

    :cond_80
    :goto_80
    add-int/lit8 v4, v4, 0x1

    goto :goto_35

    :cond_83
    :goto_83
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    :cond_86
    iget-object v0, p0, Ll6/l;->r:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_8c
    if-ge v2, v1, :cond_167

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ll6/k;

    invoke-virtual {v3}, Ll6/k;->c()V

    goto :goto_8c

    :cond_9a
    iget-object v0, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v0, v0

    const/4 v4, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x7

    const/4 v7, -0x1

    :goto_a1
    const/4 v8, 0x1

    const/4 v9, 0x2

    if-ge v5, v0, :cond_df

    iget-object v10, p0, Ll6/l;->u:[Ll6/l$b;

    aget-object v10, v10, v5

    invoke-virtual {v10}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v10

    invoke-static {v10}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v10, v10, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v10}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_ba

    const/4 v8, 0x2

    goto :goto_ca

    :cond_ba
    invoke-static {v10}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_c1

    goto :goto_ca

    :cond_c1
    invoke-static {v10}, Ld7/s;->k(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c9

    const/4 v8, 0x3

    goto :goto_ca

    :cond_c9
    const/4 v8, 0x7

    :goto_ca
    invoke-static {v8}, Ll6/l;->z(I)I

    move-result v9

    invoke-static {v6}, Ll6/l;->z(I)I

    move-result v10

    if-le v9, v10, :cond_d7

    move v7, v5

    move v6, v8

    goto :goto_dc

    :cond_d7
    if-ne v8, v6, :cond_dc

    if-eq v7, v3, :cond_dc

    const/4 v7, -0x1

    :cond_dc
    :goto_dc
    add-int/lit8 v5, v5, 0x1

    goto :goto_a1

    :cond_df
    iget-object v1, p0, Ll6/l;->c:Ll6/f;

    iget-object v1, v1, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget v4, v1, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    iput v3, p0, Ll6/l;->K:I

    new-array v3, v0, [I

    iput-object v3, p0, Ll6/l;->J:[I

    const/4 v3, 0x0

    :goto_ee
    if-ge v3, v0, :cond_f7

    iget-object v5, p0, Ll6/l;->J:[I

    aput v3, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_ee

    :cond_f7
    new-array v3, v0, [Lcom/google/android/exoplayer2/source/TrackGroup;

    const/4 v5, 0x0

    :goto_fa
    if-ge v5, v0, :cond_14e

    iget-object v10, p0, Ll6/l;->u:[Ll6/l$b;

    aget-object v10, v10, v5

    invoke-virtual {v10}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v10

    invoke-static {v10}, Ld7/a;->e(Ljava/lang/Object;)V

    if-ne v5, v7, :cond_12e

    new-array v11, v4, [Lcom/google/android/exoplayer2/Format;

    if-ne v4, v8, :cond_116

    aget-object v12, v1, v2

    invoke-virtual {v10, v12}, Lcom/google/android/exoplayer2/Format;->e(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;

    move-result-object v10

    aput-object v10, v11, v2

    goto :goto_124

    :cond_116
    const/4 v12, 0x0

    :goto_117
    if-ge v12, v4, :cond_124

    aget-object v13, v1, v12

    invoke-static {v13, v10, v8}, Ll6/l;->w(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/Format;

    move-result-object v13

    aput-object v13, v11, v12

    add-int/lit8 v12, v12, 0x1

    goto :goto_117

    :cond_124
    :goto_124
    new-instance v10, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v10, v11}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v10, v3, v5

    iput v5, p0, Ll6/l;->K:I

    goto :goto_14b

    :cond_12e
    if-ne v6, v9, :cond_13b

    iget-object v11, v10, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v11}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_13b

    iget-object v11, p0, Ll6/l;->e:Lcom/google/android/exoplayer2/Format;

    goto :goto_13c

    :cond_13b
    const/4 v11, 0x0

    :goto_13c
    new-instance v12, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-static {v11, v10, v2}, Ll6/l;->w(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Z)Lcom/google/android/exoplayer2/Format;

    move-result-object v10

    new-array v11, v8, [Lcom/google/android/exoplayer2/Format;

    aput-object v10, v11, v2

    invoke-direct {v12, v11}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v12, v3, v5

    :goto_14b
    add-int/lit8 v5, v5, 0x1

    goto :goto_fa

    :cond_14e
    invoke-virtual {p0, v3}, Ll6/l;->v([Lcom/google/android/exoplayer2/source/TrackGroup;)Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    iput-object v0, p0, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, p0, Ll6/l;->I:Ljava/util/Set;

    if-nez v0, :cond_159

    const/4 v2, 0x1

    :cond_159
    invoke-static {v2}, Ld7/a;->d(Z)V

    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object v0, p0, Ll6/l;->I:Ljava/util/Set;

    iput-boolean v8, p0, Ll6/l;->C:Z

    iget-object v0, p0, Ll6/l;->b:Ll6/j;

    invoke-virtual {v0}, Ll6/j;->m()V

    :cond_167
    :goto_167
    return-void
.end method

.method public final C()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ll6/l;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->a()V

    iget-object v0, p0, Ll6/l;->c:Ll6/f;

    iget-object v1, v0, Ll6/f;->m:Lg6/b;

    if-nez v1, :cond_19

    iget-object v1, v0, Ll6/f;->n:Landroid/net/Uri;

    if-eqz v1, :cond_18

    iget-boolean v2, v0, Ll6/f;->r:Z

    if-eqz v2, :cond_18

    iget-object v0, v0, Ll6/f;->g:Lm6/i;

    invoke-interface {v0, v1}, Lm6/i;->b(Landroid/net/Uri;)V

    :cond_18
    return-void

    :cond_19
    throw v1
.end method

.method public final D()V
    .registers 7

    iget-object v0, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_11

    aget-object v4, v0, v3

    iget-boolean v5, p0, Ll6/l;->Q:Z

    invoke-virtual {v4, v5}, Lg6/z;->B(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_11
    iput-boolean v2, p0, Ll6/l;->Q:Z

    return-void
.end method

.method public final E(JZ)Z
    .registers 8

    iput-wide p1, p0, Ll6/l;->O:J

    invoke-virtual {p0}, Ll6/l;->A()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    iput-wide p1, p0, Ll6/l;->P:J

    return v1

    :cond_c
    iget-boolean v0, p0, Ll6/l;->B:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_32

    if-nez p3, :cond_32

    iget-object p3, p0, Ll6/l;->u:[Ll6/l$b;

    array-length p3, p3

    const/4 v0, 0x0

    :goto_17
    if-ge v0, p3, :cond_31

    iget-object v3, p0, Ll6/l;->u:[Ll6/l$b;

    aget-object v3, v3, v0

    invoke-virtual {v3, p1, p2, v2}, Lg6/z;->E(JZ)Z

    move-result v3

    if-nez v3, :cond_2e

    iget-object v3, p0, Ll6/l;->N:[Z

    aget-boolean v3, v3, v0

    if-nez v3, :cond_32

    iget-boolean v3, p0, Ll6/l;->L:Z

    if-nez v3, :cond_2e

    goto :goto_32

    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    :cond_31
    return v2

    :cond_32
    :goto_32
    iput-wide p1, p0, Ll6/l;->P:J

    iput-boolean v2, p0, Ll6/l;->S:Z

    iget-object p1, p0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    iget-object p1, p0, Ll6/l;->i:Lc7/x;

    invoke-virtual {p1}, Lc7/x;->d()Z

    move-result p2

    if-eqz p2, :cond_58

    iget-boolean p2, p0, Ll6/l;->B:Z

    if-eqz p2, :cond_54

    iget-object p2, p0, Ll6/l;->u:[Ll6/l$b;

    array-length p3, p2

    :goto_4a
    if-ge v2, p3, :cond_54

    aget-object v0, p2, v2

    invoke-virtual {v0}, Lg6/z;->i()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    :cond_54
    invoke-virtual {p1}, Lc7/x;->b()V

    return v1

    :cond_58
    const/4 p2, 0x0

    iput-object p2, p1, Lc7/x;->c:Ljava/io/IOException;

    invoke-virtual {p0}, Ll6/l;->D()V

    return v1
.end method

.method public final a(Ll5/u;)V
    .registers 2

    return-void
.end method

.method public final b(II)Ll5/w;
    .registers 12

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v3, v2

    if-ge v1, v3, :cond_13

    iget-object v3, p0, Ll6/l;->v:[I

    aget v3, v3, v1

    if-ne v3, p1, :cond_10

    aget-object v1, v2, v1

    goto :goto_14

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_13
    const/4 v1, 0x0

    :goto_14
    if-nez v1, :cond_cb

    iget-boolean v1, p0, Ll6/l;->T:Z

    if-eqz v1, :cond_3b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unmapped track with id "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " of type "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HlsSampleStreamWrapper"

    invoke-static {p2, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ll5/g;

    invoke-direct {p1}, Ll5/g;-><init>()V

    return-object p1

    :cond_3b
    array-length v1, v2

    const/4 v2, 0x1

    if-eq p2, v2, :cond_42

    const/4 v3, 0x2

    if-ne p2, v3, :cond_43

    :cond_42
    const/4 v0, 0x1

    :cond_43
    new-instance v3, Ll6/l$b;

    iget-object v4, p0, Ll6/l;->q:Landroid/os/Handler;

    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v5

    iget-object v7, p0, Ll6/l;->g:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v8, p0, Ll6/l;->s:Ljava/util/Map;

    iget-object v4, p0, Ll6/l;->d:Lc7/m;

    iget-object v6, p0, Ll6/l;->f:Lcom/google/android/exoplayer2/drm/e;

    invoke-direct/range {v3 .. v8}, Ll6/l$b;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Ljava/util/Map;)V

    iget-wide v4, p0, Ll6/l;->O:J

    iput-wide v4, v3, Lg6/z;->u:J

    if-eqz v0, :cond_62

    iget-object v4, p0, Ll6/l;->V:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v4, v3, Ll6/l$b;->J:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-boolean v2, v3, Lg6/z;->A:Z

    :cond_62
    iget-wide v4, p0, Ll6/l;->U:J

    iget-wide v6, v3, Lg6/z;->G:J

    cmp-long v8, v6, v4

    if-eqz v8, :cond_6e

    iput-wide v4, v3, Lg6/z;->G:J

    iput-boolean v2, v3, Lg6/z;->A:Z

    :cond_6e
    iget-object v4, p0, Ll6/l;->W:Ll6/i;

    if-eqz v4, :cond_76

    iget v4, v4, Ll6/i;->k:I

    iput v4, v3, Lg6/z;->D:I

    :cond_76
    iput-object p0, v3, Lg6/z;->g:Lg6/z$c;

    iget-object v4, p0, Ll6/l;->v:[I

    add-int/lit8 v5, v1, 0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v4

    iput-object v4, p0, Ll6/l;->v:[I

    aput p1, v4, v1

    iget-object p1, p0, Ll6/l;->u:[Ll6/l$b;

    sget v4, Ld7/j0;->a:I

    array-length v4, p1

    add-int/2addr v4, v2

    invoke-static {p1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    array-length p1, p1

    aput-object v3, v2, p1

    check-cast v2, [Ll6/l$b;

    iput-object v2, p0, Ll6/l;->u:[Ll6/l$b;

    iget-object p1, p0, Ll6/l;->N:[Z

    invoke-static {p1, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object p1

    iput-object p1, p0, Ll6/l;->N:[Z

    aput-boolean v0, p1, v1

    iget-boolean p1, p0, Ll6/l;->L:Z

    or-int/2addr p1, v0

    iput-boolean p1, p0, Ll6/l;->L:Z

    iget-object p1, p0, Ll6/l;->w:Ljava/util/HashSet;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Ll6/l;->x:Landroid/util/SparseIntArray;

    invoke-virtual {p1, p2, v1}, Landroid/util/SparseIntArray;->append(II)V

    invoke-static {p2}, Ll6/l;->z(I)I

    move-result p1

    iget v0, p0, Ll6/l;->z:I

    invoke-static {v0}, Ll6/l;->z(I)I

    move-result v0

    if-le p1, v0, :cond_c2

    iput v1, p0, Ll6/l;->A:I

    iput p2, p0, Ll6/l;->z:I

    :cond_c2
    iget-object p1, p0, Ll6/l;->M:[Z

    invoke-static {p1, v5}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object p1

    iput-object p1, p0, Ll6/l;->M:[Z

    move-object v1, v3

    :cond_cb
    const/4 p1, 0x5

    if-ne p2, p1, :cond_de

    iget-object p1, p0, Ll6/l;->y:Ll6/l$a;

    if-nez p1, :cond_db

    new-instance p1, Ll6/l$a;

    iget p2, p0, Ll6/l;->k:I

    invoke-direct {p1, v1, p2}, Ll6/l$a;-><init>(Ll6/l$b;I)V

    iput-object p1, p0, Ll6/l;->y:Ll6/l$a;

    :cond_db
    iget-object p1, p0, Ll6/l;->y:Ll6/l$a;

    return-object p1

    :cond_de
    return-object v1
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v12, p6

    move-object/from16 v1, p1

    check-cast v1, Li6/e;

    instance-of v2, v1, Ll6/i;

    if-eqz v2, :cond_27

    move-object v3, v1

    check-cast v3, Ll6/i;

    iget-boolean v3, v3, Ll6/i;->K:Z

    if-nez v3, :cond_27

    instance-of v3, v12, Lc7/u$c;

    if-eqz v3, :cond_27

    move-object v3, v12

    check-cast v3, Lc7/u$c;

    iget v3, v3, Lc7/u$c;->b:I

    const/16 v4, 0x19a

    if-eq v3, v4, :cond_24

    const/16 v4, 0x194

    if-ne v3, v4, :cond_27

    :cond_24
    sget-object v1, Lc7/x;->d:Lc7/x$b;

    return-object v1

    :cond_27
    iget-object v3, v1, Li6/e;->i:Lc7/b0;

    iget-wide v3, v3, Lc7/b0;->b:J

    move v5, v2

    new-instance v2, Lg6/k;

    iget-object v6, v1, Li6/e;->i:Lc7/b0;

    iget-object v7, v6, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v6, v6, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v6}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-wide v6, v1, Li6/e;->g:J

    invoke-static {v6, v7}, Lc5/f;->c(J)J

    iget-wide v6, v1, Li6/e;->h:J

    invoke-static {v6, v7}, Lc5/f;->c(J)J

    new-instance v6, Lc7/w$c;

    move/from16 v7, p7

    invoke-direct {v6, v7, v12}, Lc7/w$c;-><init>(ILjava/io/IOException;)V

    iget-object v7, v0, Ll6/l;->c:Ll6/f;

    iget-object v8, v7, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-static {v8}, Lcom/google/android/exoplayer2/trackselection/d;->a(Lcom/google/android/exoplayer2/trackselection/b;)Lc7/w$a;

    move-result-object v8

    iget-object v14, v0, Ll6/l;->h:Lc7/w;

    move-object v9, v14

    check-cast v9, Lc7/s;

    invoke-virtual {v9, v8, v6}, Lc7/s;->a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;

    move-result-object v8

    if-eqz v8, :cond_76

    iget v11, v8, Lc7/w$b;->a:I

    const/4 v13, 0x2

    if-ne v11, v13, :cond_76

    iget-wide v10, v8, Lc7/w$b;->b:J

    iget-object v8, v7, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object v7, v7, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v13, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v7, v13}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v7

    invoke-interface {v8, v7}, Lb7/f;->h(I)I

    move-result v7

    invoke-interface {v8, v7, v10, v11}, Lcom/google/android/exoplayer2/trackselection/b;->c(IJ)Z

    move-result v7

    move v15, v7

    goto :goto_77

    :cond_76
    const/4 v15, 0x0

    :goto_77
    if-eqz v15, :cond_af

    if-eqz v5, :cond_aa

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_aa

    iget-object v3, v0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll6/i;

    if-ne v4, v1, :cond_93

    const/4 v10, 0x1

    goto :goto_94

    :cond_93
    const/4 v10, 0x0

    :goto_94
    invoke-static {v10}, Ld7/a;->d(Z)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a2

    iget-wide v3, v0, Ll6/l;->O:J

    iput-wide v3, v0, Ll6/l;->P:J

    goto :goto_aa

    :cond_a2
    invoke-static {v3}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll6/i;

    iput-boolean v5, v3, Ll6/i;->J:Z

    :cond_aa
    :goto_aa
    sget-object v3, Lc7/x;->e:Lc7/x$b;

    :goto_ac
    move-object/from16 v16, v3

    goto :goto_c7

    :cond_af
    invoke-virtual {v9, v6}, Lc7/s;->c(Lc7/w$c;)J

    move-result-wide v3

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v7, v3, v5

    if-eqz v7, :cond_c4

    new-instance v5, Lc7/x$b;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v3, v4}, Lc7/x$b;-><init>(IJ)V

    move-object v3, v5

    goto :goto_ac

    :cond_c4
    sget-object v3, Lc7/x;->f:Lc7/x$b;

    goto :goto_ac

    :goto_c7
    invoke-virtual/range {v16 .. v16}, Lc7/x$b;->a()Z

    move-result v17

    xor-int/lit8 v13, v17, 0x1

    iget v3, v1, Li6/e;->c:I

    iget-object v5, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v6, v1, Li6/e;->e:I

    iget-object v7, v1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v8, v1, Li6/e;->g:J

    iget-wide v10, v1, Li6/e;->h:J

    iget-object v1, v0, Ll6/l;->j:Lg6/u$a;

    iget v4, v0, Ll6/l;->a:I

    invoke-virtual/range {v1 .. v13}, Lg6/u$a;->i(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    if-nez v17, :cond_e8

    const/4 v1, 0x0

    iput-object v1, v0, Ll6/l;->t:Li6/e;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_e8
    if-eqz v15, :cond_f9

    iget-boolean v1, v0, Ll6/l;->C:Z

    if-nez v1, :cond_f4

    iget-wide v1, v0, Ll6/l;->O:J

    invoke-virtual {v0, v1, v2}, Ll6/l;->o(J)Z

    return-object v16

    :cond_f4
    iget-object v1, v0, Ll6/l;->b:Ll6/j;

    invoke-virtual {v1, v0}, Ll6/j;->a(Lg6/b0;)V

    :cond_f9
    return-object v16
.end method

.method public final e()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Ll6/l;->T:Z

    iget-object v0, p0, Ll6/l;->q:Landroid/os/Handler;

    iget-object v1, p0, Ll6/l;->p:Lah/o;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final g()J
    .registers 8

    iget-boolean v0, p0, Ll6/l;->S:Z

    if-eqz v0, :cond_7

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_7
    invoke-virtual {p0}, Ll6/l;->A()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-wide v0, p0, Ll6/l;->P:J

    return-wide v0

    :cond_10
    iget-wide v0, p0, Ll6/l;->O:J

    invoke-virtual {p0}, Ll6/l;->y()Ll6/i;

    move-result-object v2

    iget-boolean v3, v2, Ll6/i;->H:Z

    if-eqz v3, :cond_1b

    goto :goto_2d

    :cond_1b
    iget-object v2, p0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-le v3, v4, :cond_2c

    const/4 v3, 0x2

    invoke-static {v3, v2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll6/i;

    goto :goto_2d

    :cond_2c
    const/4 v2, 0x0

    :goto_2d
    if-eqz v2, :cond_35

    iget-wide v2, v2, Li6/e;->h:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_35
    iget-boolean v2, p0, Ll6/l;->B:Z

    if-eqz v2, :cond_4c

    iget-object v2, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3d
    if-ge v4, v3, :cond_4c

    aget-object v5, v2, v4

    invoke-virtual {v5}, Lg6/z;->n()J

    move-result-wide v5

    invoke-static {v0, v1, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_3d

    :cond_4c
    return-wide v0
.end method

.method public final i()J
    .registers 3

    invoke-virtual {p0}, Ll6/l;->A()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-wide v0, p0, Ll6/l;->P:J

    return-wide v0

    :cond_9
    iget-boolean v0, p0, Ll6/l;->S:Z

    if-eqz v0, :cond_10

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_10
    invoke-virtual {p0}, Ll6/l;->y()Ll6/i;

    move-result-object v0

    iget-wide v0, v0, Li6/e;->h:J

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Ll6/l;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    return v0
.end method

.method public final j()V
    .registers 5

    iget-object v0, p0, Ll6/l;->u:[Ll6/l$b;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lg6/z;->A()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 19

    check-cast p1, Li6/e;

    const/4 v0, 0x0

    iput-object v0, p0, Ll6/l;->t:Li6/e;

    new-instance v2, Lg6/k;

    iget-wide v0, p1, Li6/e;->a:J

    iget-object v0, p1, Li6/e;->i:Lc7/b0;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Ll6/l;->h:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p1, Li6/e;->c:I

    iget-object v5, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v6, p1, Li6/e;->e:I

    iget-object v7, p1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v8, p1, Li6/e;->g:J

    iget-wide v10, p1, Li6/e;->h:J

    iget-object v1, p0, Ll6/l;->j:Lg6/u$a;

    iget v4, p0, Ll6/l;->a:I

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    if-nez p6, :cond_42

    invoke-virtual {p0}, Ll6/l;->A()Z

    move-result p1

    if-nez p1, :cond_36

    iget p1, p0, Ll6/l;->D:I

    if-nez p1, :cond_39

    :cond_36
    invoke-virtual {p0}, Ll6/l;->D()V

    :cond_39
    iget p1, p0, Ll6/l;->D:I

    if-lez p1, :cond_42

    iget-object p1, p0, Ll6/l;->b:Ll6/j;

    invoke-virtual {p1, p0}, Ll6/j;->a(Lg6/b0;)V

    :cond_42
    return-void
.end method

.method public final o(J)Z
    .registers 59

    move-object/from16 v0, p0

    iget-boolean v1, v0, Ll6/l;->S:Z

    const/4 v2, 0x0

    if-nez v1, :cond_15

    iget-object v1, v0, Ll6/l;->i:Lc7/x;

    invoke-virtual {v1}, Lc7/x;->d()Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v1}, Lc7/x;->c()Z

    move-result v3

    if-eqz v3, :cond_19

    :cond_15
    const/16 v21, 0x0

    goto/16 :goto_527

    :cond_19
    invoke-virtual {v0}, Ll6/l;->A()Z

    move-result v3

    if-eqz v3, :cond_34

    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-wide v4, v0, Ll6/l;->P:J

    iget-object v6, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v7, v6

    const/4 v8, 0x0

    :goto_27
    if-ge v8, v7, :cond_32

    aget-object v9, v6, v8

    iget-wide v10, v0, Ll6/l;->P:J

    iput-wide v10, v9, Lg6/z;->u:J

    add-int/lit8 v8, v8, 0x1

    goto :goto_27

    :cond_32
    :goto_32
    move-object v11, v3

    goto :goto_4c

    :cond_34
    invoke-virtual {v0}, Ll6/l;->y()Ll6/i;

    move-result-object v3

    iget-boolean v4, v3, Ll6/i;->H:Z

    if-eqz v4, :cond_40

    iget-wide v3, v3, Li6/e;->h:J

    :goto_3e
    move-wide v4, v3

    goto :goto_49

    :cond_40
    iget-wide v4, v0, Ll6/l;->O:J

    iget-wide v6, v3, Li6/e;->g:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_3e

    :goto_49
    iget-object v3, v0, Ll6/l;->n:Ljava/util/List;

    goto :goto_32

    :goto_4c
    iget-object v13, v0, Ll6/l;->l:Ll6/f$b;

    const/4 v14, 0x0

    iput-object v14, v13, Ll6/f$b;->a:Li6/e;

    iput-boolean v2, v13, Ll6/f$b;->b:Z

    iput-object v14, v13, Ll6/f$b;->c:Landroid/net/Uri;

    iget-boolean v3, v0, Ll6/l;->C:Z

    if-nez v3, :cond_63

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_60

    goto :goto_63

    :cond_60
    const/16 v16, 0x0

    goto :goto_65

    :cond_63
    :goto_63
    const/16 v16, 0x1

    :goto_65
    iget-object v3, v0, Ll6/l;->c:Ll6/f;

    iget-object v6, v3, Ll6/f;->j:Lbg/g;

    iget-object v7, v3, Ll6/f;->e:[Landroid/net/Uri;

    iget-object v8, v3, Ll6/f;->g:Lm6/i;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_75

    move-object v9, v14

    goto :goto_7b

    :cond_75
    invoke-static {v11}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ll6/i;

    :goto_7b
    if-nez v9, :cond_7f

    const/4 v10, -0x1

    goto :goto_87

    :cond_7f
    iget-object v12, v3, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v10, v9, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v12, v10}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v10

    :goto_87
    sub-long v18, v4, p1

    iget-wide v14, v3, Ll6/f;->q:J

    move-object/from16 v22, v3

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v12, v14, v2

    if-eqz v12, :cond_99

    sub-long v14, v14, p1

    goto :goto_9a

    :cond_99
    move-wide v14, v2

    :goto_9a
    move-object/from16 v12, v22

    move-wide/from16 v22, v2

    if-eqz v9, :cond_c5

    iget-boolean v2, v12, Ll6/f;->o:Z

    if-nez v2, :cond_c5

    iget-wide v2, v9, Li6/e;->h:J

    move-wide/from16 p1, v2

    iget-wide v2, v9, Li6/e;->g:J

    sub-long v2, p1, v2

    move-wide/from16 p1, v2

    sub-long v2, v18, p1

    move-object/from16 v24, v6

    move-object/from16 v25, v7

    const-wide/16 v6, 0x0

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v18

    cmp-long v2, v14, v22

    if-eqz v2, :cond_c9

    sub-long v14, v14, p1

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v14

    goto :goto_c9

    :cond_c5
    move-object/from16 v24, v6

    move-object/from16 v25, v7

    :cond_c9
    :goto_c9
    invoke-virtual {v12, v9, v4, v5}, Ll6/f;->a(Ll6/i;J)[Li6/n;

    move-result-object v2

    iget-object v6, v12, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    move-object v3, v12

    move-object v12, v2

    move v2, v10

    move-wide/from16 v54, v14

    move-object v15, v8

    move-wide/from16 v7, v18

    move-object/from16 v14, v24

    move-wide/from16 v17, v4

    move-object v4, v9

    move-wide/from16 v9, v54

    const/4 v5, -0x1

    invoke-interface/range {v6 .. v12}, Lcom/google/android/exoplayer2/trackselection/b;->j(JJLjava/util/List;[Li6/n;)V

    iget-object v6, v3, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v6}, Lcom/google/android/exoplayer2/trackselection/b;->n()I

    move-result v11

    if-eq v2, v11, :cond_ed

    const/4 v5, 0x1

    :goto_eb
    const/4 v6, -0x1

    goto :goto_ef

    :cond_ed
    const/4 v5, 0x0

    goto :goto_eb

    :goto_ef
    aget-object v12, v25, v11

    invoke-interface {v15, v12}, Lm6/i;->h(Landroid/net/Uri;)Z

    move-result v7

    if-nez v7, :cond_109

    iput-object v12, v13, Ll6/f$b;->c:Landroid/net/Uri;

    iget-boolean v2, v3, Ll6/f;->r:Z

    iget-object v4, v3, Ll6/f;->n:Landroid/net/Uri;

    invoke-virtual {v12, v4}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v4

    and-int/2addr v2, v4

    iput-boolean v2, v3, Ll6/f;->r:Z

    iput-object v12, v3, Ll6/f;->n:Landroid/net/Uri;

    move-object v11, v1

    goto/16 :goto_46c

    :cond_109
    const/4 v7, 0x1

    const/4 v8, -0x1

    invoke-interface {v15, v7, v12}, Lm6/i;->g(ZLandroid/net/Uri;)Lm6/e;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v9, v6, Lm6/e;->h:J

    iget-boolean v7, v6, Lm6/f;->c:Z

    iput-boolean v7, v3, Ll6/f;->o:Z

    iget-boolean v7, v6, Lm6/e;->o:Z

    if-eqz v7, :cond_121

    move-wide/from16 v26, v9

    move-wide/from16 v8, v22

    goto :goto_12d

    :cond_121
    move-wide/from16 v26, v9

    iget-wide v8, v6, Lm6/e;->u:J

    add-long v8, v26, v8

    invoke-interface {v15}, Lm6/i;->c()J

    move-result-wide v28

    sub-long v8, v8, v28

    :goto_12d
    iput-wide v8, v3, Ll6/f;->q:J

    invoke-interface {v15}, Lm6/i;->c()J

    move-result-wide v7

    sub-long v7, v26, v7

    move/from16 v19, v11

    move-object/from16 p2, v12

    move-wide/from16 v9, v17

    const/4 v11, -0x1

    invoke-virtual/range {v3 .. v10}, Ll6/f;->c(Ll6/i;ZLm6/e;JJ)Landroid/util/Pair;

    move-result-object v12

    iget-object v11, v12, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v26

    iget-object v11, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    move v12, v2

    move-object/from16 p1, v3

    iget-wide v2, v6, Lm6/e;->k:J

    cmp-long v18, v26, v2

    if-gez v18, :cond_18d

    if-eqz v4, :cond_18d

    if-eqz v5, :cond_18d

    aget-object v2, v25, v12

    const/4 v7, 0x1

    invoke-interface {v15, v7, v2}, Lm6/i;->g(ZLandroid/net/Uri;)Lm6/e;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v7, v6, Lm6/e;->h:J

    invoke-interface {v15}, Lm6/i;->c()J

    move-result-wide v18

    sub-long v7, v7, v18

    const/4 v5, 0x0

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v10}, Ll6/f;->c(Ll6/i;ZLm6/e;JJ)Landroid/util/Pair;

    move-result-object v5

    iget-object v9, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v26

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    move v10, v12

    move-object v12, v2

    :goto_188
    move-wide/from16 p1, v7

    move-wide/from16 v7, v26

    goto :goto_195

    :cond_18d
    move-object/from16 v3, p1

    move-object/from16 v12, p2

    move v5, v11

    move/from16 v10, v19

    goto :goto_188

    :goto_195
    iget-object v2, v6, Lm6/f;->a:Ljava/lang/String;

    iget-boolean v9, v6, Lm6/f;->c:Z

    move-object v11, v1

    iget-wide v0, v6, Lm6/e;->k:J

    iget-object v15, v6, Lm6/e;->r:Lq9/r;

    cmp-long v18, v7, v0

    if-gez v18, :cond_1ab

    new-instance v0, Lg6/b;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    iput-object v0, v3, Ll6/f;->m:Lg6/b;

    goto/16 :goto_46c

    :cond_1ab
    move-wide/from16 v18, v0

    iget-object v0, v6, Lm6/e;->s:Lq9/r;

    move/from16 v24, v9

    move v1, v10

    sub-long v9, v7, v18

    long-to-int v10, v9

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v9

    const-wide/16 v25, 0x1

    if-ne v10, v9, :cond_1db

    const/4 v9, -0x1

    if-eq v5, v9, :cond_1c1

    goto :goto_1c2

    :cond_1c1
    const/4 v5, 0x0

    :goto_1c2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_1d7

    new-instance v9, Ll6/f$e;

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$d;

    invoke-direct {v9, v0, v7, v8, v5}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    move/from16 v27, v1

    move-object v0, v9

    goto :goto_230

    :cond_1d7
    move/from16 v27, v1

    :cond_1d9
    const/4 v0, 0x0

    goto :goto_230

    :cond_1db
    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lm6/e$c;

    move/from16 v27, v1

    const/4 v1, -0x1

    if-ne v5, v1, :cond_1ec

    new-instance v0, Ll6/f$e;

    invoke-direct {v0, v9, v7, v8, v1}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    goto :goto_230

    :cond_1ec
    iget-object v1, v9, Lm6/e$c;->m:Lq9/r;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_202

    new-instance v0, Ll6/f$e;

    iget-object v1, v9, Lm6/e$c;->m:Lq9/r;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/e$d;

    invoke-direct {v0, v1, v7, v8, v5}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    goto :goto_230

    :cond_202
    const/16 v20, 0x1

    add-int/lit8 v10, v10, 0x1

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_21b

    new-instance v0, Ll6/f$e;

    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/e$d;

    add-long v7, v7, v25

    const/4 v5, -0x1

    invoke-direct {v0, v1, v7, v8, v5}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    goto :goto_230

    :cond_21b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d9

    new-instance v1, Ll6/f$e;

    const/4 v5, 0x0

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$d;

    add-long v7, v7, v25

    invoke-direct {v1, v0, v7, v8, v5}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    move-object v0, v1

    :goto_230
    if-nez v0, :cond_26b

    iget-boolean v0, v6, Lm6/e;->o:Z

    if-nez v0, :cond_247

    iput-object v12, v13, Ll6/f$b;->c:Landroid/net/Uri;

    iget-boolean v0, v3, Ll6/f;->r:Z

    iget-object v1, v3, Ll6/f;->n:Landroid/net/Uri;

    invoke-virtual {v12, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    and-int/2addr v0, v1

    iput-boolean v0, v3, Ll6/f;->r:Z

    iput-object v12, v3, Ll6/f;->n:Landroid/net/Uri;

    goto/16 :goto_46c

    :cond_247
    if-nez v16, :cond_24f

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_251

    :cond_24f
    const/4 v7, 0x1

    goto :goto_267

    :cond_251
    new-instance v0, Ll6/f$e;

    invoke-static {v15}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/e$d;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v7, v5

    add-long v7, v18, v7

    sub-long v7, v7, v25

    const/4 v5, -0x1

    invoke-direct {v0, v1, v7, v8, v5}, Ll6/f$e;-><init>(Lm6/e$d;JI)V

    goto :goto_26b

    :goto_267
    iput-boolean v7, v13, Ll6/f$b;->b:Z

    goto/16 :goto_46c

    :cond_26b
    :goto_26b
    iget-boolean v1, v0, Ll6/f$e;->d:Z

    iget-object v5, v0, Ll6/f$e;->a:Lm6/e$d;

    const/4 v7, 0x0

    iput-boolean v7, v3, Ll6/f;->r:Z

    const/4 v7, 0x0

    iput-object v7, v3, Ll6/f;->n:Landroid/net/Uri;

    iget-object v7, v5, Lm6/e$d;->b:Lm6/e$c;

    iget-wide v8, v5, Lm6/e$d;->e:J

    if-eqz v7, :cond_287

    iget-object v7, v7, Lm6/e$d;->g:Ljava/lang/String;

    if-nez v7, :cond_280

    goto :goto_287

    :cond_280
    invoke-static {v2, v7}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    :goto_284
    move/from16 v10, v27

    goto :goto_289

    :cond_287
    :goto_287
    const/4 v7, 0x0

    goto :goto_284

    :goto_289
    invoke-virtual {v3, v7, v10}, Ll6/f;->d(Landroid/net/Uri;I)Ll6/f$a;

    move-result-object v15

    iput-object v15, v13, Ll6/f$b;->a:Li6/e;

    if-eqz v15, :cond_293

    goto/16 :goto_46c

    :cond_293
    iget-object v15, v5, Lm6/e$d;->g:Ljava/lang/String;

    if-nez v15, :cond_29b

    const/4 v15, 0x0

    :goto_298
    move/from16 v16, v1

    goto :goto_2a0

    :cond_29b
    invoke-static {v2, v15}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v15

    goto :goto_298

    :goto_2a0
    invoke-virtual {v3, v15, v10}, Ll6/f;->d(Landroid/net/Uri;I)Ll6/f$a;

    move-result-object v1

    iput-object v1, v13, Ll6/f$b;->a:Li6/e;

    if-eqz v1, :cond_2aa

    goto/16 :goto_46c

    :cond_2aa
    if-nez v4, :cond_2b3

    sget-object v1, Ll6/i;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    :goto_2ae
    move-wide/from16 v24, v8

    :cond_2b0
    const/16 v53, 0x0

    goto :goto_2e8

    :cond_2b3
    iget-object v1, v4, Ll6/i;->m:Landroid/net/Uri;

    invoke-virtual {v12, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c0

    iget-boolean v1, v4, Ll6/i;->H:Z

    if-eqz v1, :cond_2c0

    goto :goto_2ae

    :cond_2c0
    add-long v17, p1, v8

    instance-of v1, v5, Lm6/e$a;

    if-eqz v1, :cond_2d9

    move-object v1, v5

    check-cast v1, Lm6/e$a;

    iget-boolean v1, v1, Lm6/e$a;->l:Z

    if-nez v1, :cond_2d7

    iget v1, v0, Ll6/f$e;->c:I

    if-nez v1, :cond_2d4

    if-eqz v24, :cond_2d4

    goto :goto_2d7

    :cond_2d4
    const/16 v24, 0x0

    goto :goto_2d9

    :cond_2d7
    :goto_2d7
    const/16 v24, 0x1

    :cond_2d9
    :goto_2d9
    if-eqz v24, :cond_2e4

    move-wide/from16 v24, v8

    iget-wide v8, v4, Li6/e;->h:J

    cmp-long v1, v17, v8

    if-gez v1, :cond_2b0

    goto :goto_2e6

    :cond_2e4
    move-wide/from16 v24, v8

    :goto_2e6
    const/16 v53, 0x1

    :goto_2e8
    if-eqz v53, :cond_2ee

    if-eqz v16, :cond_2ee

    goto/16 :goto_46c

    :cond_2ee
    iget-object v1, v3, Ll6/f;->a:Ll6/h;

    iget-object v8, v3, Ll6/f;->b:Lc7/i;

    iget-object v9, v3, Ll6/f;->f:[Lcom/google/android/exoplayer2/Format;

    aget-object v28, v9, v10

    iget-object v9, v3, Ll6/f;->i:Ljava/util/List;

    iget-object v10, v3, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v10}, Lcom/google/android/exoplayer2/trackselection/b;->p()I

    move-result v35

    iget-object v10, v3, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v10}, Lcom/google/android/exoplayer2/trackselection/b;->g()Ljava/lang/Object;

    move-result-object v36

    iget-boolean v10, v3, Ll6/f;->k:Z

    iget-object v3, v3, Ll6/f;->d:Lcom/google/android/gms/internal/cast/h;

    if-nez v15, :cond_311

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v17, v1

    const/4 v1, 0x0

    goto :goto_31d

    :cond_311
    move-object/from16 v17, v1

    iget-object v1, v14, Lbg/g;->a:Ljava/lang/Object;

    check-cast v1, Ll6/e;

    invoke-virtual {v1, v15}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    :goto_31d
    if-nez v7, :cond_321

    const/4 v7, 0x0

    goto :goto_32b

    :cond_321
    iget-object v14, v14, Lbg/g;->a:Ljava/lang/Object;

    check-cast v14, Ll6/e;

    invoke-virtual {v14, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    :goto_32b
    sget-object v14, Ll6/i;->L:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object v41, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iget-object v14, v5, Lm6/e$d;->a:Ljava/lang/String;

    invoke-static {v2, v14}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v14

    move-object/from16 v34, v9

    move v15, v10

    iget-wide v9, v5, Lm6/e$d;->i:J

    move-wide/from16 v42, v9

    iget-wide v9, v5, Lm6/e$d;->j:J

    if-eqz v16, :cond_347

    const/16 v18, 0x8

    const/16 v47, 0x8

    :goto_344
    move-wide/from16 v44, v9

    goto :goto_34a

    :cond_347
    const/16 v47, 0x0

    goto :goto_344

    :goto_34a
    const-string v9, "The uri must be set."

    invoke-static {v14, v9}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v37, Lc7/l;

    const/16 v39, 0x1

    const/16 v40, 0x0

    const/16 v46, 0x0

    move-object/from16 v38, v14

    invoke-direct/range {v37 .. v47}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    if-eqz v1, :cond_361

    const/16 v29, 0x1

    goto :goto_363

    :cond_361
    const/16 v29, 0x0

    :goto_363
    if-eqz v29, :cond_36f

    iget-object v9, v5, Lm6/e$d;->h:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ll6/i;->f(Ljava/lang/String;)[B

    move-result-object v9

    goto :goto_370

    :cond_36f
    const/4 v9, 0x0

    :goto_370
    if-eqz v1, :cond_37d

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v10, Ll6/a;

    invoke-direct {v10, v8, v1, v9}, Ll6/a;-><init>(Lc7/i;[B[B)V

    move-object/from16 v26, v10

    goto :goto_37f

    :cond_37d
    move-object/from16 v26, v8

    :goto_37f
    iget-object v1, v5, Lm6/e$d;->b:Lm6/e$c;

    if-eqz v1, :cond_3be

    if-eqz v7, :cond_387

    const/4 v9, 0x1

    goto :goto_388

    :cond_387
    const/4 v9, 0x0

    :goto_388
    if-eqz v9, :cond_394

    iget-object v10, v1, Lm6/e$d;->h:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Ll6/i;->f(Ljava/lang/String;)[B

    move-result-object v10

    goto :goto_395

    :cond_394
    const/4 v10, 0x0

    :goto_395
    iget-object v14, v1, Lm6/e$d;->a:Ljava/lang/String;

    invoke-static {v2, v14}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v39

    new-instance v38, Lc7/l;

    move/from16 v47, v15

    iget-wide v14, v1, Lm6/e$d;->i:J

    iget-wide v1, v1, Lm6/e$d;->j:J

    move-wide/from16 v42, v1

    move-wide/from16 v40, v14

    invoke-direct/range {v38 .. v43}, Lc7/l;-><init>(Landroid/net/Uri;JJ)V

    if-eqz v7, :cond_3b6

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ll6/a;

    invoke-direct {v1, v8, v7, v10}, Ll6/a;-><init>(Lc7/i;[B[B)V

    move-object v7, v1

    goto :goto_3b7

    :cond_3b6
    move-object v7, v8

    :goto_3b7
    move-object/from16 v30, v7

    move/from16 v32, v9

    move-object/from16 v7, v38

    goto :goto_3c5

    :cond_3be
    move/from16 v47, v15

    const/4 v7, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x0

    :goto_3c5
    add-long v1, p1, v24

    iget-wide v8, v5, Lm6/e$d;->c:J

    add-long v39, v1, v8

    iget v6, v6, Lm6/e;->j:I

    iget v8, v5, Lm6/e$d;->d:I

    add-int/2addr v6, v8

    if-eqz v4, :cond_41a

    iget-object v8, v4, Ll6/i;->q:Lc7/l;

    if-eq v7, v8, :cond_3ef

    if-eqz v7, :cond_3ed

    if-eqz v8, :cond_3ed

    iget-object v9, v7, Lc7/l;->a:Landroid/net/Uri;

    iget-object v10, v8, Lc7/l;->a:Landroid/net/Uri;

    invoke-virtual {v9, v10}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3ed

    iget-wide v9, v7, Lc7/l;->e:J

    iget-wide v14, v8, Lc7/l;->e:J

    cmp-long v8, v9, v14

    if-nez v8, :cond_3ed

    goto :goto_3ef

    :cond_3ed
    const/4 v8, 0x0

    goto :goto_3f0

    :cond_3ef
    :goto_3ef
    const/4 v8, 0x1

    :goto_3f0
    iget-object v9, v4, Ll6/i;->m:Landroid/net/Uri;

    invoke-virtual {v12, v9}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3fe

    iget-boolean v9, v4, Ll6/i;->H:Z

    if-eqz v9, :cond_3fe

    const/4 v9, 0x1

    goto :goto_3ff

    :cond_3fe
    const/4 v9, 0x0

    :goto_3ff
    iget-object v10, v4, Ll6/i;->y:Lc6/a;

    iget-object v14, v4, Ll6/i;->z:Ld7/x;

    if-eqz v8, :cond_412

    if-eqz v9, :cond_412

    iget-boolean v8, v4, Ll6/i;->J:Z

    if-nez v8, :cond_412

    iget v8, v4, Ll6/i;->l:I

    if-ne v8, v6, :cond_412

    iget-object v4, v4, Ll6/i;->C:Ll6/b;

    goto :goto_413

    :cond_412
    const/4 v4, 0x0

    :goto_413
    move-object/from16 v50, v4

    move-object/from16 v51, v10

    move-object/from16 v52, v14

    goto :goto_428

    :cond_41a
    new-instance v10, Lc6/a;

    const/4 v4, 0x0

    invoke-direct {v10, v4}, Lc6/a;-><init>(Lc6/a$a;)V

    new-instance v14, Ld7/x;

    const/16 v8, 0xa

    invoke-direct {v14, v8}, Ld7/x;-><init>(I)V

    goto :goto_413

    :goto_428
    new-instance v24, Ll6/i;

    iget-wide v8, v0, Ll6/f$e;->b:J

    iget v0, v0, Ll6/f$e;->c:I

    const/16 v20, 0x1

    xor-int/lit8 v44, v16, 0x1

    iget-boolean v4, v5, Lm6/e$d;->k:Z

    iget-object v3, v3, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    check-cast v3, Landroid/util/SparseArray;

    invoke-virtual {v3, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ld7/g0;

    if-nez v10, :cond_44d

    new-instance v10, Ld7/g0;

    const-wide v14, 0x7ffffffffffffffeL

    invoke-direct {v10, v14, v15}, Ld7/g0;-><init>(J)V

    invoke-virtual {v3, v6, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_44d
    move-object/from16 v48, v10

    iget-object v3, v5, Lm6/e$d;->f:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move/from16 v43, v0

    move-object/from16 v49, v3

    move/from16 v46, v4

    move/from16 v45, v6

    move-object/from16 v31, v7

    move-wide/from16 v41, v8

    move-object/from16 v33, v12

    move-object/from16 v25, v17

    move-object/from16 v27, v37

    move-wide/from16 v37, v1

    invoke-direct/range {v24 .. v53}, Ll6/i;-><init>(Ll6/h;Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ZLc7/i;Lc7/l;ZLandroid/net/Uri;Ljava/util/List;ILjava/lang/Object;JJJIZIZZLd7/g0;Lcom/google/android/exoplayer2/drm/DrmInitData;Ll6/b;Lc6/a;Ld7/x;Z)V

    move-object/from16 v0, v24

    iput-object v0, v13, Ll6/f$b;->a:Li6/e;

    :goto_46c
    iget-boolean v0, v13, Ll6/f$b;->b:Z

    iget-object v1, v13, Ll6/f$b;->a:Li6/e;

    iget-object v2, v13, Ll6/f$b;->c:Landroid/net/Uri;

    if-eqz v0, :cond_481

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p0

    iput-wide v3, v0, Ll6/l;->P:J

    const/4 v7, 0x1

    iput-boolean v7, v0, Ll6/l;->S:Z

    return v7

    :cond_481
    move-object/from16 v0, p0

    if-nez v1, :cond_491

    if-eqz v2, :cond_15

    iget-object v1, v0, Ll6/l;->b:Ll6/j;

    iget-object v1, v1, Ll6/j;->b:Lm6/i;

    invoke-interface {v1, v2}, Lm6/i;->f(Landroid/net/Uri;)V

    const/16 v21, 0x0

    return v21

    :cond_491
    instance-of v2, v1, Ll6/i;

    if-eqz v2, :cond_4e9

    move-object v2, v1

    check-cast v2, Ll6/i;

    iput-object v2, v0, Ll6/l;->W:Ll6/i;

    iget-object v3, v2, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iput-object v3, v0, Ll6/l;->E:Lcom/google/android/exoplayer2/Format;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v3, v0, Ll6/l;->P:J

    iget-object v3, v0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v3, Lq9/r;->b:Lq9/r$b;

    new-instance v3, Lq9/r$a;

    invoke-direct {v3}, Lq9/r$a;-><init>()V

    iget-object v4, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v5, v4

    const/4 v6, 0x0

    :goto_4b5
    if-ge v6, v5, :cond_4c8

    aget-object v7, v4, v6

    iget v8, v7, Lg6/z;->r:I

    iget v7, v7, Lg6/z;->q:I

    add-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4b5

    :cond_4c8
    invoke-virtual {v3}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v3

    iput-object v0, v2, Ll6/i;->D:Ll6/l;

    iput-object v3, v2, Ll6/i;->I:Lq9/r;

    iget-object v3, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v4, v3

    const/4 v5, 0x0

    :goto_4d4
    if-ge v5, v4, :cond_4e9

    aget-object v6, v3, v5

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v7, v2, Ll6/i;->k:I

    iput v7, v6, Lg6/z;->D:I

    iget-boolean v7, v2, Ll6/i;->n:Z

    if-eqz v7, :cond_4e6

    const/4 v7, 0x1

    iput-boolean v7, v6, Lg6/z;->H:Z

    :cond_4e6
    add-int/lit8 v5, v5, 0x1

    goto :goto_4d4

    :cond_4e9
    iput-object v1, v0, Ll6/l;->t:Li6/e;

    iget v2, v1, Li6/e;->c:I

    iget-object v3, v0, Ll6/l;->h:Lc7/w;

    check-cast v3, Lc7/s;

    invoke-virtual {v3, v2}, Lc7/s;->b(I)I

    move-result v2

    invoke-virtual {v11, v1, v0, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    new-instance v2, Lg6/k;

    iget-object v3, v1, Li6/e;->b:Lc7/l;

    invoke-direct {v2, v3}, Lg6/k;-><init>(Lc7/l;)V

    iget v3, v1, Li6/e;->c:I

    iget-object v4, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v5, v1, Li6/e;->e:I

    iget-object v6, v1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v7, v1, Li6/e;->g:J

    iget-wide v9, v1, Li6/e;->h:J

    iget-object v1, v0, Ll6/l;->j:Lg6/u$a;

    iget v11, v0, Ll6/l;->a:I

    move-object/from16 v21, v1

    move-object/from16 v22, v2

    move/from16 v23, v3

    move-object/from16 v25, v4

    move/from16 v26, v5

    move-object/from16 v27, v6

    move-wide/from16 v28, v7

    move-wide/from16 v30, v9

    move/from16 v24, v11

    invoke-virtual/range {v21 .. v31}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    const/16 v20, 0x1

    return v20

    :goto_527
    return v21
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 18

    check-cast p1, Li6/e;

    const/4 v0, 0x0

    iput-object v0, p0, Ll6/l;->t:Li6/e;

    instance-of v0, p1, Ll6/f$a;

    if-eqz v0, :cond_2a

    move-object v0, p1

    check-cast v0, Ll6/f$a;

    iget-object v1, v0, Li6/k;->j:[B

    iget-object v2, p0, Ll6/l;->c:Ll6/f;

    iput-object v1, v2, Ll6/f;->l:[B

    iget-object v1, v2, Ll6/f;->j:Lbg/g;

    iget-object v2, v0, Li6/e;->b:Lc7/l;

    iget-object v2, v2, Lc7/l;->a:Landroid/net/Uri;

    iget-object v0, v0, Ll6/f$a;->l:[B

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lbg/g;->a:Ljava/lang/Object;

    check-cast v1, Ll6/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v2, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    :cond_2a
    new-instance v2, Lg6/k;

    iget-wide v0, p1, Li6/e;->a:J

    iget-object v0, p1, Li6/e;->i:Lc7/b0;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Ll6/l;->h:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p1, Li6/e;->c:I

    iget-object v5, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget v6, p1, Li6/e;->e:I

    iget-object v7, p1, Li6/e;->f:Ljava/lang/Object;

    iget-wide v8, p1, Li6/e;->g:J

    iget-wide v10, p1, Li6/e;->h:J

    iget-object v1, p0, Ll6/l;->j:Lg6/u$a;

    iget v4, p0, Ll6/l;->a:I

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->g(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    iget-boolean p1, p0, Ll6/l;->C:Z

    if-nez p1, :cond_59

    iget-wide v0, p0, Ll6/l;->O:J

    invoke-virtual {p0, v0, v1}, Ll6/l;->o(J)Z

    return-void

    :cond_59
    iget-object p1, p0, Ll6/l;->b:Ll6/j;

    invoke-virtual {p1, p0}, Ll6/j;->a(Lg6/b0;)V

    return-void
.end method

.method public final r()V
    .registers 3

    iget-object v0, p0, Ll6/l;->q:Landroid/os/Handler;

    iget-object v1, p0, Ll6/l;->o:Lcom/applovin/impl/a9;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final t(J)V
    .registers 8

    iget-object v0, p0, Ll6/l;->i:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->c()Z

    move-result v1

    if-nez v1, :cond_6d

    invoke-virtual {p0}, Ll6/l;->A()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_6d

    :cond_f
    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    iget-object v1, p0, Ll6/l;->c:Ll6/f;

    if-eqz v0, :cond_27

    iget-object p1, p0, Ll6/l;->t:Li6/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, v1, Ll6/f;->m:Lg6/b;

    if-eqz p1, :cond_21

    goto :goto_26

    :cond_21
    iget-object p1, v1, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_26
    return-void

    :cond_27
    iget-object v0, p0, Ll6/l;->n:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    :goto_2d
    const/4 v3, 0x2

    if-lez v2, :cond_41

    add-int/lit8 v4, v2, -0x1

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll6/i;

    invoke-virtual {v1, v4}, Ll6/f;->b(Ll6/i;)I

    move-result v4

    if-ne v4, v3, :cond_41

    add-int/lit8 v2, v2, -0x1

    goto :goto_2d

    :cond_41
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_4a

    invoke-virtual {p0, v2}, Ll6/l;->x(I)V

    :cond_4a
    iget-object v2, v1, Ll6/f;->m:Lg6/b;

    if-nez v2, :cond_5e

    iget-object v2, v1, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2}, Lb7/f;->length()I

    move-result v2

    if-ge v2, v3, :cond_57

    goto :goto_5e

    :cond_57
    iget-object v1, v1, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v1, p1, p2, v0}, Lcom/google/android/exoplayer2/trackselection/b;->l(JLjava/util/List;)I

    move-result p1

    goto :goto_62

    :cond_5e
    :goto_5e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    :goto_62
    iget-object p2, p0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_6d

    invoke-virtual {p0, p1}, Ll6/l;->x(I)V

    :cond_6d
    :goto_6d
    return-void
.end method

.method public final u()V
    .registers 2
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackGroups",
            "optionalTrackGroups"
        }
    .end annotation

    iget-boolean v0, p0, Ll6/l;->C:Z

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ll6/l;->I:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final v([Lcom/google/android/exoplayer2/source/TrackGroup;)Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    array-length v2, p1

    if-ge v1, v2, :cond_34

    aget-object v2, p1, v1

    iget v3, v2, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    new-array v3, v3, [Lcom/google/android/exoplayer2/Format;

    const/4 v4, 0x0

    :goto_c
    iget v5, v2, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-ge v4, v5, :cond_2a

    iget-object v5, v2, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v5, v5, v4

    iget-object v6, p0, Ll6/l;->f:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v6, v5}, Lcom/google/android/exoplayer2/drm/e;->c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v5}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v5

    iput-object v6, v5, Lcom/google/android/exoplayer2/Format$b;->D:Ljava/lang/Class;

    new-instance v6, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v6, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aput-object v6, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    :cond_2a
    new-instance v2, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v2, v3}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_34
    new-instance v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    return-object v0
.end method

.method public final x(I)V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Ll6/l;->i:Lc7/x;

    invoke-virtual {v1}, Lc7/x;->d()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v1}, Ld7/a;->d(Z)V

    move/from16 v1, p1

    :goto_f
    iget-object v3, v0, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, -0x1

    if-ge v1, v4, :cond_4e

    move v4, v1

    :goto_1a
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_2e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll6/i;

    iget-boolean v7, v7, Ll6/i;->n:Z

    if-eqz v7, :cond_2b

    goto :goto_48

    :cond_2b
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_2e
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll6/i;

    const/4 v7, 0x0

    :goto_35
    iget-object v8, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v8, v8

    if-ge v7, v8, :cond_4f

    invoke-virtual {v4, v7}, Ll6/i;->g(I)I

    move-result v8

    iget-object v9, v0, Ll6/l;->u:[Ll6/l$b;

    aget-object v9, v9, v7

    invoke-virtual {v9}, Lg6/z;->q()I

    move-result v9

    if-le v9, v8, :cond_4b

    :goto_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_4b
    add-int/lit8 v7, v7, 0x1

    goto :goto_35

    :cond_4e
    const/4 v1, -0x1

    :cond_4f
    if-ne v1, v6, :cond_52

    return-void

    :cond_52
    invoke-virtual {v0}, Ll6/l;->y()Ll6/i;

    move-result-object v4

    iget-wide v6, v4, Li6/e;->h:J

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll6/i;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-static {v3, v1, v8}, Ld7/j0;->J(Ljava/util/ArrayList;II)V

    const/4 v1, 0x0

    :goto_66
    iget-object v8, v0, Ll6/l;->u:[Ll6/l$b;

    array-length v8, v8

    if-ge v1, v8, :cond_79

    invoke-virtual {v4, v1}, Ll6/i;->g(I)I

    move-result v8

    iget-object v9, v0, Ll6/l;->u:[Ll6/l$b;

    aget-object v9, v9, v1

    invoke-virtual {v9, v8}, Lg6/z;->k(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_66

    :cond_79
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_84

    iget-wide v1, v0, Ll6/l;->O:J

    iput-wide v1, v0, Ll6/l;->P:J

    goto :goto_8c

    :cond_84
    invoke-static {v3}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll6/i;

    iput-boolean v2, v1, Ll6/i;->J:Z

    :goto_8c
    iput-boolean v5, v0, Ll6/l;->S:Z

    iget v10, v0, Ll6/l;->z:I

    iget-wide v1, v4, Li6/e;->g:J

    new-instance v8, Lg6/n;

    iget-object v3, v0, Ll6/l;->j:Lg6/u$a;

    invoke-virtual {v3, v1, v2}, Lg6/u$a;->a(J)J

    move-result-wide v14

    invoke-virtual {v3, v6, v7}, Lg6/u$a;->a(J)J

    move-result-wide v16

    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x3

    const/4 v13, 0x0

    invoke-direct/range {v8 .. v17}, Lg6/n;-><init>(IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    invoke-virtual {v3, v8}, Lg6/u$a;->n(Lg6/n;)V

    return-void
.end method

.method public final y()Ll6/i;
    .registers 3

    iget-object v0, p0, Ll6/l;->m:Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-static {v1, v0}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll6/i;

    return-object v0
.end method

###### Class l6.l.a (l6.l$a)
.class public final Ll6/l$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final f:Lcom/google/android/exoplayer2/Format;

.field public static final g:Lcom/google/android/exoplayer2/Format;


# instance fields
.field public final a:Ll6/l$b;

.field public final b:Lcom/google/android/exoplayer2/Format;

.field public c:Lcom/google/android/exoplayer2/Format;

.field public d:[B

.field public e:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "application/id3"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sput-object v1, Ll6/l$a;->f:Lcom/google/android/exoplayer2/Format;

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "application/x-emsg"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sput-object v1, Ll6/l$a;->g:Lcom/google/android/exoplayer2/Format;

    return-void
.end method

.method public constructor <init>(Ll6/l$b;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/l$a;->a:Ll6/l$b;

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1c

    const/4 p1, 0x3

    if-ne p2, p1, :cond_10

    sget-object p1, Ll6/l$a;->g:Lcom/google/android/exoplayer2/Format;

    iput-object p1, p0, Ll6/l$a;->b:Lcom/google/android/exoplayer2/Format;

    goto :goto_20

    :cond_10
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown metadataType: "

    invoke-static {p2, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    sget-object p1, Ll6/l$a;->f:Lcom/google/android/exoplayer2/Format;

    iput-object p1, p0, Ll6/l$a;->b:Lcom/google/android/exoplayer2/Format;

    :goto_20
    const/4 p1, 0x0

    new-array p2, p1, [B

    iput-object p2, p0, Ll6/l$a;->d:[B

    iput p1, p0, Ll6/l$a;->e:I

    return-void
.end method


# virtual methods
.method public final synthetic a(ILd7/x;)V
    .registers 3

    invoke-static {p0, p2, p1}, Landroidx/mediarouter/media/x;->a(Ll5/w;Ld7/x;I)V

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/Format;)V
    .registers 3

    iput-object p1, p0, Ll6/l$a;->c:Lcom/google/android/exoplayer2/Format;

    iget-object p1, p0, Ll6/l$a;->a:Ll6/l$b;

    iget-object v0, p0, Ll6/l$a;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {p1, v0}, Lg6/z;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 6

    iget v0, p0, Ll6/l$a;->e:I

    add-int/2addr v0, p1

    iget-object v1, p0, Ll6/l$a;->d:[B

    array-length v2, v1

    if-ge v2, v0, :cond_11

    div-int/lit8 v2, v0, 0x2

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Ll6/l$a;->d:[B

    :cond_11
    iget-object v0, p0, Ll6/l$a;->d:[B

    iget v1, p0, Ll6/l$a;->e:I

    invoke-virtual {p2, v1, v0, p1}, Ld7/x;->c(I[BI)V

    iget p2, p0, Ll6/l$a;->e:I

    add-int/2addr p2, p1

    iput p2, p0, Ll6/l$a;->e:I

    return-void
.end method

.method public final d(JIIILl5/w$a;)V
    .registers 16

    iget-object v0, p0, Ll6/l$a;->c:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Ll6/l$a;->e:I

    sub-int/2addr v0, p5

    sub-int p4, v0, p4

    iget-object v1, p0, Ll6/l$a;->d:[B

    invoke-static {v1, p4, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p4

    new-instance v1, Ld7/x;

    invoke-direct {v1, p4}, Ld7/x;-><init>([B)V

    iget-object p4, p0, Ll6/l$a;->d:[B

    const/4 v2, 0x0

    invoke-static {p4, v0, p4, v2, p5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput p5, p0, Ll6/l$a;->e:I

    iget-object p4, p0, Ll6/l$a;->c:Lcom/google/android/exoplayer2/Format;

    iget-object p4, p4, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v0, p0, Ll6/l$a;->b:Lcom/google/android/exoplayer2/Format;

    iget-object v2, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {p4, v2}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2e

    goto :goto_5a

    :cond_2e
    iget-object p4, p0, Ll6/l$a;->c:Lcom/google/android/exoplayer2/Format;

    iget-object p4, p4, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v2, "application/x-emsg"

    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const-string v2, "EmsgUnwrappingTrackOutput"

    if-eqz p4, :cond_89

    invoke-static {v1}, La6/a;->s(Ld7/x;)Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    move-result-object p4

    invoke-virtual {p4}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->p()Lcom/google/android/exoplayer2/Format;

    move-result-object v1

    if-eqz v1, :cond_6b

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0, v1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    new-instance v1, Ld7/x;

    invoke-virtual {p4}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->F()[B

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v1, p4}, Ld7/x;-><init>([B)V

    :goto_5a
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    iget-object v2, p0, Ll6/l$a;->a:Ll6/l$b;

    invoke-virtual {v2, v6, v1}, Lg6/z;->c(ILd7/x;)V

    move-wide v3, p1

    move v5, p3

    move v7, p5

    move-object v8, p6

    invoke-virtual/range {v2 .. v8}, Lg6/z;->d(JIIILl5/w$a;)V

    return-void

    :cond_6b
    invoke-virtual {p4}, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->p()Lcom/google/android/exoplayer2/Format;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Ignoring EMSG. Expected it to contain wrapped "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " but actual wrapped format: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_89
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Ignoring sample for unsupported format: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Ll6/l$a;->c:Lcom/google/android/exoplayer2/Format;

    iget-object p2, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final e(Lc7/g;IZ)I
    .registers 7

    iget v0, p0, Ll6/l$a;->e:I

    add-int/2addr v0, p2

    iget-object v1, p0, Ll6/l$a;->d:[B

    array-length v2, v1

    if-ge v2, v0, :cond_11

    div-int/lit8 v2, v0, 0x2

    add-int/2addr v2, v0

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Ll6/l$a;->d:[B

    :cond_11
    iget-object v0, p0, Ll6/l$a;->d:[B

    iget v1, p0, Ll6/l$a;->e:I

    invoke-interface {p1, v0, v1, p2}, Lc7/g;->read([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_26

    if-eqz p3, :cond_20

    const/4 p1, -0x1

    goto :goto_2b

    :cond_20
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_26
    iget p2, p0, Ll6/l$a;->e:I

    add-int/2addr p2, p1

    iput p2, p0, Ll6/l$a;->e:I

    :goto_2b
    return p1
.end method

###### Class l6.l.b (l6.l$b)
.class public final Ll6/l$b;
.super Lg6/z;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final I:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            ">;"
        }
    .end annotation
.end field

.field public J:Lcom/google/android/exoplayer2/drm/DrmInitData;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Ljava/util/Map;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object p5, p0, Ll6/l$b;->I:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final m(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;
    .registers 12

    iget-object v0, p0, Ll6/l$b;->J:Lcom/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    iget-object v0, p1, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    :goto_7
    if-eqz v0, :cond_16

    iget-object v1, p0, Ll6/l$b;->I:Ljava/util/Map;

    iget-object v2, v0, Lcom/google/android/exoplayer2/drm/DrmInitData;->c:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v1, :cond_16

    move-object v0, v1

    :cond_16
    iget-object v1, p1, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v2, 0x0

    if-nez v1, :cond_1d

    :goto_1b
    move-object v1, v2

    goto :goto_5e

    :cond_1d
    iget-object v3, v1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_22
    const/4 v7, -0x1

    if-ge v6, v4, :cond_3b

    aget-object v8, v3, v6

    instance-of v9, v8, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    if-eqz v9, :cond_38

    check-cast v8, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    const-string v9, "com.apple.streaming.transportStreamTimestamp"

    iget-object v8, v8, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;->b:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_38

    goto :goto_3c

    :cond_38
    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    :cond_3b
    const/4 v6, -0x1

    :goto_3c
    if-ne v6, v7, :cond_3f

    goto :goto_5e

    :cond_3f
    const/4 v1, 0x1

    if-ne v4, v1, :cond_43

    goto :goto_1b

    :cond_43
    add-int/lit8 v1, v4, -0x1

    new-array v1, v1, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    :goto_47
    if-ge v5, v4, :cond_58

    if-eq v5, v6, :cond_55

    if-ge v5, v6, :cond_4f

    move v2, v5

    goto :goto_51

    :cond_4f
    add-int/lit8 v2, v5, -0x1

    :goto_51
    aget-object v7, v3, v5

    aput-object v7, v1, v2

    :cond_55
    add-int/lit8 v5, v5, 0x1

    goto :goto_47

    :cond_58
    new-instance v2, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    goto :goto_1b

    :goto_5e
    iget-object v2, p1, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    if-ne v0, v2, :cond_66

    iget-object v2, p1, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eq v1, v2, :cond_74

    :cond_66
    invoke-virtual {p1}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object p1

    iput-object v0, p1, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v1, p1, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, p1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object p1, v0

    :cond_74
    invoke-super {p0, p1}, Lg6/z;->m(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;

    move-result-object p1

    return-object p1
.end method

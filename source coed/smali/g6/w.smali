###### Class g6.w (g6.w)
.class public final Lg6/w;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Ll5/j;
.implements Lc7/x$a;
.implements Lc7/x$e;
.implements Lg6/z$c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lg6/o;",
        "Ll5/j;",
        "Lc7/x$a<",
        "Lg6/w$a;",
        ">;",
        "Lc7/x$e;",
        "Lg6/z$c;"
    }
.end annotation


# static fields
.field public static final L:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final M:Lcom/google/android/exoplayer2/Format;


# instance fields
.field public A:I

.field public B:Z

.field public C:Z

.field public D:I

.field public E:J

.field public F:J

.field public G:J

.field public H:Z

.field public I:I

.field public J:Z

.field public K:Z

.field public final a:Landroid/net/Uri;

.field public final b:Lc7/i;

.field public final c:Lcom/google/android/exoplayer2/drm/e;

.field public final d:Lc7/w;

.field public final e:Lg6/u$a;

.field public final f:Lcom/google/android/exoplayer2/drm/d$a;

.field public final g:Lg6/x;

.field public final h:Lc7/m;

.field public final i:J

.field public final j:Lc7/x;

.field public final k:Lg6/c;

.field public final l:Ld7/e;

.field public final m:Landroidx/appcompat/widget/s0;

.field public final n:Lcom/applovin/impl/adview/r;

.field public final o:Landroid/os/Handler;

.field public p:Lg6/o$a;

.field public q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

.field public r:[Lg6/z;

.field public s:[Lg6/w$c;

.field public t:Z

.field public u:Z

.field public v:Z

.field public w:Lg6/w$d;

.field public x:Ll5/u;

.field public y:J

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "Icy-MetaData"

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lg6/w;->L:Ljava/util/Map;

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v1, "icy"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v1, "application/x-icy"

    iput-object v1, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    sput-object v1, Lg6/w;->M:Lcom/google/android/exoplayer2/Format;

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Lc7/i;Lg6/c;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lg6/x;Lc7/m;I)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w;->a:Landroid/net/Uri;

    iput-object p2, p0, Lg6/w;->b:Lc7/i;

    iput-object p4, p0, Lg6/w;->c:Lcom/google/android/exoplayer2/drm/e;

    iput-object p5, p0, Lg6/w;->f:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p6, p0, Lg6/w;->d:Lc7/w;

    iput-object p7, p0, Lg6/w;->e:Lg6/u$a;

    iput-object p8, p0, Lg6/w;->g:Lg6/x;

    iput-object p9, p0, Lg6/w;->h:Lc7/m;

    int-to-long p1, p10

    iput-wide p1, p0, Lg6/w;->i:J

    new-instance p1, Lc7/x;

    const-string p2, "ProgressiveMediaPeriod"

    invoke-direct {p1, p2}, Lc7/x;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lg6/w;->j:Lc7/x;

    iput-object p3, p0, Lg6/w;->k:Lg6/c;

    new-instance p1, Ld7/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w;->l:Ld7/e;

    new-instance p1, Landroidx/appcompat/widget/s0;

    const/4 p2, 0x3

    invoke-direct {p1, p0, p2}, Landroidx/appcompat/widget/s0;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lg6/w;->m:Landroidx/appcompat/widget/s0;

    new-instance p1, Lcom/applovin/impl/adview/r;

    const/16 p2, 0x8

    invoke-direct {p1, p0, p2}, Lcom/applovin/impl/adview/r;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lg6/w;->n:Lcom/applovin/impl/adview/r;

    const/4 p1, 0x0

    invoke-static {p1}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lg6/w;->o:Landroid/os/Handler;

    const/4 p1, 0x0

    new-array p2, p1, [Lg6/w$c;

    iput-object p2, p0, Lg6/w;->s:[Lg6/w$c;

    new-array p1, p1, [Lg6/z;

    iput-object p1, p0, Lg6/w;->r:[Lg6/z;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lg6/w;->G:J

    const-wide/16 p3, -0x1

    iput-wide p3, p0, Lg6/w;->E:J

    iput-wide p1, p0, Lg6/w;->y:J

    const/4 p1, 0x1

    iput p1, p0, Lg6/w;->A:I

    return-void
.end method


# virtual methods
.method public final A(I)V
    .registers 6

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v0, v0, Lg6/w$d;->b:[Z

    iget-boolean v1, p0, Lg6/w;->H:Z

    if-eqz v1, :cond_3e

    aget-boolean v0, v0, p1

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    aget-object p1, v0, p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lg6/z;->u(Z)Z

    move-result p1

    if-eqz p1, :cond_1b

    goto :goto_3e

    :cond_1b
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lg6/w;->G:J

    iput-boolean v0, p0, Lg6/w;->H:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/w;->C:Z

    iput-wide v1, p0, Lg6/w;->F:J

    iput v0, p0, Lg6/w;->I:I

    iget-object p1, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, p1

    const/4 v2, 0x0

    :goto_2c
    if-ge v2, v1, :cond_36

    aget-object v3, p1, v2

    invoke-virtual {v3, v0}, Lg6/z;->B(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_36
    iget-object p1, p0, Lg6/w;->p:Lg6/o$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method public final B(Lg6/w$c;)Lg6/z;
    .registers 8

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v0, v0

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v0, :cond_18

    iget-object v2, p0, Lg6/w;->s:[Lg6/w$c;

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Lg6/w$c;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    iget-object p1, p0, Lg6/w;->r:[Lg6/z;

    aget-object p1, p1, v1

    return-object p1

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_18
    iget-object v1, p0, Lg6/w;->o:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lg6/z;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lg6/w;->c:Lcom/google/android/exoplayer2/drm/e;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lg6/w;->h:Lc7/m;

    iget-object v5, p0, Lg6/w;->f:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-direct {v2, v4, v1, v3, v5}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object p0, v2, Lg6/z;->g:Lg6/z$c;

    iget-object v1, p0, Lg6/w;->s:[Lg6/w$c;

    add-int/lit8 v3, v0, 0x1

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lg6/w$c;

    aput-object p1, v1, v0

    sget p1, Ld7/j0;->a:I

    iput-object v1, p0, Lg6/w;->s:[Lg6/w$c;

    iget-object p1, p0, Lg6/w;->r:[Lg6/z;

    invoke-static {p1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lg6/z;

    aput-object v2, p1, v0

    iput-object p1, p0, Lg6/w;->r:[Lg6/z;

    return-object v2
.end method

.method public final C()V
    .registers 15

    new-instance v0, Lg6/w$a;

    iget-object v4, p0, Lg6/w;->k:Lg6/c;

    iget-object v6, p0, Lg6/w;->l:Ld7/e;

    iget-object v2, p0, Lg6/w;->a:Landroid/net/Uri;

    iget-object v3, p0, Lg6/w;->b:Lc7/i;

    move-object v5, p0

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lg6/w$a;-><init>(Lg6/w;Landroid/net/Uri;Lc7/i;Lg6/c;Lg6/w;Ld7/e;)V

    iget-boolean v2, v1, Lg6/w;->u:Z

    if-eqz v2, :cond_5d

    invoke-virtual {p0}, Lg6/w;->x()Z

    move-result v2

    invoke-static {v2}, Ld7/a;->d(Z)V

    iget-wide v2, v1, Lg6/w;->y:J

    const/4 v4, 0x1

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v7, v2, v5

    if-eqz v7, :cond_31

    iget-wide v7, v1, Lg6/w;->G:J

    cmp-long v9, v7, v2

    if-lez v9, :cond_31

    iput-boolean v4, v1, Lg6/w;->J:Z

    iput-wide v5, v1, Lg6/w;->G:J

    return-void

    :cond_31
    iget-object v2, v1, Lg6/w;->x:Ll5/u;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v7, v1, Lg6/w;->G:J

    invoke-interface {v2, v7, v8}, Ll5/u;->g(J)Ll5/u$a;

    move-result-object v2

    iget-object v2, v2, Ll5/u$a;->a:Ll5/v;

    iget-wide v2, v2, Ll5/v;->b:J

    iget-wide v7, v1, Lg6/w;->G:J

    iget-object v9, v0, Lg6/w$a;->f:Ll5/t;

    iput-wide v2, v9, Ll5/t;->a:J

    iput-wide v7, v0, Lg6/w$a;->i:J

    iput-boolean v4, v0, Lg6/w$a;->h:Z

    const/4 v2, 0x0

    iput-boolean v2, v0, Lg6/w$a;->m:Z

    iget-object v3, v1, Lg6/w;->r:[Lg6/z;

    array-length v4, v3

    :goto_50
    if-ge v2, v4, :cond_5b

    aget-object v7, v3, v2

    iget-wide v8, v1, Lg6/w;->G:J

    iput-wide v8, v7, Lg6/z;->u:J

    add-int/lit8 v2, v2, 0x1

    goto :goto_50

    :cond_5b
    iput-wide v5, v1, Lg6/w;->G:J

    :cond_5d
    invoke-virtual {p0}, Lg6/w;->v()I

    move-result v2

    iput v2, v1, Lg6/w;->I:I

    iget v2, v1, Lg6/w;->A:I

    iget-object v3, v1, Lg6/w;->d:Lc7/w;

    check-cast v3, Lc7/s;

    invoke-virtual {v3, v2}, Lc7/s;->b(I)I

    move-result v2

    iget-object v3, v1, Lg6/w;->j:Lc7/x;

    invoke-virtual {v3, v0, p0, v2}, Lc7/x;->f(Lc7/x$d;Lc7/x$a;I)J

    iget-object v2, v0, Lg6/w$a;->j:Lc7/l;

    new-instance v4, Lg6/k;

    invoke-direct {v4, v2}, Lg6/k;-><init>(Lc7/l;)V

    iget-wide v10, v0, Lg6/w$a;->i:J

    iget-wide v12, v1, Lg6/w;->y:J

    iget-object v3, v1, Lg6/w;->e:Lg6/u$a;

    const/4 v5, 0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v3 .. v13}, Lg6/u$a;->l(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-void
.end method

.method public final D()Z
    .registers 2

    iget-boolean v0, p0, Lg6/w;->C:Z

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lg6/w;->x()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    const/4 v0, 0x1

    return v0
.end method

.method public final a(Ll5/u;)V
    .registers 4

    new-instance v0, Lcom/applovin/impl/r9;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p1}, Lcom/applovin/impl/r9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lg6/w;->o:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b(II)Ll5/w;
    .registers 4

    new-instance p2, Lg6/w$c;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lg6/w$c;-><init>(IZ)V

    invoke-virtual {p0, p2}, Lg6/w;->B(Lg6/w$c;)Lg6/z;

    move-result-object p1

    return-object p1
.end method

.method public final c(J)J
    .registers 8

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v0, v0, Lg6/w$d;->b:[Z

    iget-object v1, p0, Lg6/w;->x:Ll5/u;

    invoke-interface {v1}, Ll5/u;->c()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_12

    :cond_10
    const-wide/16 p1, 0x0

    :goto_12
    const/4 v1, 0x0

    iput-boolean v1, p0, Lg6/w;->C:Z

    iput-wide p1, p0, Lg6/w;->F:J

    invoke-virtual {p0}, Lg6/w;->x()Z

    move-result v2

    if-eqz v2, :cond_20

    iput-wide p1, p0, Lg6/w;->G:J

    return-wide p1

    :cond_20
    iget v2, p0, Lg6/w;->A:I

    const/4 v3, 0x7

    if-eq v2, v3, :cond_41

    iget-object v2, p0, Lg6/w;->r:[Lg6/z;

    array-length v2, v2

    const/4 v3, 0x0

    :goto_29
    if-ge v3, v2, :cond_71

    iget-object v4, p0, Lg6/w;->r:[Lg6/z;

    aget-object v4, v4, v3

    invoke-virtual {v4, p1, p2, v1}, Lg6/z;->E(JZ)Z

    move-result v4

    if-nez v4, :cond_3e

    aget-boolean v4, v0, v3

    if-nez v4, :cond_41

    iget-boolean v4, p0, Lg6/w;->v:Z

    if-nez v4, :cond_3e

    goto :goto_41

    :cond_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_41
    :goto_41
    iput-boolean v1, p0, Lg6/w;->H:Z

    iput-wide p1, p0, Lg6/w;->G:J

    iput-boolean v1, p0, Lg6/w;->J:Z

    iget-object v0, p0, Lg6/w;->j:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v2

    if-eqz v2, :cond_60

    iget-object v2, p0, Lg6/w;->r:[Lg6/z;

    array-length v3, v2

    :goto_52
    if-ge v1, v3, :cond_5c

    aget-object v4, v2, v1

    invoke-virtual {v4}, Lg6/z;->i()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_52

    :cond_5c
    invoke-virtual {v0}, Lc7/x;->b()V

    return-wide p1

    :cond_60
    const/4 v2, 0x0

    iput-object v2, v0, Lc7/x;->c:Ljava/io/IOException;

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_67
    if-ge v3, v2, :cond_71

    aget-object v4, v0, v3

    invoke-virtual {v4, v1}, Lg6/z;->B(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_67

    :cond_71
    return-wide p1
.end method

.method public final d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v12, p6

    move-object/from16 v1, p1

    check-cast v1, Lg6/w$a;

    iget-wide v2, v0, Lg6/w;->E:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_14

    iget-wide v2, v1, Lg6/w$a;->k:J

    iput-wide v2, v0, Lg6/w;->E:J

    :cond_14
    iget-object v2, v1, Lg6/w$a;->b:Lc7/b0;

    new-instance v3, Lg6/k;

    iget-object v6, v2, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v2, v2, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v3, v2}, Lg6/k;-><init>(Ljava/util/Map;)V

    sget-object v2, Lc5/f;->a:Ljava/util/UUID;

    iget-object v14, v0, Lg6/w;->d:Lc7/w;

    move-object v2, v14

    check-cast v2, Lc7/s;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v12, Lc5/c1;

    const/4 v6, 0x1

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v2, :cond_4c

    instance-of v2, v12, Ljava/io/FileNotFoundException;

    if-nez v2, :cond_4c

    instance-of v2, v12, Lc7/u$a;

    if-nez v2, :cond_4c

    instance-of v2, v12, Lc7/x$g;

    if-eqz v2, :cond_40

    goto :goto_4c

    :cond_40
    add-int/lit8 v2, p7, -0x1

    mul-int/lit16 v2, v2, 0x3e8

    const/16 v9, 0x1388

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    int-to-long v9, v2

    goto :goto_4d

    :cond_4c
    :goto_4c
    move-wide v9, v7

    :goto_4d
    cmp-long v2, v9, v7

    if-nez v2, :cond_55

    sget-object v2, Lc7/x;->f:Lc7/x$b;

    :goto_53
    move-object v15, v2

    goto :goto_b1

    :cond_55
    invoke-virtual {v0}, Lg6/w;->v()I

    move-result v2

    iget v11, v0, Lg6/w;->I:I

    const/4 v13, 0x0

    if-le v2, v11, :cond_62

    const/4 v11, 0x1

    :goto_5f
    move-wide/from16 p1, v4

    goto :goto_64

    :cond_62
    const/4 v11, 0x0

    goto :goto_5f

    :goto_64
    iget-wide v4, v0, Lg6/w;->E:J

    cmp-long v15, v4, p1

    if-nez v15, :cond_a9

    iget-object v4, v0, Lg6/w;->x:Ll5/u;

    if-eqz v4, :cond_77

    invoke-interface {v4}, Ll5/u;->d()J

    move-result-wide v4

    cmp-long v15, v4, v7

    if-eqz v15, :cond_77

    goto :goto_a9

    :cond_77
    iget-boolean v2, v0, Lg6/w;->u:Z

    if-eqz v2, :cond_86

    invoke-virtual {v0}, Lg6/w;->D()Z

    move-result v2

    if-nez v2, :cond_86

    iput-boolean v6, v0, Lg6/w;->H:Z

    sget-object v2, Lc7/x;->e:Lc7/x$b;

    goto :goto_53

    :cond_86
    iget-boolean v2, v0, Lg6/w;->u:Z

    iput-boolean v2, v0, Lg6/w;->C:Z

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lg6/w;->F:J

    iput v13, v0, Lg6/w;->I:I

    iget-object v2, v0, Lg6/w;->r:[Lg6/z;

    array-length v7, v2

    const/4 v8, 0x0

    :goto_94
    if-ge v8, v7, :cond_9e

    aget-object v15, v2, v8

    invoke-virtual {v15, v13}, Lg6/z;->B(Z)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_94

    :cond_9e
    iget-object v2, v1, Lg6/w$a;->f:Ll5/t;

    iput-wide v4, v2, Ll5/t;->a:J

    iput-wide v4, v1, Lg6/w$a;->i:J

    iput-boolean v6, v1, Lg6/w$a;->h:Z

    iput-boolean v13, v1, Lg6/w$a;->m:Z

    goto :goto_ab

    :cond_a9
    :goto_a9
    iput v2, v0, Lg6/w;->I:I

    :goto_ab
    new-instance v2, Lc7/x$b;

    invoke-direct {v2, v11, v9, v10}, Lc7/x$b;-><init>(IJ)V

    goto :goto_53

    :goto_b1
    invoke-virtual {v15}, Lc7/x$b;->a()Z

    move-result v16

    xor-int/lit8 v13, v16, 0x1

    iget-wide v8, v1, Lg6/w$a;->i:J

    iget-wide v10, v0, Lg6/w;->y:J

    iget-object v1, v0, Lg6/w;->e:Lg6/u$a;

    move-object v2, v3

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v13}, Lg6/u$a;->i(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJLjava/io/IOException;Z)V

    if-nez v16, :cond_cb

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_cb
    return-object v15
.end method

.method public final e()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg6/w;->t:Z

    iget-object v0, p0, Lg6/w;->o:Landroid/os/Handler;

    iget-object v1, p0, Lg6/w;->m:Landroidx/appcompat/widget/s0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 13

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->x:Ll5/u;

    invoke-interface {v0}, Ll5/u;->c()Z

    move-result v0

    if-nez v0, :cond_e

    const-wide/16 p1, 0x0

    return-wide p1

    :cond_e
    iget-object v0, p0, Lg6/w;->x:Ll5/u;

    invoke-interface {v0, p1, p2}, Ll5/u;->g(J)Ll5/u$a;

    move-result-object v0

    iget-object v1, v0, Ll5/u$a;->a:Ll5/v;

    iget-wide v5, v1, Ll5/v;->a:J

    iget-object v0, v0, Ll5/u$a;->b:Ll5/v;

    iget-wide v7, v0, Ll5/v;->a:J

    move-wide v3, p1

    move-object v2, p3

    invoke-virtual/range {v2 .. v8}, Lc5/m1;->a(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final g()J
    .registers 12

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v0, v0, Lg6/w$d;->b:[Z

    iget-boolean v1, p0, Lg6/w;->J:Z

    const-wide/high16 v2, -0x8000000000000000L

    if-eqz v1, :cond_e

    return-wide v2

    :cond_e
    invoke-virtual {p0}, Lg6/w;->x()Z

    move-result v1

    if-eqz v1, :cond_17

    iget-wide v0, p0, Lg6/w;->G:J

    return-wide v0

    :cond_17
    iget-boolean v1, p0, Lg6/w;->v:Z

    const-wide v4, 0x7fffffffffffffffL

    if-eqz v1, :cond_48

    iget-object v1, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v1

    const/4 v6, 0x0

    move-wide v7, v4

    :goto_25
    if-ge v6, v1, :cond_49

    aget-boolean v9, v0, v6

    if-eqz v9, :cond_45

    iget-object v9, p0, Lg6/w;->r:[Lg6/z;

    aget-object v9, v9, v6

    monitor-enter v9

    :try_start_30
    iget-boolean v10, v9, Lg6/z;->x:Z
    :try_end_32
    .catchall {:try_start_30 .. :try_end_32} :catchall_42

    monitor-exit v9

    if-nez v10, :cond_45

    iget-object v9, p0, Lg6/w;->r:[Lg6/z;

    aget-object v9, v9, v6

    invoke-virtual {v9}, Lg6/z;->n()J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    goto :goto_45

    :catchall_42
    move-exception v0

    :try_start_43
    monitor-exit v9
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    throw v0

    :cond_45
    :goto_45
    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    :cond_48
    move-wide v7, v4

    :cond_49
    cmp-long v0, v7, v4

    if-nez v0, :cond_51

    invoke-virtual {p0}, Lg6/w;->w()J

    move-result-wide v7

    :cond_51
    cmp-long v0, v7, v2

    if-nez v0, :cond_58

    iget-wide v0, p0, Lg6/w;->F:J

    return-wide v0

    :cond_58
    return-wide v7
.end method

.method public final h(Lg6/o$a;J)V
    .registers 4

    iput-object p1, p0, Lg6/w;->p:Lg6/o$a;

    iget-object p1, p0, Lg6/w;->l:Ld7/e;

    invoke-virtual {p1}, Ld7/e;->b()Z

    invoke-virtual {p0}, Lg6/w;->C()V

    return-void
.end method

.method public final i()J
    .registers 3

    iget v0, p0, Lg6/w;->D:I

    if-nez v0, :cond_7

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    :cond_7
    invoke-virtual {p0}, Lg6/w;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 3

    iget-object v0, p0, Lg6/w;->j:Lc7/x;

    invoke-virtual {v0}, Lc7/x;->d()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lg6/w;->l:Ld7/e;

    monitor-enter v0

    :try_start_b
    iget-boolean v1, v0, Ld7/e;->a:Z
    :try_end_d
    .catchall {:try_start_b .. :try_end_d} :catchall_12

    monitor-exit v0

    if-eqz v1, :cond_15

    const/4 v0, 0x1

    return v0

    :catchall_12
    move-exception v1

    :try_start_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v1

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public final j()V
    .registers 5

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-virtual {v3}, Lg6/z;->A()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    iget-object v0, p0, Lg6/w;->k:Lg6/c;

    iget-object v1, v0, Lg6/c;->b:Ll5/h;

    const/4 v2, 0x0

    if-eqz v1, :cond_1a

    invoke-interface {v1}, Ll5/h;->release()V

    iput-object v2, v0, Lg6/c;->b:Ll5/h;

    :cond_1a
    iput-object v2, v0, Lg6/c;->c:Ll5/e;

    return-void
.end method

.method public final k()J
    .registers 3

    iget-boolean v0, p0, Lg6/w;->C:Z

    if-eqz v0, :cond_16

    iget-boolean v0, p0, Lg6/w;->J:Z

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lg6/w;->v()I

    move-result v0

    iget v1, p0, Lg6/w;->I:I

    if-le v0, v1, :cond_16

    :cond_10
    const/4 v0, 0x0

    iput-boolean v0, p0, Lg6/w;->C:Z

    iget-wide v0, p0, Lg6/w;->F:J

    return-wide v0

    :cond_16
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 15

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v1, v0, Lg6/w$d;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, v0, Lg6/w$d;->c:[Z

    iget v2, p0, Lg6/w;->D:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_d
    array-length v5, p1

    const/4 v6, 0x1

    if-ge v4, v5, :cond_33

    aget-object v5, p3, v4

    if-eqz v5, :cond_30

    aget-object v7, p1, v4

    if-eqz v7, :cond_1d

    aget-boolean v7, p2, v4

    if-nez v7, :cond_30

    :cond_1d
    check-cast v5, Lg6/w$b;

    iget v5, v5, Lg6/w$b;->a:I

    aget-boolean v7, v0, v5

    invoke-static {v7}, Ld7/a;->d(Z)V

    iget v7, p0, Lg6/w;->D:I

    sub-int/2addr v7, v6

    iput v7, p0, Lg6/w;->D:I

    aput-boolean v3, v0, v5

    const/4 v5, 0x0

    aput-object v5, p3, v4

    :cond_30
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_33
    iget-boolean p2, p0, Lg6/w;->B:Z

    if-eqz p2, :cond_3d

    if-nez v2, :cond_3b

    :goto_39
    const/4 p2, 0x1

    goto :goto_44

    :cond_3b
    const/4 p2, 0x0

    goto :goto_44

    :cond_3d
    const-wide/16 v4, 0x0

    cmp-long p2, p5, v4

    if-eqz p2, :cond_3b

    goto :goto_39

    :goto_44
    const/4 v2, 0x0

    :goto_45
    array-length v4, p1

    if-ge v2, v4, :cond_9e

    aget-object v4, p3, v2

    if-nez v4, :cond_9b

    aget-object v4, p1, v2

    if-eqz v4, :cond_9b

    invoke-interface {v4}, Lb7/f;->length()I

    move-result v5

    if-ne v5, v6, :cond_58

    const/4 v5, 0x1

    goto :goto_59

    :cond_58
    const/4 v5, 0x0

    :goto_59
    invoke-static {v5}, Ld7/a;->d(Z)V

    invoke-interface {v4, v3}, Lb7/f;->e(I)I

    move-result v5

    if-nez v5, :cond_64

    const/4 v5, 0x1

    goto :goto_65

    :cond_64
    const/4 v5, 0x0

    :goto_65
    invoke-static {v5}, Ld7/a;->d(Z)V

    invoke-interface {v4}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v4

    aget-boolean v5, v0, v4

    xor-int/2addr v5, v6

    invoke-static {v5}, Ld7/a;->d(Z)V

    iget v5, p0, Lg6/w;->D:I

    add-int/2addr v5, v6

    iput v5, p0, Lg6/w;->D:I

    aput-boolean v6, v0, v4

    new-instance v5, Lg6/w$b;

    invoke-direct {v5, p0, v4}, Lg6/w$b;-><init>(Lg6/w;I)V

    aput-object v5, p3, v2

    aput-boolean v6, p4, v2

    if-nez p2, :cond_9b

    iget-object p2, p0, Lg6/w;->r:[Lg6/z;

    aget-object p2, p2, v4

    invoke-virtual {p2, p5, p6, v6}, Lg6/z;->E(JZ)Z

    move-result v4

    if-nez v4, :cond_9a

    invoke-virtual {p2}, Lg6/z;->q()I

    move-result p2

    if-eqz p2, :cond_9a

    const/4 p2, 0x1

    goto :goto_9b

    :cond_9a
    const/4 p2, 0x0

    :cond_9b
    :goto_9b
    add-int/lit8 v2, v2, 0x1

    goto :goto_45

    :cond_9e
    iget p1, p0, Lg6/w;->D:I

    if-nez p1, :cond_cd

    iput-boolean v3, p0, Lg6/w;->H:Z

    iput-boolean v3, p0, Lg6/w;->C:Z

    iget-object p1, p0, Lg6/w;->j:Lc7/x;

    invoke-virtual {p1}, Lc7/x;->d()Z

    move-result p2

    if-eqz p2, :cond_bf

    iget-object p2, p0, Lg6/w;->r:[Lg6/z;

    array-length p3, p2

    :goto_b1
    if-ge v3, p3, :cond_bb

    aget-object p4, p2, v3

    invoke-virtual {p4}, Lg6/z;->i()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_b1

    :cond_bb
    invoke-virtual {p1}, Lc7/x;->b()V

    goto :goto_df

    :cond_bf
    iget-object p1, p0, Lg6/w;->r:[Lg6/z;

    array-length p2, p1

    const/4 p3, 0x0

    :goto_c3
    if-ge p3, p2, :cond_df

    aget-object p4, p1, p3

    invoke-virtual {p4, v3}, Lg6/z;->B(Z)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_c3

    :cond_cd
    if-eqz p2, :cond_df

    invoke-virtual {p0, p5, p6}, Lg6/w;->c(J)J

    move-result-wide p5

    :goto_d3
    array-length p1, p3

    if-ge v3, p1, :cond_df

    aget-object p1, p3, v3

    if-eqz p1, :cond_dc

    aput-boolean v6, p4, v3

    :cond_dc
    add-int/lit8 v3, v3, 0x1

    goto :goto_d3

    :cond_df
    :goto_df
    iput-boolean v6, p0, Lg6/w;->B:Z

    return-wide p5
.end method

.method public final m(Lc7/x$d;JJZ)V
    .registers 19

    check-cast p1, Lg6/w$a;

    iget-object v0, p1, Lg6/w$a;->b:Lc7/b0;

    new-instance v2, Lg6/k;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Lg6/w;->d:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v8, p1, Lg6/w$a;->i:J

    iget-wide v10, p0, Lg6/w;->y:J

    iget-object v1, p0, Lg6/w;->e:Lg6/u$a;

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->d(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    if-nez p6, :cond_49

    iget-wide v0, p0, Lg6/w;->E:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_2e

    iget-wide v0, p1, Lg6/w$a;->k:J

    iput-wide v0, p0, Lg6/w;->E:J

    :cond_2e
    iget-object p1, p0, Lg6/w;->r:[Lg6/z;

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_33
    if-ge v2, v0, :cond_3d

    aget-object v3, p1, v2

    invoke-virtual {v3, v1}, Lg6/z;->B(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_33

    :cond_3d
    iget p1, p0, Lg6/w;->D:I

    if-lez p1, :cond_49

    iget-object p1, p0, Lg6/w;->p:Lg6/o$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_49
    return-void
.end method

.method public final n()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lg6/w;->A:I

    iget-object v1, p0, Lg6/w;->d:Lc7/w;

    check-cast v1, Lc7/s;

    invoke-virtual {v1, v0}, Lc7/s;->b(I)I

    move-result v0

    iget-object v1, p0, Lg6/w;->j:Lc7/x;

    iget-object v2, v1, Lc7/x;->c:Ljava/io/IOException;

    if-nez v2, :cond_36

    iget-object v1, v1, Lc7/x;->b:Lc7/x$c;

    if-eqz v1, :cond_24

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_1a

    iget v0, v1, Lc7/x$c;->a:I

    :cond_1a
    iget-object v2, v1, Lc7/x$c;->e:Ljava/io/IOException;

    if-eqz v2, :cond_24

    iget v1, v1, Lc7/x$c;->f:I

    if-gt v1, v0, :cond_23

    goto :goto_24

    :cond_23
    throw v2

    :cond_24
    :goto_24
    iget-boolean v0, p0, Lg6/w;->J:Z

    if-eqz v0, :cond_35

    iget-boolean v0, p0, Lg6/w;->u:Z

    if-eqz v0, :cond_2d

    goto :goto_35

    :cond_2d
    const-string v0, "Loading finished before preparation is complete."

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_35
    :goto_35
    return-void

    :cond_36
    throw v2
.end method

.method public final o(J)Z
    .registers 3

    iget-boolean p1, p0, Lg6/w;->J:Z

    if-nez p1, :cond_2b

    iget-object p1, p0, Lg6/w;->j:Lc7/x;

    invoke-virtual {p1}, Lc7/x;->c()Z

    move-result p2

    if-nez p2, :cond_2b

    iget-boolean p2, p0, Lg6/w;->H:Z

    if-nez p2, :cond_2b

    iget-boolean p2, p0, Lg6/w;->u:Z

    if-eqz p2, :cond_19

    iget p2, p0, Lg6/w;->D:I

    if-nez p2, :cond_19

    goto :goto_2b

    :cond_19
    iget-object p2, p0, Lg6/w;->l:Ld7/e;

    invoke-virtual {p2}, Ld7/e;->b()Z

    move-result p2

    invoke-virtual {p1}, Lc7/x;->d()Z

    move-result p1

    if-nez p1, :cond_2a

    invoke-virtual {p0}, Lg6/w;->C()V

    const/4 p1, 0x1

    return p1

    :cond_2a
    return p2

    :cond_2b
    :goto_2b
    const/4 p1, 0x0

    return p1
.end method

.method public final p(Lc7/x$d;JJ)V
    .registers 18

    check-cast p1, Lg6/w$a;

    iget-wide v0, p0, Lg6/w;->y:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_2e

    iget-object v0, p0, Lg6/w;->x:Ll5/u;

    if-eqz v0, :cond_2e

    invoke-interface {v0}, Ll5/u;->c()Z

    move-result v0

    invoke-virtual {p0}, Lg6/w;->w()J

    move-result-wide v1

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v5, v1, v3

    if-nez v5, :cond_22

    const-wide/16 v1, 0x0

    goto :goto_25

    :cond_22
    const-wide/16 v3, 0x2710

    add-long/2addr v1, v3

    :goto_25
    iput-wide v1, p0, Lg6/w;->y:J

    iget-object v3, p0, Lg6/w;->g:Lg6/x;

    iget-boolean v4, p0, Lg6/w;->z:Z

    invoke-virtual {v3, v1, v2, v0, v4}, Lg6/x;->w(JZZ)V

    :cond_2e
    iget-object v0, p1, Lg6/w$a;->b:Lc7/b0;

    new-instance v2, Lg6/k;

    iget-object v1, v0, Lc7/b0;->c:Landroid/net/Uri;

    iget-object v0, v0, Lc7/b0;->d:Ljava/util/Map;

    invoke-direct {v2, v0}, Lg6/k;-><init>(Ljava/util/Map;)V

    iget-object v0, p0, Lg6/w;->d:Lc7/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v8, p1, Lg6/w$a;->i:J

    iget-wide v10, p0, Lg6/w;->y:J

    iget-object v1, p0, Lg6/w;->e:Lg6/u$a;

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v11}, Lg6/u$a;->g(Lg6/k;IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    iget-wide v0, p0, Lg6/w;->E:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-nez v4, :cond_58

    iget-wide v0, p1, Lg6/w$a;->k:J

    iput-wide v0, p0, Lg6/w;->E:J

    :cond_58
    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/w;->J:Z

    iget-object p1, p0, Lg6/w;->p:Lg6/o$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v0, v0, Lg6/w$d;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-object v0
.end method

.method public final r()V
    .registers 3

    iget-object v0, p0, Lg6/w;->o:Landroid/os/Handler;

    iget-object v1, p0, Lg6/w;->m:Landroidx/appcompat/widget/s0;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final s(JZ)V
    .registers 9

    invoke-virtual {p0}, Lg6/w;->u()V

    invoke-virtual {p0}, Lg6/w;->x()Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_20

    :cond_a
    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v0, v0, Lg6/w$d;->c:[Z

    iget-object v1, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v1

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_20

    iget-object v3, p0, Lg6/w;->r:[Lg6/z;

    aget-object v3, v3, v2

    aget-boolean v4, v0, v2

    invoke-virtual {v3, p1, p2, p3, v4}, Lg6/z;->h(JZZ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_20
    :goto_20
    return-void
.end method

.method public final t(J)V
    .registers 3

    return-void
.end method

.method public final u()V
    .registers 2
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "trackState",
            "seekMap"
        }
    .end annotation

    iget-boolean v0, p0, Lg6/w;->u:Z

    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lg6/w;->x:Ll5/u;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final v()I
    .registers 7

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v2, v1, :cond_12

    aget-object v4, v0, v2

    iget v5, v4, Lg6/z;->r:I

    iget v4, v4, Lg6/z;->q:I

    add-int/2addr v5, v4

    add-int/2addr v3, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_12
    return v3
.end method

.method public final w()J
    .registers 8

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v0

    const-wide/high16 v2, -0x8000000000000000L

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v1, :cond_15

    aget-object v5, v0, v4

    invoke-virtual {v5}, Lg6/z;->n()J

    move-result-wide v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_15
    return-wide v2
.end method

.method public final x()Z
    .registers 6

    iget-wide v0, p0, Lg6/w;->G:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final y()V
    .registers 14

    iget-boolean v0, p0, Lg6/w;->K:Z

    if-nez v0, :cond_f2

    iget-boolean v0, p0, Lg6/w;->u:Z

    if-nez v0, :cond_f2

    iget-boolean v0, p0, Lg6/w;->t:Z

    if-eqz v0, :cond_f2

    iget-object v0, p0, Lg6/w;->x:Ll5/u;

    if-nez v0, :cond_12

    goto/16 :goto_f2

    :cond_12
    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v1, :cond_26

    aget-object v4, v0, v3

    invoke-virtual {v4}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    if-nez v4, :cond_23

    goto/16 :goto_f2

    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_26
    iget-object v0, p0, Lg6/w;->l:Ld7/e;

    monitor-enter v0

    :try_start_29
    iput-boolean v2, v0, Ld7/e;->a:Z
    :try_end_2b
    .catchall {:try_start_29 .. :try_end_2b} :catchall_ef

    monitor-exit v0

    iget-object v0, p0, Lg6/w;->r:[Lg6/z;

    array-length v0, v0

    new-array v1, v0, [Lcom/google/android/exoplayer2/source/TrackGroup;

    new-array v3, v0, [Z

    const/4 v4, 0x0

    :goto_34
    const/4 v5, 0x1

    if-ge v4, v0, :cond_d8

    iget-object v6, p0, Lg6/w;->r:[Lg6/z;

    aget-object v6, v6, v4

    invoke-virtual {v6}, Lg6/z;->t()Lcom/google/android/exoplayer2/Format;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v6, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v7}, Ld7/s;->j(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_53

    invoke-static {v7}, Ld7/s;->l(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_51

    goto :goto_53

    :cond_51
    const/4 v7, 0x0

    goto :goto_54

    :cond_53
    :goto_53
    const/4 v7, 0x1

    :goto_54
    aput-boolean v7, v3, v4

    iget-boolean v9, p0, Lg6/w;->v:Z

    or-int/2addr v7, v9

    iput-boolean v7, p0, Lg6/w;->v:Z

    iget-object v7, p0, Lg6/w;->q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    if-eqz v7, :cond_b8

    iget v9, v7, Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;->a:I

    if-nez v8, :cond_6b

    iget-object v10, p0, Lg6/w;->s:[Lg6/w$c;

    aget-object v10, v10, v4

    iget-boolean v10, v10, Lg6/w$c;->b:Z

    if-eqz v10, :cond_9f

    :cond_6b
    iget-object v10, v6, Lcom/google/android/exoplayer2/Format;->j:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-nez v10, :cond_79

    new-instance v10, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-array v11, v5, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v7, v11, v2

    invoke-direct {v10, v11}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    goto :goto_93

    :cond_79
    new-array v11, v5, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v7, v11, v2

    new-instance v7, Lcom/google/android/exoplayer2/metadata/Metadata;

    iget-object v10, v10, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    sget v12, Ld7/j0;->a:I

    array-length v12, v10

    add-int/2addr v12, v5

    invoke-static {v10, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    array-length v10, v10

    invoke-static {v11, v2, v12, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    check-cast v12, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v7, v12}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    move-object v10, v7

    :goto_93
    invoke-virtual {v6}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v6

    iput-object v10, v6, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object v6, v7

    :cond_9f
    if-eqz v8, :cond_b8

    iget v7, v6, Lcom/google/android/exoplayer2/Format;->f:I

    const/4 v8, -0x1

    if-ne v7, v8, :cond_b8

    iget v7, v6, Lcom/google/android/exoplayer2/Format;->g:I

    if-ne v7, v8, :cond_b8

    if-eq v9, v8, :cond_b8

    invoke-virtual {v6}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v6

    iput v9, v6, Lcom/google/android/exoplayer2/Format$b;->f:I

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object v6, v7

    :cond_b8
    iget-object v7, p0, Lg6/w;->c:Lcom/google/android/exoplayer2/drm/e;

    invoke-interface {v7, v6}, Lcom/google/android/exoplayer2/drm/e;->c(Lcom/google/android/exoplayer2/Format;)Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v6}, Lcom/google/android/exoplayer2/Format;->a()Lcom/google/android/exoplayer2/Format$b;

    move-result-object v6

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->D:Ljava/lang/Class;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    new-instance v6, Lcom/google/android/exoplayer2/source/TrackGroup;

    new-array v5, v5, [Lcom/google/android/exoplayer2/Format;

    aput-object v7, v5, v2

    invoke-direct {v6, v5}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    aput-object v6, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_34

    :cond_d8
    new-instance v0, Lg6/w$d;

    new-instance v2, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    invoke-direct {v0, v2, v3}, Lg6/w$d;-><init>(Lcom/google/android/exoplayer2/source/TrackGroupArray;[Z)V

    iput-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iput-boolean v5, p0, Lg6/w;->u:Z

    iget-object v0, p0, Lg6/w;->p:Lg6/o$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void

    :catchall_ef
    move-exception v1

    :try_start_f0
    monitor-exit v0
    :try_end_f1
    .catchall {:try_start_f0 .. :try_end_f1} :catchall_ef

    throw v1

    :cond_f2
    :goto_f2
    return-void
.end method

.method public final z(I)V
    .registers 12

    invoke-virtual {p0}, Lg6/w;->u()V

    iget-object v0, p0, Lg6/w;->w:Lg6/w$d;

    iget-object v1, v0, Lg6/w$d;->d:[Z

    aget-boolean v2, v1, p1

    if-nez v2, :cond_28

    iget-object v0, v0, Lg6/w$d;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v0, v0, p1

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v5, v0, v2

    iget-object v0, v5, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v0}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v4

    const/4 v7, 0x0

    iget-wide v8, p0, Lg6/w;->F:J

    iget-object v3, p0, Lg6/w;->e:Lg6/u$a;

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v9}, Lg6/u$a;->b(ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    const/4 v0, 0x1

    aput-boolean v0, v1, p1

    :cond_28
    return-void
.end method

###### Class g6.w.a (g6.w$a)
.class public final Lg6/w$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/net/Uri;

.field public final b:Lc7/b0;

.field public final c:Lg6/c;

.field public final d:Lg6/w;

.field public final e:Ld7/e;

.field public final f:Ll5/t;

.field public volatile g:Z

.field public h:Z

.field public i:J

.field public j:Lc7/l;

.field public k:J

.field public l:Lg6/z;

.field public m:Z

.field public final synthetic n:Lg6/w;


# direct methods
.method public constructor <init>(Lg6/w;Landroid/net/Uri;Lc7/i;Lg6/c;Lg6/w;Ld7/e;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w$a;->n:Lg6/w;

    iput-object p2, p0, Lg6/w$a;->a:Landroid/net/Uri;

    new-instance p1, Lc7/b0;

    invoke-direct {p1, p3}, Lc7/b0;-><init>(Lc7/i;)V

    iput-object p1, p0, Lg6/w$a;->b:Lc7/b0;

    iput-object p4, p0, Lg6/w$a;->c:Lg6/c;

    iput-object p5, p0, Lg6/w$a;->d:Lg6/w;

    iput-object p6, p0, Lg6/w$a;->e:Ld7/e;

    new-instance p1, Ll5/t;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w$a;->f:Ll5/t;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lg6/w$a;->h:Z

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lg6/w$a;->k:J

    sget-object p1, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    const-wide/16 p1, 0x0

    invoke-virtual {p0, p1, p2}, Lg6/w$a;->c(J)Lc7/l;

    move-result-object p1

    iput-object p1, p0, Lg6/w$a;->j:Lc7/l;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-nez v1, :cond_129

    iget-boolean v2, p0, Lg6/w$a;->g:Z

    if-nez v2, :cond_129

    const-wide/16 v2, -0x1

    const/4 v4, 0x1

    :try_start_b
    iget-object v5, p0, Lg6/w$a;->f:Ll5/t;

    iget-wide v10, v5, Ll5/t;->a:J

    invoke-virtual {p0, v10, v11}, Lg6/w$a;->c(J)Lc7/l;

    move-result-object v5

    iput-object v5, p0, Lg6/w$a;->j:Lc7/l;

    iget-object v6, p0, Lg6/w$a;->b:Lc7/b0;

    invoke-virtual {v6, v5}, Lc7/b0;->m(Lc7/l;)J

    move-result-wide v5

    iput-wide v5, p0, Lg6/w$a;->k:J

    cmp-long v7, v5, v2

    if-eqz v7, :cond_28

    add-long/2addr v5, v10

    iput-wide v5, p0, Lg6/w$a;->k:J

    goto :goto_28

    :catchall_25
    move-exception v0

    goto/16 :goto_109

    :cond_28
    :goto_28
    iget-object v5, p0, Lg6/w$a;->n:Lg6/w;

    iget-object v6, p0, Lg6/w$a;->b:Lc7/b0;

    iget-object v6, v6, Lc7/b0;->a:Lc7/i;

    invoke-interface {v6}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;->a(Ljava/util/Map;)Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    move-result-object v6

    iput-object v6, v5, Lg6/w;->q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    iget-object v5, p0, Lg6/w$a;->b:Lc7/b0;

    iget-object v6, p0, Lg6/w$a;->n:Lg6/w;

    iget-object v6, v6, Lg6/w;->q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    if-eqz v6, :cond_5d

    iget v6, v6, Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;->f:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_5d

    new-instance v7, Lg6/j;

    invoke-direct {v7, v5, v6, p0}, Lg6/j;-><init>(Lc7/i;ILg6/w$a;)V

    iget-object v5, p0, Lg6/w$a;->n:Lg6/w;

    new-instance v6, Lg6/w$c;

    invoke-direct {v6, v0, v4}, Lg6/w$c;-><init>(IZ)V

    invoke-virtual {v5, v6}, Lg6/w;->B(Lg6/w$c;)Lg6/z;

    move-result-object v5

    iput-object v5, p0, Lg6/w$a;->l:Lg6/z;

    sget-object v6, Lg6/w;->M:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v5, v6}, Lg6/z;->b(Lcom/google/android/exoplayer2/Format;)V

    goto :goto_5e

    :cond_5d
    move-object v7, v5

    :goto_5e
    iget-object v6, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v8, p0, Lg6/w$a;->a:Landroid/net/Uri;

    iget-object v5, p0, Lg6/w$a;->b:Lc7/b0;

    iget-object v5, v5, Lc7/b0;->a:Lc7/i;

    invoke-interface {v5}, Lc7/i;->c()Ljava/util/Map;

    move-result-object v9

    iget-wide v12, p0, Lg6/w$a;->k:J

    iget-object v14, p0, Lg6/w$a;->d:Lg6/w;

    invoke-virtual/range {v6 .. v14}, Lg6/c;->a(Lc7/i;Landroid/net/Uri;Ljava/util/Map;JJLg6/w;)V

    iget-object v5, p0, Lg6/w$a;->n:Lg6/w;

    iget-object v5, v5, Lg6/w;->q:Lcom/google/android/exoplayer2/metadata/icy/IcyHeaders;

    if-eqz v5, :cond_83

    iget-object v5, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v5, v5, Lg6/c;->b:Ll5/h;

    instance-of v6, v5, Lr5/d;

    if-eqz v6, :cond_83

    check-cast v5, Lr5/d;

    iput-boolean v4, v5, Lr5/d;->r:Z

    :cond_83
    iget-boolean v5, p0, Lg6/w$a;->h:Z

    if-eqz v5, :cond_95

    iget-object v5, p0, Lg6/w$a;->c:Lg6/c;

    iget-wide v6, p0, Lg6/w$a;->i:J

    iget-object v5, v5, Lg6/c;->b:Ll5/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v5, v10, v11, v6, v7}, Ll5/h;->b(JJ)V

    iput-boolean v0, p0, Lg6/w$a;->h:Z

    :cond_95
    :goto_95
    if-nez v1, :cond_e6

    iget-boolean v5, p0, Lg6/w$a;->g:Z
    :try_end_99
    .catchall {:try_start_b .. :try_end_99} :catchall_25

    if-nez v5, :cond_e6

    :try_start_9b
    iget-object v5, p0, Lg6/w$a;->e:Ld7/e;

    monitor-enter v5
    :try_end_9e
    .catch Ljava/lang/InterruptedException; {:try_start_9b .. :try_end_9e} :catch_e0
    .catchall {:try_start_9b .. :try_end_9e} :catchall_25

    :goto_9e
    :try_start_9e
    iget-boolean v6, v5, Ld7/e;->a:Z

    if-nez v6, :cond_a8

    invoke-virtual {v5}, Ljava/lang/Object;->wait()V
    :try_end_a5
    .catchall {:try_start_9e .. :try_end_a5} :catchall_a6

    goto :goto_9e

    :catchall_a6
    move-exception v0

    goto :goto_de

    :cond_a8
    :try_start_a8
    monitor-exit v5
    :try_end_a9
    .catch Ljava/lang/InterruptedException; {:try_start_a8 .. :try_end_a9} :catch_e0
    .catchall {:try_start_a8 .. :try_end_a9} :catchall_25

    :try_start_a9
    iget-object v5, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v6, p0, Lg6/w$a;->f:Ll5/t;

    iget-object v7, v5, Lg6/c;->b:Ll5/h;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v5, Lg6/c;->c:Ll5/e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v7, v5, v6}, Ll5/h;->i(Ll5/i;Ll5/t;)I

    move-result v1

    iget-object v5, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v5, v5, Lg6/c;->c:Ll5/e;

    if-eqz v5, :cond_c4

    iget-wide v5, v5, Ll5/e;->d:J

    goto :goto_c5

    :cond_c4
    move-wide v5, v2

    :goto_c5
    iget-object v7, p0, Lg6/w$a;->n:Lg6/w;

    iget-wide v7, v7, Lg6/w;->i:J

    add-long/2addr v7, v10

    cmp-long v9, v5, v7

    if-lez v9, :cond_95

    iget-object v7, p0, Lg6/w$a;->e:Ld7/e;

    invoke-virtual {v7}, Ld7/e;->a()V

    iget-object v7, p0, Lg6/w$a;->n:Lg6/w;

    iget-object v8, v7, Lg6/w;->o:Landroid/os/Handler;

    iget-object v7, v7, Lg6/w;->n:Lcom/applovin/impl/adview/r;

    invoke-virtual {v8, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_dc
    .catchall {:try_start_a9 .. :try_end_dc} :catchall_25

    move-wide v10, v5

    goto :goto_95

    :goto_de
    :try_start_de
    monitor-exit v5
    :try_end_df
    .catchall {:try_start_de .. :try_end_df} :catchall_a6

    :try_start_df
    throw v0
    :try_end_e0
    .catch Ljava/lang/InterruptedException; {:try_start_df .. :try_end_e0} :catch_e0
    .catchall {:try_start_df .. :try_end_e0} :catchall_25

    :catch_e0
    :try_start_e0
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0
    :try_end_e6
    .catchall {:try_start_e0 .. :try_end_e6} :catchall_25

    :cond_e6
    if-ne v1, v4, :cond_ea

    const/4 v1, 0x0

    goto :goto_102

    :cond_ea
    iget-object v4, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v5, v4, Lg6/c;->c:Ll5/e;

    if-eqz v5, :cond_f3

    iget-wide v5, v5, Ll5/e;->d:J

    goto :goto_f4

    :cond_f3
    move-wide v5, v2

    :goto_f4
    cmp-long v7, v5, v2

    if-eqz v7, :cond_102

    iget-object v5, p0, Lg6/w$a;->f:Ll5/t;

    iget-object v4, v4, Lg6/c;->c:Ll5/e;

    if-eqz v4, :cond_100

    iget-wide v2, v4, Ll5/e;->d:J

    :cond_100
    iput-wide v2, v5, Ll5/t;->a:J

    :cond_102
    :goto_102
    iget-object v2, p0, Lg6/w$a;->b:Lc7/b0;

    invoke-static {v2}, Ld7/j0;->h(Lc7/i;)V

    goto/16 :goto_2

    :goto_109
    if-eq v1, v4, :cond_123

    iget-object v1, p0, Lg6/w$a;->c:Lg6/c;

    iget-object v4, v1, Lg6/c;->c:Ll5/e;

    if-eqz v4, :cond_114

    iget-wide v4, v4, Ll5/e;->d:J

    goto :goto_115

    :cond_114
    move-wide v4, v2

    :goto_115
    cmp-long v6, v4, v2

    if-eqz v6, :cond_123

    iget-object v4, p0, Lg6/w$a;->f:Ll5/t;

    iget-object v1, v1, Lg6/c;->c:Ll5/e;

    if-eqz v1, :cond_121

    iget-wide v2, v1, Ll5/e;->d:J

    :cond_121
    iput-wide v2, v4, Ll5/t;->a:J

    :cond_123
    iget-object v1, p0, Lg6/w$a;->b:Lc7/b0;

    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0

    :cond_129
    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lg6/w$a;->g:Z

    return-void
.end method

.method public final c(J)Lc7/l;
    .registers 15

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    sget-object v5, Lg6/w;->L:Ljava/util/Map;

    const-string v0, "The uri must be set."

    iget-object v2, p0, Lg6/w$a;->a:Landroid/net/Uri;

    invoke-static {v2, v0}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lc7/l;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x6

    move-wide v6, p1

    invoke-direct/range {v1 .. v11}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    return-object v1
.end method

###### Class g6.w.b (g6.w$b)
.class public final Lg6/w$b;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final synthetic b:Lg6/w;


# direct methods
.method public constructor <init>(Lg6/w;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w$b;->b:Lg6/w;

    iput p2, p0, Lg6/w$b;->a:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lg6/w$b;->a:I

    iget-object v1, p0, Lg6/w$b;->b:Lg6/w;

    iget-object v2, v1, Lg6/w;->r:[Lg6/z;

    aget-object v0, v2, v0

    invoke-virtual {v0}, Lg6/z;->w()V

    iget-object v0, v1, Lg6/w;->j:Lc7/x;

    iget-object v2, v1, Lg6/w;->d:Lc7/w;

    iget v1, v1, Lg6/w;->A:I

    check-cast v2, Lc7/s;

    invoke-virtual {v2, v1}, Lc7/s;->b(I)I

    move-result v1

    iget-object v2, v0, Lc7/x;->c:Ljava/io/IOException;

    if-nez v2, :cond_30

    iget-object v0, v0, Lc7/x;->b:Lc7/x$c;

    if-eqz v0, :cond_2f

    const/high16 v2, -0x80000000

    if-ne v1, v2, :cond_25

    iget v1, v0, Lc7/x$c;->a:I

    :cond_25
    iget-object v2, v0, Lc7/x$c;->e:Ljava/io/IOException;

    if-eqz v2, :cond_2f

    iget v0, v0, Lc7/x$c;->f:I

    if-gt v0, v1, :cond_2e

    goto :goto_2f

    :cond_2e
    throw v2

    :cond_2f
    :goto_2f
    return-void

    :cond_30
    throw v2
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 9

    iget-object v0, p0, Lg6/w$b;->b:Lg6/w;

    invoke-virtual {v0}, Lg6/w;->D()Z

    move-result v1

    const/4 v2, -0x3

    if-eqz v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lg6/w$b;->a:I

    invoke-virtual {v0, v1}, Lg6/w;->z(I)V

    iget-object v3, v0, Lg6/w;->r:[Lg6/z;

    aget-object v3, v3, v1

    iget-boolean v4, v0, Lg6/w;->J:Z

    invoke-virtual {v3, p1, p2, p3, v4}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result p1

    if-ne p1, v2, :cond_1e

    invoke-virtual {v0, v1}, Lg6/w;->A(I)V

    :cond_1e
    return p1
.end method

.method public final e(J)I
    .registers 7

    iget-object v0, p0, Lg6/w$b;->b:Lg6/w;

    invoke-virtual {v0}, Lg6/w;->D()Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    iget v1, p0, Lg6/w$b;->a:I

    invoke-virtual {v0, v1}, Lg6/w;->z(I)V

    iget-object v2, v0, Lg6/w;->r:[Lg6/z;

    aget-object v2, v2, v1

    iget-boolean v3, v0, Lg6/w;->J:Z

    invoke-virtual {v2, p1, p2, v3}, Lg6/z;->s(JZ)I

    move-result p1

    invoke-virtual {v2, p1}, Lg6/z;->F(I)V

    if-nez p1, :cond_21

    invoke-virtual {v0, v1}, Lg6/w;->A(I)V

    :cond_21
    return p1
.end method

.method public final isReady()Z
    .registers 4

    iget-object v0, p0, Lg6/w$b;->b:Lg6/w;

    invoke-virtual {v0}, Lg6/w;->D()Z

    move-result v1

    if-nez v1, :cond_18

    iget-object v1, v0, Lg6/w;->r:[Lg6/z;

    iget v2, p0, Lg6/w$b;->a:I

    aget-object v1, v1, v2

    iget-boolean v0, v0, Lg6/w;->J:Z

    invoke-virtual {v1, v0}, Lg6/z;->u(Z)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

###### Class g6.w.c (g6.w$c)
.class public final Lg6/w$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:Z


# direct methods
.method public constructor <init>(IZ)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lg6/w$c;->a:I

    iput-boolean p2, p0, Lg6/w$c;->b:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_1c

    :cond_3
    if-eqz p1, :cond_1e

    const-class v0, Lg6/w$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_e

    goto :goto_1e

    :cond_e
    check-cast p1, Lg6/w$c;

    iget v0, p0, Lg6/w$c;->a:I

    iget v1, p1, Lg6/w$c;->a:I

    if-ne v0, v1, :cond_1e

    iget-boolean v0, p0, Lg6/w$c;->b:Z

    iget-boolean p1, p1, Lg6/w$c;->b:Z

    if-ne v0, p1, :cond_1e

    :goto_1c
    const/4 p1, 0x1

    return p1

    :cond_1e
    :goto_1e
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget v0, p0, Lg6/w$c;->a:I

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lg6/w$c;->b:Z

    add-int/2addr v0, v1

    return v0
.end method

###### Class g6.w.d (g6.w$d)
.class public final Lg6/w$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public final b:[Z

.field public final c:[Z

.field public final d:[Z


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroupArray;[Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/w$d;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p2, p0, Lg6/w$d;->b:[Z

    iget p1, p1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    new-array p2, p1, [Z

    iput-object p2, p0, Lg6/w$d;->c:[Z

    new-array p1, p1, [Z

    iput-object p1, p0, Lg6/w$d;->d:[Z

    return-void
.end method

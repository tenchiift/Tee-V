###### Class d5.a (d5.a)
.class public final Ld5/a;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$d;
.implements Le5/l;
.implements Lg6/u;
.implements Lc7/d$a;
.implements Lcom/google/android/exoplayer2/drm/d;


# instance fields
.field public final a:Lc5/q1$b;

.field public final b:Lc5/q1$c;

.field public final c:Ld5/a$a;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ld5/b$a;",
            ">;"
        }
    .end annotation
.end field

.field public e:Ld7/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/o<",
            "Ld5/b;",
            ">;"
        }
    .end annotation
.end field

.field public f:Lc5/e;

.field public g:Ld7/k;

.field public h:Z


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/o;

    sget v1, Ld7/j0;->a:I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-eqz v1, :cond_e

    goto :goto_12

    :cond_e
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    :goto_12
    new-instance v2, La9/a;

    const/4 v3, 0x6

    invoke-direct {v2, v3}, La9/a;-><init>(I)V

    sget-object v3, Ld7/b;->a:Ld7/d0;

    invoke-direct {v0, v1, v3, v2}, Ld7/o;-><init>(Landroid/os/Looper;Ld7/b;Ld7/o$b;)V

    iput-object v0, p0, Ld5/a;->e:Ld7/o;

    new-instance v0, Lc5/q1$b;

    invoke-direct {v0}, Lc5/q1$b;-><init>()V

    iput-object v0, p0, Ld5/a;->a:Lc5/q1$b;

    new-instance v1, Lc5/q1$c;

    invoke-direct {v1}, Lc5/q1$c;-><init>()V

    iput-object v1, p0, Ld5/a;->b:Lc5/q1$c;

    new-instance v1, Ld5/a$a;

    invoke-direct {v1, v0}, Ld5/a$a;-><init>(Lc5/q1$b;)V

    iput-object v1, p0, Ld5/a;->c:Ld5/a$a;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Ld5/a;->d:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final A(II)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/transition/j;

    invoke-direct {v1, v0, p1, p2}, Landroidx/transition/j;-><init>(Ld5/b$a;II)V

    const/16 p1, 0x405

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final B(ILg6/q$a;I)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, La0/g;

    const/16 v0, 0x9

    invoke-direct {p2, p1, p3, v0}, La0/g;-><init>(Ld5/b$a;II)V

    const/16 p3, 0x406

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La0/a;

    invoke-direct {v1, v0, p1, p2}, La0/a;-><init>(Ld5/b$a;Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V

    const/4 p1, 0x2

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final D(JJLjava/lang/String;)V
    .registers 13

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v1

    new-instance v0, Lcom/applovin/impl/mediation/ads/d;

    move-wide v5, p1

    move-wide v3, p3

    move-object v2, p5

    invoke-direct/range {v0 .. v6}, Lcom/applovin/impl/mediation/ads/d;-><init>(Ld5/b$a;Ljava/lang/String;JJ)V

    const/16 p1, 0x3f1

    invoke-virtual {p0, v1, p1, v0}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final synthetic F(Lg5/a;)V
    .registers 2

    return-void
.end method

.method public final G(ILg6/q$a;Ljava/lang/Exception;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/widget/q;

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/widget/q;-><init>(Ld5/b$a;Ljava/lang/Exception;)V

    const/16 p3, 0x408

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final H(Lc5/d1;)V
    .registers 5

    instance-of v0, p1, Lc5/m;

    if-eqz v0, :cond_15

    move-object v0, p1

    check-cast v0, Lc5/m;

    iget-object v0, v0, Lc5/m;->h:Lg6/p;

    if-eqz v0, :cond_15

    new-instance v1, Lg6/q$a;

    invoke-direct {v1, v0}, Lg6/p;-><init>(Lg6/p;)V

    invoke-virtual {p0, v1}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v0

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    if-nez v0, :cond_1c

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    :cond_1c
    new-instance v1, Landroidx/mediarouter/media/x;

    const/4 v2, 0x7

    invoke-direct {v1, v0, p1, v2}, Landroidx/mediarouter/media/x;-><init>(Ld5/b$a;Ljava/lang/Object;I)V

    const/16 p1, 0xb

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final I(Le7/q;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Lcom/applovin/impl/sdk/ad/e;

    invoke-direct {v1, v0, p1}, Lcom/applovin/impl/sdk/ad/e;-><init>(Ld5/b$a;Le7/q;)V

    const/16 p1, 0x404

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final J(Z)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/q;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/widget/q;-><init>(Ld5/b$a;Z)V

    const/4 p1, 0x4

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final K(ILg6/q$a;Lg6/k;Lg6/n;Ljava/io/IOException;Z)V
    .registers 7

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p2

    new-instance p1, Landroidx/appcompat/widget/z;

    invoke-direct/range {p1 .. p6}, Landroidx/appcompat/widget/z;-><init>(Ld5/b$a;Lg6/k;Lg6/n;Ljava/io/IOException;Z)V

    const/16 p3, 0x3eb

    invoke-virtual {p0, p2, p3, p1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final L(IZ)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/s;

    invoke-direct {v1, v0, p2, p1}, Landroidx/appcompat/app/s;-><init>(Ld5/b$a;ZI)V

    const/4 p1, 0x6

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final M(F)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/x;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/widget/x;-><init>(Ld5/b$a;F)V

    const/16 p1, 0x3fb

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final N(Lcom/google/android/exoplayer2/Format;Lf5/h;)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La3/c;

    invoke-direct {v1, v0, p1, p2}, La3/c;-><init>(Ld5/b$a;Lcom/google/android/exoplayer2/Format;Lf5/h;)V

    const/16 p1, 0x3f2

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final O(ILg6/q$a;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, La3/c;

    invoke-direct {p2, p1}, La3/c;-><init>(Ld5/b$a;)V

    const/16 v0, 0x409

    invoke-virtual {p0, p1, v0, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 9

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    const/4 v0, 0x0

    iput-boolean v0, p0, Ld5/a;->h:Z

    :cond_6
    iget-object v0, p0, Ld5/a;->f:Lc5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v2, v1, Ld5/a$a;->b:Lq9/r;

    iget-object v3, v1, Ld5/a$a;->e:Lg6/q$a;

    iget-object v4, v1, Ld5/a$a;->a:Lc5/q1$b;

    invoke-static {v0, v2, v3, v4}, Ld5/a$a;->b(Lc5/e;Lq9/r;Lg6/q$a;Lc5/q1$b;)Lg6/q$a;

    move-result-object v0

    iput-object v0, v1, Ld5/a$a;->d:Lg6/q$a;

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/a0;

    invoke-direct {v1, v0, p1, p2, p3}, Landroidx/appcompat/widget/a0;-><init>(Ld5/b$a;ILc5/g1$e;Lc5/g1$e;)V

    const/16 p1, 0xc

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final Q(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/app/r;

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/app/r;-><init>(Ld5/b$a;Lg6/n;)V

    const/16 p3, 0x3ed

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final R(Lc5/t0;I)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Lcom/applovin/impl/mediation/ads/d;

    invoke-direct {v1, v0, p1, p2}, Lcom/applovin/impl/mediation/ads/d;-><init>(Ld5/b$a;Lc5/t0;I)V

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final S(IZ)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/y;

    invoke-direct {v1, v0, p2, p1}, Landroidx/appcompat/widget/y;-><init>(Ld5/b$a;ZI)V

    const/4 p1, -0x1

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final T(Lf5/e;)V
    .registers 4

    iget-object v0, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v0, v0, Ld5/a$a;->e:Lg6/q$a;

    invoke-virtual {p0, v0}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/s;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/app/s;-><init>(Ld5/b$a;Lf5/e;)V

    const/16 p1, 0x3f6

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final U(Ljava/lang/Exception;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/view/menu/r;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/view/menu/r;-><init>(Ld5/b$a;Ljava/lang/Exception;)V

    const/16 p1, 0x40d

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final W(IJJ)V
    .registers 13

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v1

    new-instance v0, Lcom/applovin/impl/mediation/ads/d;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/applovin/impl/mediation/ads/d;-><init>(Ld5/b$a;IJJ)V

    const/16 p1, 0x3f4

    invoke-virtual {p0, v1, p1, v0}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final X(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Lcom/applovin/impl/v8;

    invoke-direct {p2, p1, p3, p4}, Lcom/applovin/impl/v8;-><init>(Ld5/b$a;Lg6/k;Lg6/n;)V

    const/16 p3, 0x3ea

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final Y(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/app/q;

    invoke-direct {p2, p1, p3}, Landroidx/appcompat/app/q;-><init>(Ld5/b$a;Lg6/n;)V

    const/16 p3, 0x3ec

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final Z(Z)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/q;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/app/q;-><init>(Ld5/b$a;Z)V

    const/16 p1, 0x8

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final a(Z)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La9/b;

    invoke-direct {v1, v0, p1}, La9/b;-><init>(Ld5/b$a;Z)V

    const/16 p1, 0x3f9

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final a0()Ld5/b$a;
    .registers 2

    iget-object v0, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v0, v0, Ld5/a$a;->d:Lg6/q$a;

    invoke-virtual {p0, v0}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic b(IFII)V
    .registers 5

    return-void
.end method

.method public final b0(Lc5/q1;ILg6/q$a;)Ld5/b$a;
    .registers 20
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "player"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move/from16 v5, p2

    invoke-virtual {v4}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_f

    const/4 v1, 0x0

    move-object v6, v1

    goto :goto_11

    :cond_f
    move-object/from16 v6, p3

    :goto_11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v4, v1}, Lc5/q1;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->h()I

    move-result v1

    if-ne v5, v1, :cond_2b

    const/4 v1, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    const-wide/16 v7, 0x0

    if-eqz v6, :cond_53

    invoke-virtual {v6}, Lg6/p;->a()Z

    move-result v9

    if-eqz v9, :cond_53

    if-eqz v1, :cond_6f

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->o()I

    move-result v1

    iget v9, v6, Lg6/p;->b:I

    if-ne v1, v9, :cond_6f

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->H()I

    move-result v1

    iget v9, v6, Lg6/p;->c:I

    if-ne v1, v9, :cond_6f

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v7

    goto :goto_6f

    :cond_53
    if-eqz v1, :cond_5c

    iget-object v1, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->J()J

    move-result-wide v7

    goto :goto_6f

    :cond_5c
    invoke-virtual {v4}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_63

    goto :goto_6f

    :cond_63
    iget-object v1, v0, Ld5/a;->b:Lc5/q1$c;

    invoke-virtual {v4, v5, v1, v7, v8}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    move-result-object v1

    iget-wide v7, v1, Lc5/q1$c;->m:J

    invoke-static {v7, v8}, Lc5/f;->c(J)J

    move-result-wide v7

    :cond_6f
    :goto_6f
    iget-object v1, v0, Ld5/a;->c:Ld5/a$a;

    iget-object v11, v1, Ld5/a$a;->d:Lg6/q$a;

    new-instance v1, Ld5/b$a;

    iget-object v9, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v9}, Lc5/g1;->t()Lc5/q1;

    move-result-object v9

    iget-object v10, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v10}, Lc5/g1;->h()I

    move-result v10

    iget-object v12, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v12}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v12

    iget-object v14, v0, Ld5/a;->f:Lc5/e;

    invoke-interface {v14}, Lc5/g1;->b()J

    move-result-wide v14

    invoke-direct/range {v1 .. v15}, Ld5/b$a;-><init>(JLc5/q1;ILg6/q$a;JLc5/q1;ILg6/q$a;JJ)V

    return-object v1
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final c0(Lg6/q$a;)Ld5/b$a;
    .registers 5

    iget-object v0, p0, Ld5/a;->f:Lc5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    if-nez p1, :cond_a

    move-object v1, v0

    goto :goto_14

    :cond_a
    iget-object v1, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v1, v1, Ld5/a$a;->c:Lq9/m0;

    invoke-virtual {v1, p1}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/q1;

    :goto_14
    if-eqz p1, :cond_28

    if-nez v1, :cond_19

    goto :goto_28

    :cond_19
    iget-object v0, p1, Lg6/p;->a:Ljava/lang/Object;

    iget-object v2, p0, Ld5/a;->a:Lc5/q1$b;

    invoke-virtual {v1, v0, v2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    move-result-object v0

    iget v0, v0, Lc5/q1$b;->c:I

    invoke-virtual {p0, v1, v0, p1}, Ld5/a;->b0(Lc5/q1;ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    return-object p1

    :cond_28
    :goto_28
    iget-object p1, p0, Ld5/a;->f:Lc5/e;

    invoke-interface {p1}, Lc5/g1;->h()I

    move-result p1

    iget-object v1, p0, Ld5/a;->f:Lc5/e;

    invoke-interface {v1}, Lc5/g1;->t()Lc5/q1;

    move-result-object v1

    invoke-virtual {v1}, Lc5/q1;->o()I

    move-result v2

    if-ge p1, v2, :cond_3b

    goto :goto_3d

    :cond_3b
    sget-object v1, Lc5/q1;->a:Lc5/q1$a;

    :goto_3d
    invoke-virtual {p0, v1, p1, v0}, Ld5/a;->b0(Lc5/q1;ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    return-object p1
.end method

.method public final d(Ljava/lang/Exception;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La0/f;

    invoke-direct {v1, v0, p1}, La0/f;-><init>(Ld5/b$a;Ljava/lang/Exception;)V

    const/16 p1, 0x3fa

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final d0(ILg6/q$a;)Ld5/b$a;
    .registers 4

    iget-object v0, p0, Ld5/a;->f:Lc5/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p2, :cond_1f

    iget-object v0, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v0, v0, Ld5/a$a;->c:Lq9/m0;

    invoke-virtual {v0, p2}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc5/q1;

    if-eqz v0, :cond_18

    invoke-virtual {p0, p2}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object p1

    return-object p1

    :cond_18
    sget-object v0, Lc5/q1;->a:Lc5/q1$a;

    invoke-virtual {p0, v0, p1, p2}, Ld5/a;->b0(Lc5/q1;ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    return-object p1

    :cond_1f
    iget-object p2, p0, Ld5/a;->f:Lc5/e;

    invoke-interface {p2}, Lc5/g1;->t()Lc5/q1;

    move-result-object p2

    invoke-virtual {p2}, Lc5/q1;->o()I

    move-result v0

    if-ge p1, v0, :cond_2c

    goto :goto_2e

    :cond_2c
    sget-object p2, Lc5/q1;->a:Lc5/q1$a;

    :goto_2e
    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Ld5/a;->b0(Lc5/q1;ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic e(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final e0()Ld5/b$a;
    .registers 2

    iget-object v0, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v0, v0, Ld5/a$a;->f:Lg6/q$a;

    invoke-virtual {p0, v0}, Ld5/a;->c0(Lg6/q$a;)Ld5/b$a;

    move-result-object v0

    return-object v0
.end method

.method public final f()V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/r;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/r;-><init>(Ld5/b$a;)V

    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final f0(Ld5/b$a;ILd7/o$a;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld5/b$a;",
            "I",
            "Ld7/o$a<",
            "Ld5/b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Ld5/a;->d:Landroid/util/SparseArray;

    invoke-virtual {v0, p2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget-object p1, p0, Ld5/a;->e:Ld7/o;

    invoke-virtual {p1, p2, p3}, Ld7/o;->b(ILd7/o$a;)V

    invoke-virtual {p1}, Ld7/o;->a()V

    return-void
.end method

.method public final g(I)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/view/menu/r;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/view/menu/r;-><init>(Ld5/b$a;I)V

    const/4 p1, 0x7

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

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

.method public final j(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/metadata/Metadata;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Lc5/t;

    invoke-direct {v1, v0, p1}, Lc5/t;-><init>(Ld5/b$a;Ljava/util/List;)V

    const/4 p1, 0x3

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final k(Lc5/u0;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/p;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/widget/p;-><init>(Ld5/b$a;Lc5/u0;)V

    const/16 p1, 0xf

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final l(ILg6/q$a;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/widget/p;

    invoke-direct {p2, p1}, Landroidx/appcompat/widget/p;-><init>(Ld5/b$a;)V

    const/16 v0, 0x40b

    invoke-virtual {p0, p1, v0, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final m(Lc5/f1;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La3/c;

    invoke-direct {v1, v0, p1}, La3/c;-><init>(Ld5/b$a;Lc5/f1;)V

    const/16 p1, 0xd

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final n(I)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/z;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/widget/z;-><init>(Ld5/b$a;I)V

    const/4 p1, 0x5

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La9/a;

    const/4 v2, 0x4

    invoke-direct {v1, v0, p1, v2}, La9/a;-><init>(Ld5/b$a;Ljava/lang/Object;I)V

    const/16 p1, 0x3f5

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final p(Z)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/widget/a0;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/widget/a0;-><init>(Ld5/b$a;Z)V

    const/16 p1, 0xa

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final q(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/app/s;

    invoke-direct {p2, p1, p3, p4}, Landroidx/appcompat/app/s;-><init>(Ld5/b$a;Lg6/k;Lg6/n;)V

    const/16 p3, 0x3e8

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final r(Lcom/google/android/exoplayer2/metadata/Metadata;)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La9/a;

    const/4 v2, 0x5

    invoke-direct {v1, v0, p1, v2}, La9/a;-><init>(Ld5/b$a;Ljava/lang/Object;I)V

    const/16 p1, 0x3ef

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final s(ILg6/q$a;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/app/t;

    invoke-direct {p2, p1}, Landroidx/appcompat/app/t;-><init>(Ld5/b$a;)V

    const/16 v0, 0x407

    invoke-virtual {p0, p1, v0, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final t(I)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, La9/b;

    invoke-direct {v1, v0, p1}, La9/b;-><init>(Ld5/b$a;I)V

    const/16 p1, 0x9

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final synthetic u(IZ)V
    .registers 3

    return-void
.end method

.method public final v(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Ld5/a;->d0(ILg6/q$a;)Ld5/b$a;

    move-result-object p1

    new-instance p2, Landroidx/appcompat/widget/y;

    invoke-direct {p2, p1, p3, p4}, Landroidx/appcompat/widget/y;-><init>(Ld5/b$a;Lg6/k;Lg6/n;)V

    const/16 p3, 0x3e9

    invoke-virtual {p0, p1, p3, p2}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final w(Lc5/g1$a;)V
    .registers 4

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/t;

    invoke-direct {v1, v0, p1}, Landroidx/appcompat/app/t;-><init>(Ld5/b$a;Lc5/g1$a;)V

    const/16 p1, 0xe

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final x(Lc5/q1;I)V
    .registers 7

    iget-object p1, p0, Ld5/a;->f:Lc5/e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ld5/a;->c:Ld5/a$a;

    iget-object v1, v0, Ld5/a$a;->b:Lq9/r;

    iget-object v2, v0, Ld5/a$a;->e:Lg6/q$a;

    iget-object v3, v0, Ld5/a$a;->a:Lc5/q1$b;

    invoke-static {p1, v1, v2, v3}, Ld5/a$a;->b(Lc5/e;Lq9/r;Lg6/q$a;Lc5/q1$b;)Lg6/q$a;

    move-result-object v1

    iput-object v1, v0, Ld5/a$a;->d:Lg6/q$a;

    invoke-interface {p1}, Lc5/g1;->t()Lc5/q1;

    move-result-object p1

    invoke-virtual {v0, p1}, Ld5/a$a;->d(Lc5/q1;)V

    invoke-virtual {p0}, Ld5/a;->a0()Ld5/b$a;

    move-result-object p1

    new-instance v0, La0/g;

    const/16 v1, 0x8

    invoke-direct {v0, p1, p2, v1}, La0/g;-><init>(Ld5/b$a;II)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2, v0}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final y(J)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/appcompat/app/q;

    invoke-direct {v1, v0, p1, p2}, Landroidx/appcompat/app/q;-><init>(Ld5/b$a;J)V

    const/16 p1, 0x3f3

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

.method public final z(Lf5/e;)V
    .registers 5

    invoke-virtual {p0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v0

    new-instance v1, Landroidx/mediarouter/media/x;

    const/4 v2, 0x6

    invoke-direct {v1, v0, p1, v2}, Landroidx/mediarouter/media/x;-><init>(Ld5/b$a;Ljava/lang/Object;I)V

    const/16 p1, 0x3f0

    invoke-virtual {p0, v0, p1, v1}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void
.end method

###### Class d5.a.C0212a (d5.a$a)
.class public final Ld5/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lc5/q1$b;

.field public b:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "Lg6/q$a;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lq9/m0;

.field public d:Lg6/q$a;

.field public e:Lg6/q$a;

.field public f:Lg6/q$a;


# direct methods
.method public constructor <init>(Lc5/q1$b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld5/a$a;->a:Lc5/q1$b;

    sget-object p1, Lq9/r;->b:Lq9/r$b;

    sget-object p1, Lq9/l0;->e:Lq9/l0;

    iput-object p1, p0, Ld5/a$a;->b:Lq9/r;

    sget-object p1, Lq9/m0;->g:Lq9/m0;

    iput-object p1, p0, Ld5/a$a;->c:Lq9/m0;

    return-void
.end method

.method public static b(Lc5/e;Lq9/r;Lg6/q$a;Lc5/q1$b;)Lg6/q$a;
    .registers 14

    invoke-interface {p0}, Lc5/g1;->t()Lc5/q1;

    move-result-object v0

    invoke-interface {p0}, Lc5/g1;->F()I

    move-result v1

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    move-object v5, v3

    goto :goto_16

    :cond_11
    invoke-virtual {v0, v1}, Lc5/q1;->l(I)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    :goto_16
    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result v2

    const/4 v4, 0x0

    if-nez v2, :cond_39

    invoke-virtual {v0}, Lc5/q1;->p()Z

    move-result v2

    if-eqz v2, :cond_24

    goto :goto_39

    :cond_24
    invoke-virtual {v0, v1, p3, v4}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    move-result-object v0

    invoke-interface {p0}, Lc5/g1;->getCurrentPosition()J

    move-result-wide v1

    invoke-static {v1, v2}, Lc5/f;->b(J)J

    move-result-wide v1

    iget-wide v6, p3, Lc5/q1$b;->e:J

    sub-long/2addr v1, v6

    invoke-virtual {v0, v1, v2}, Lc5/q1$b;->b(J)I

    move-result p3

    move v9, p3

    goto :goto_3b

    :cond_39
    :goto_39
    const/4 p3, -0x1

    const/4 v9, -0x1

    :goto_3b
    const/4 p3, 0x0

    :goto_3c
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    if-ge p3, v0, :cond_5f

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lg6/q$a;

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result v6

    invoke-interface {p0}, Lc5/g1;->o()I

    move-result v7

    invoke-interface {p0}, Lc5/g1;->H()I

    move-result v8

    invoke-static/range {v4 .. v9}, Ld5/a$a;->c(Lg6/q$a;Ljava/lang/Object;ZIII)Z

    move-result v0

    if-eqz v0, :cond_5c

    return-object v4

    :cond_5c
    add-int/lit8 p3, p3, 0x1

    goto :goto_3c

    :cond_5f
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7b

    if-eqz p2, :cond_7b

    invoke-interface {p0}, Lc5/g1;->a()Z

    move-result v6

    invoke-interface {p0}, Lc5/g1;->o()I

    move-result v7

    invoke-interface {p0}, Lc5/g1;->H()I

    move-result v8

    move-object v4, p2

    invoke-static/range {v4 .. v9}, Ld5/a$a;->c(Lg6/q$a;Ljava/lang/Object;ZIII)Z

    move-result p0

    if-eqz p0, :cond_7b

    return-object v4

    :cond_7b
    return-object v3
.end method

.method public static c(Lg6/q$a;Ljava/lang/Object;ZIII)Z
    .registers 8

    iget-object v0, p0, Lg6/p;->a:Ljava/lang/Object;

    iget v1, p0, Lg6/p;->b:I

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    :cond_c
    if-eqz p2, :cond_14

    if-ne v1, p3, :cond_14

    iget p1, p0, Lg6/p;->c:I

    if-eq p1, p4, :cond_1d

    :cond_14
    if-nez p2, :cond_1f

    const/4 p1, -0x1

    if-ne v1, p1, :cond_1f

    iget p0, p0, Lg6/p;->e:I

    if-ne p0, p5, :cond_1f

    :cond_1d
    const/4 p0, 0x1

    return p0

    :cond_1f
    return v0
.end method


# virtual methods
.method public final a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lq9/t$a<",
            "Lg6/q$a;",
            "Lc5/q1;",
            ">;",
            "Lg6/q$a;",
            "Lc5/q1;",
            ")V"
        }
    .end annotation

    if-nez p2, :cond_3

    goto :goto_1d

    :cond_3
    iget-object v0, p2, Lg6/p;->a:Ljava/lang/Object;

    invoke-virtual {p3, v0}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_10

    invoke-virtual {p1, p2, p3}, Lq9/t$a;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_10
    iget-object p3, p0, Ld5/a$a;->c:Lq9/m0;

    invoke-virtual {p3, p2}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lc5/q1;

    if-eqz p3, :cond_1d

    invoke-virtual {p1, p2, p3}, Lq9/t$a;->a(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public final d(Lc5/q1;)V
    .registers 5

    new-instance v0, Lq9/t$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x8

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, v0, Lq9/t$a;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    iput v1, v0, Lq9/t$a;->b:I

    iget-object v2, p0, Ld5/a$a;->b:Lq9/r;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_44

    iget-object v1, p0, Ld5/a$a;->e:Lg6/q$a;

    invoke-virtual {p0, v0, v1, p1}, Ld5/a$a;->a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V

    iget-object v1, p0, Ld5/a$a;->f:Lg6/q$a;

    iget-object v2, p0, Ld5/a$a;->e:Lg6/q$a;

    invoke-static {v1, v2}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    iget-object v1, p0, Ld5/a$a;->f:Lg6/q$a;

    invoke-virtual {p0, v0, v1, p1}, Ld5/a$a;->a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V

    :cond_2a
    iget-object v1, p0, Ld5/a$a;->d:Lg6/q$a;

    iget-object v2, p0, Ld5/a$a;->e:Lg6/q$a;

    invoke-static {v1, v2}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    iget-object v1, p0, Ld5/a$a;->d:Lg6/q$a;

    iget-object v2, p0, Ld5/a$a;->f:Lg6/q$a;

    invoke-static {v1, v2}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    iget-object v1, p0, Ld5/a$a;->d:Lg6/q$a;

    invoke-virtual {p0, v0, v1, p1}, Ld5/a$a;->a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V

    goto :goto_69

    :cond_44
    :goto_44
    iget-object v2, p0, Ld5/a$a;->b:Lq9/r;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->size()I

    move-result v2

    if-ge v1, v2, :cond_5a

    iget-object v2, p0, Ld5/a$a;->b:Lq9/r;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg6/q$a;

    invoke-virtual {p0, v0, v2, p1}, Ld5/a$a;->a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_44

    :cond_5a
    iget-object v1, p0, Ld5/a$a;->b:Lq9/r;

    iget-object v2, p0, Ld5/a$a;->d:Lg6/q$a;

    invoke-virtual {v1, v2}, Lq9/r;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    iget-object v1, p0, Ld5/a$a;->d:Lg6/q$a;

    invoke-virtual {p0, v0, v1, p1}, Ld5/a$a;->a(Lq9/t$a;Lg6/q$a;Lc5/q1;)V

    :cond_69
    :goto_69
    iget p1, v0, Lq9/t$a;->b:I

    iget-object v0, v0, Lq9/t$a;->a:[Ljava/lang/Object;

    invoke-static {p1, v0}, Lq9/m0;->r(I[Ljava/lang/Object;)Lq9/m0;

    move-result-object p1

    iput-object p1, p0, Ld5/a$a;->c:Lq9/m0;

    return-void
.end method

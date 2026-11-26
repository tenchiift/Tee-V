###### Class g6.f (g6.f)
.class public abstract Lg6/f;
.super Lg6/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lg6/a;"
    }
.end annotation


# instance fields
.field public final g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "TT;",
            "Lg6/f$b<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field public h:Landroid/os/Handler;

.field public i:Lc7/c0;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lg6/a;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lg6/f;->g:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final q()V
    .registers 4

    iget-object v0, p0, Lg6/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg6/f$b;

    iget-object v2, v1, Lg6/f$b;->a:Lg6/q;

    iget-object v1, v1, Lg6/f$b;->b:Lg6/e;

    invoke-interface {v2, v1}, Lg6/q;->g(Lg6/q$b;)V

    goto :goto_a

    :cond_1e
    return-void
.end method

.method public final r()V
    .registers 4

    iget-object v0, p0, Lg6/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg6/f$b;

    iget-object v2, v1, Lg6/f$b;->a:Lg6/q;

    iget-object v1, v1, Lg6/f$b;->b:Lg6/e;

    invoke-interface {v2, v1}, Lg6/q;->h(Lg6/q$b;)V

    goto :goto_a

    :cond_1e
    return-void
.end method

.method public u()V
    .registers 6

    iget-object v0, p0, Lg6/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg6/f$b;

    iget-object v3, v2, Lg6/f$b;->a:Lg6/q;

    iget-object v4, v2, Lg6/f$b;->c:Lg6/f$a;

    iget-object v2, v2, Lg6/f$b;->b:Lg6/e;

    invoke-interface {v3, v2}, Lg6/q;->f(Lg6/q$b;)V

    invoke-interface {v3, v4}, Lg6/q;->b(Lg6/u;)V

    invoke-interface {v3, v4}, Lg6/q;->j(Lcom/google/android/exoplayer2/drm/d;)V

    goto :goto_a

    :cond_26
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public abstract v(Ljava/lang/Object;Lg6/q$a;)Lg6/q$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lg6/q$a;",
            ")",
            "Lg6/q$a;"
        }
    .end annotation
.end method

.method public abstract w(Ljava/lang/Object;Lg6/a;Lc5/q1;)V
.end method

.method public final x(Ljava/lang/Object;Lg6/q;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lg6/q;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lg6/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ld7/a;->b(Z)V

    new-instance v1, Lg6/e;

    invoke-direct {v1, p0, p1}, Lg6/e;-><init>(Lg6/f;Ljava/lang/Object;)V

    new-instance v2, Lg6/f$a;

    invoke-direct {v2, p0, p1}, Lg6/f$a;-><init>(Lg6/f;Ljava/lang/Object;)V

    new-instance v3, Lg6/f$b;

    invoke-direct {v3, p2, v1, v2}, Lg6/f$b;-><init>(Lg6/q;Lg6/e;Lg6/f$a;)V

    invoke-virtual {v0, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lg6/f;->h:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2, p1, v2}, Lg6/q;->a(Landroid/os/Handler;Lg6/u;)V

    iget-object p1, p0, Lg6/f;->h:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p2, p1, v2}, Lg6/q;->i(Landroid/os/Handler;Lcom/google/android/exoplayer2/drm/d;)V

    iget-object p1, p0, Lg6/f;->i:Lc7/c0;

    invoke-interface {p2, v1, p1}, Lg6/q;->e(Lg6/q$b;Lc7/c0;)V

    iget-object p1, p0, Lg6/a;->b:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3d

    invoke-interface {p2, v1}, Lg6/q;->g(Lg6/q$b;)V

    :cond_3d
    return-void
.end method

###### Class g6.f.a (g6.f$a)
.class public final Lg6/f$a;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/u;
.implements Lcom/google/android/exoplayer2/drm/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public b:Lg6/u$a;

.field public c:Lcom/google/android/exoplayer2/drm/d$a;

.field public final synthetic d:Lg6/f;


# direct methods
.method public constructor <init>(Lg6/f;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/f$a;->d:Lg6/f;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lg6/a;->o(Lg6/q$a;)Lg6/u$a;

    move-result-object v1

    iput-object v1, p0, Lg6/f$a;->b:Lg6/u$a;

    iget-object p1, p1, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    new-instance v1, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, v0}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    iput-object v1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p2, p0, Lg6/f$a;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final B(ILg6/q$a;I)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1, p3}, Lcom/google/android/exoplayer2/drm/d$a;->c(I)V

    :cond_b
    return-void
.end method

.method public final G(ILg6/q$a;Ljava/lang/Exception;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1, p3}, Lcom/google/android/exoplayer2/drm/d$a;->d(Ljava/lang/Exception;)V

    :cond_b
    return-void
.end method

.method public final K(ILg6/q$a;Lg6/k;Lg6/n;Ljava/io/IOException;Z)V
    .registers 7

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p4}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p3, p2, p5, p6}, Lg6/u$a;->k(Lg6/k;Lg6/n;Ljava/io/IOException;Z)V

    :cond_f
    return-void
.end method

.method public final O(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->b()V

    :cond_b
    return-void
.end method

.method public final Q(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p3}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p2}, Lg6/u$a;->n(Lg6/n;)V

    :cond_f
    return-void
.end method

.method public final X(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p4}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lg6/u$a;->e(Lg6/k;Lg6/n;)V

    :cond_f
    return-void
.end method

.method public final Y(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p3}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p2}, Lg6/u$a;->c(Lg6/n;)V

    :cond_f
    return-void
.end method

.method public final a(ILg6/q$a;)Z
    .registers 10

    iget-object v0, p0, Lg6/f$a;->d:Lg6/f;

    if-eqz p2, :cond_10

    iget-object v1, p0, Lg6/f$a;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1, p2}, Lg6/f;->v(Ljava/lang/Object;Lg6/q$a;)Lg6/q$a;

    move-result-object p2

    if-nez p2, :cond_e

    const/4 p1, 0x0

    return p1

    :cond_e
    :goto_e
    move-object v4, p2

    goto :goto_12

    :cond_10
    const/4 p2, 0x0

    goto :goto_e

    :goto_12
    iget-object p2, p0, Lg6/f$a;->b:Lg6/u$a;

    iget v1, p2, Lg6/u$a;->a:I

    if-ne v1, p1, :cond_23

    iget-object p2, p2, Lg6/u$a;->b:Lg6/q$a;

    invoke-static {p2, v4}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_21

    goto :goto_23

    :cond_21
    move v3, p1

    goto :goto_31

    :cond_23
    :goto_23
    iget-object p2, v0, Lg6/a;->c:Lg6/u$a;

    new-instance v1, Lg6/u$a;

    iget-object v2, p2, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-wide/16 v5, 0x0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lg6/u$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;J)V

    iput-object v1, p0, Lg6/f$a;->b:Lg6/u$a;

    :goto_31
    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    iget p2, p1, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    if-ne p2, v3, :cond_3f

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    invoke-static {p1, v4}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4a

    :cond_3f
    iget-object p1, v0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    new-instance p2, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2, p1, v3, v4}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    iput-object p2, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    :cond_4a
    const/4 p1, 0x1

    return p1
.end method

.method public final b(Lg6/n;)Lg6/n;
    .registers 12

    iget-wide v6, p1, Lg6/n;->f:J

    iget-wide v8, p1, Lg6/n;->g:J

    cmp-long v0, v6, v6

    if-nez v0, :cond_d

    cmp-long v0, v8, v8

    if-nez v0, :cond_d

    return-object p1

    :cond_d
    new-instance v0, Lg6/n;

    iget v1, p1, Lg6/n;->a:I

    iget v2, p1, Lg6/n;->b:I

    iget-object v3, p1, Lg6/n;->c:Lcom/google/android/exoplayer2/Format;

    iget v4, p1, Lg6/n;->d:I

    iget-object v5, p1, Lg6/n;->e:Ljava/lang/Object;

    invoke-direct/range {v0 .. v9}, Lg6/n;-><init>(IILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    return-object v0
.end method

.method public final l(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->e()V

    :cond_b
    return-void
.end method

.method public final q(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p4}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lg6/u$a;->m(Lg6/k;Lg6/n;)V

    :cond_f
    return-void
.end method

.method public final s(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lg6/f$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->a()V

    :cond_b
    return-void
.end method

.method public final v(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lg6/f$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lg6/f$a;->b:Lg6/u$a;

    invoke-virtual {p0, p4}, Lg6/f$a;->b(Lg6/n;)Lg6/n;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lg6/u$a;->h(Lg6/k;Lg6/n;)V

    :cond_f
    return-void
.end method

###### Class g6.f.b (g6.f$b)
.class public final Lg6/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Lg6/q;

.field public final b:Lg6/e;

.field public final c:Lg6/f$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lg6/f<",
            "TT;>.a;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lg6/q;Lg6/e;Lg6/f$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/f$b;->a:Lg6/q;

    iput-object p2, p0, Lg6/f$b;->b:Lg6/e;

    iput-object p3, p0, Lg6/f$b;->c:Lg6/f$a;

    return-void
.end method

###### Class g6.e (g6.e)
.class public final synthetic Lg6/e;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/q$b;


# instance fields
.field public final synthetic a:Lg6/f;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lg6/f;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/e;->a:Lg6/f;

    iput-object p2, p0, Lg6/e;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Lg6/a;Lc5/q1;)V
    .registers 5

    iget-object v0, p0, Lg6/e;->a:Lg6/f;

    iget-object v1, p0, Lg6/e;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1, p1, p2}, Lg6/f;->w(Ljava/lang/Object;Lg6/a;Lc5/q1;)V

    return-void
.end method

###### Class c5.b1 (c5.b1)
.class public final Lc5/b1;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lg6/o;",
            "Lc5/b1$c;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/HashMap;

.field public final d:Lc5/m0;

.field public final e:Lg6/u$a;

.field public final f:Lcom/google/android/exoplayer2/drm/d$a;

.field public final g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lc5/b1$c;",
            "Lc5/b1$b;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/HashSet;

.field public i:Lg6/c0;

.field public j:Z

.field public k:Lc7/c0;


# direct methods
.method public constructor <init>(Lc5/m0;Ld5/a;Landroid/os/Handler;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/b1;->d:Lc5/m0;

    new-instance p1, Lg6/c0$a;

    invoke-direct {p1}, Lg6/c0$a;-><init>()V

    iput-object p1, p0, Lc5/b1;->i:Lg6/c0;

    new-instance p1, Ljava/util/IdentityHashMap;

    invoke-direct {p1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p1, p0, Lc5/b1;->b:Ljava/util/IdentityHashMap;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lc5/b1;->c:Ljava/util/HashMap;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc5/b1;->a:Ljava/util/ArrayList;

    new-instance p1, Lg6/u$a;

    invoke-direct {p1}, Lg6/u$a;-><init>()V

    iput-object p1, p0, Lc5/b1;->e:Lg6/u$a;

    new-instance v0, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/drm/d$a;-><init>()V

    iput-object v0, p0, Lc5/b1;->f:Lcom/google/android/exoplayer2/drm/d$a;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lc5/b1;->g:Ljava/util/HashMap;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lc5/b1;->h:Ljava/util/HashSet;

    if-eqz p2, :cond_5b

    new-instance v1, Lg6/u$a$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p3, v1, Lg6/u$a$a;->a:Landroid/os/Handler;

    iput-object p2, v1, Lg6/u$a$a;->b:Lg6/u;

    iget-object p1, p1, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    new-instance p1, Lcom/google/android/exoplayer2/drm/d$a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p3, p1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    iput-object p2, p1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    iget-object p2, v0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_5b
    return-void
.end method


# virtual methods
.method public final a(ILjava/util/ArrayList;Lg6/c0;)Lc5/q1;
    .registers 10

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_98

    iput-object p3, p0, Lc5/b1;->i:Lg6/c0;

    move p3, p1

    :goto_9
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v0, p1

    if-ge p3, v0, :cond_98

    sub-int v0, p3, p1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc5/b1$c;

    const/4 v1, 0x0

    iget-object v2, p0, Lc5/b1;->a:Ljava/util/ArrayList;

    if-lez p3, :cond_3c

    add-int/lit8 v3, p3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc5/b1$c;

    iget-object v4, v3, Lc5/b1$c;->a:Lg6/m;

    iget-object v4, v4, Lg6/m;->n:Lg6/m$a;

    iget v3, v3, Lc5/b1$c;->d:I

    iget-object v4, v4, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v4}, Lc5/q1;->o()I

    move-result v4

    add-int/2addr v4, v3

    iput v4, v0, Lc5/b1$c;->d:I

    iput-boolean v1, v0, Lc5/b1$c;->e:Z

    iget-object v1, v0, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    goto :goto_45

    :cond_3c
    iput v1, v0, Lc5/b1$c;->d:I

    iput-boolean v1, v0, Lc5/b1$c;->e:Z

    iget-object v1, v0, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    :goto_45
    iget-object v1, v0, Lc5/b1$c;->a:Lg6/m;

    iget-object v1, v1, Lg6/m;->n:Lg6/m$a;

    iget-object v1, v1, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v1}, Lc5/q1;->o()I

    move-result v1

    move v3, p3

    :goto_50
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_64

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc5/b1$c;

    iget v5, v4, Lc5/b1$c;->d:I

    add-int/2addr v5, v1

    iput v5, v4, Lc5/b1$c;->d:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_50

    :cond_64
    invoke-virtual {v2, p3, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object v1, p0, Lc5/b1;->c:Ljava/util/HashMap;

    iget-object v2, v0, Lc5/b1$c;->b:Ljava/lang/Object;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v1, p0, Lc5/b1;->j:Z

    if-eqz v1, :cond_94

    invoke-virtual {p0, v0}, Lc5/b1;->e(Lc5/b1$c;)V

    iget-object v1, p0, Lc5/b1;->b:Ljava/util/IdentityHashMap;

    invoke-virtual {v1}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_83

    iget-object v1, p0, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_94

    :cond_83
    iget-object v1, p0, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc5/b1$b;

    if-eqz v0, :cond_94

    iget-object v1, v0, Lc5/b1$b;->a:Lg6/q;

    iget-object v0, v0, Lc5/b1$b;->b:Lc5/a1;

    invoke-interface {v1, v0}, Lg6/q;->g(Lg6/q$b;)V

    :cond_94
    :goto_94
    add-int/lit8 p3, p3, 0x1

    goto/16 :goto_9

    :cond_98
    invoke-virtual {p0}, Lc5/b1;->b()Lc5/q1;

    move-result-object p1

    return-object p1
.end method

.method public final b()Lc5/q1;
    .registers 5

    iget-object v0, p0, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v0, Lc5/q1;->a:Lc5/q1$a;

    return-object v0

    :cond_b
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_29

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc5/b1$c;

    iput v2, v3, Lc5/b1$c;->d:I

    iget-object v3, v3, Lc5/b1$c;->a:Lg6/m;

    iget-object v3, v3, Lg6/m;->n:Lg6/m$a;

    iget-object v3, v3, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v3}, Lc5/q1;->o()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_29
    new-instance v1, Lc5/i1;

    iget-object v2, p0, Lc5/b1;->i:Lg6/c0;

    invoke-direct {v1, v0, v2}, Lc5/i1;-><init>(Ljava/util/ArrayList;Lg6/c0;)V

    return-object v1
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/b1$c;

    iget-object v2, v1, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/b1$b;

    if-eqz v1, :cond_2b

    iget-object v2, v1, Lc5/b1$b;->a:Lg6/q;

    iget-object v1, v1, Lc5/b1$b;->b:Lc5/a1;

    invoke-interface {v2, v1}, Lg6/q;->g(Lg6/q$b;)V

    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_6

    :cond_2f
    return-void
.end method

.method public final d(Lc5/b1$c;)V
    .registers 5

    iget-boolean v0, p1, Lc5/b1$c;->e:Z

    if-eqz v0, :cond_2b

    iget-object v0, p1, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc5/b1$b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lc5/b1$b;->c:Lc5/b1$a;

    iget-object v2, v0, Lc5/b1$b;->a:Lg6/q;

    iget-object v0, v0, Lc5/b1$b;->b:Lc5/a1;

    invoke-interface {v2, v0}, Lg6/q;->f(Lg6/q$b;)V

    invoke-interface {v2, v1}, Lg6/q;->b(Lg6/u;)V

    invoke-interface {v2, v1}, Lg6/q;->j(Lcom/google/android/exoplayer2/drm/d;)V

    iget-object v0, p0, Lc5/b1;->h:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    :cond_2b
    return-void
.end method

.method public final e(Lc5/b1$c;)V
    .registers 7

    iget-object v0, p1, Lc5/b1$c;->a:Lg6/m;

    new-instance v1, Lc5/a1;

    invoke-direct {v1, p0}, Lc5/a1;-><init>(Lc5/b1;)V

    new-instance v2, Lc5/b1$a;

    invoke-direct {v2, p0, p1}, Lc5/b1$a;-><init>(Lc5/b1;Lc5/b1$c;)V

    new-instance v3, Lc5/b1$b;

    invoke-direct {v3, v0, v1, v2}, Lc5/b1$b;-><init>(Lg6/q;Lc5/a1;Lc5/b1$a;)V

    iget-object v4, p0, Lc5/b1;->g:Ljava/util/HashMap;

    invoke-virtual {v4, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget p1, Ld7/j0;->a:I

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_1f

    goto :goto_23

    :cond_1f
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    :goto_23
    new-instance v3, Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-direct {v3, p1, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-virtual {v0, v3, v2}, Lg6/a;->a(Landroid/os/Handler;Lg6/u;)V

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_33

    goto :goto_37

    :cond_33
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p1

    :goto_37
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3, p1, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-virtual {v0, v3, v2}, Lg6/a;->i(Landroid/os/Handler;Lcom/google/android/exoplayer2/drm/d;)V

    iget-object p1, p0, Lc5/b1;->k:Lc7/c0;

    invoke-virtual {v0, v1, p1}, Lg6/a;->e(Lg6/q$b;Lc7/c0;)V

    return-void
.end method

.method public final f(Lg6/o;)V
    .registers 5

    iget-object v0, p0, Lc5/b1;->b:Ljava/util/IdentityHashMap;

    invoke-virtual {v0, p1}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc5/b1$c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lc5/b1$c;->a:Lg6/m;

    invoke-virtual {v2, p1}, Lg6/m;->l(Lg6/o;)V

    iget-object v2, v1, Lc5/b1$c;->c:Ljava/util/ArrayList;

    check-cast p1, Lg6/l;

    iget-object p1, p1, Lg6/l;->a:Lg6/q$a;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_22

    invoke-virtual {p0}, Lc5/b1;->c()V

    :cond_22
    invoke-virtual {p0, v1}, Lc5/b1;->d(Lc5/b1$c;)V

    return-void
.end method

.method public final g(II)V
    .registers 10

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    :goto_2
    if-lt p2, p1, :cond_3f

    iget-object v1, p0, Lc5/b1;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc5/b1$c;

    iget-object v3, p0, Lc5/b1;->c:Ljava/util/HashMap;

    iget-object v4, v2, Lc5/b1$c;->b:Ljava/lang/Object;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v2, Lc5/b1$c;->a:Lg6/m;

    iget-object v3, v3, Lg6/m;->n:Lg6/m$a;

    iget-object v3, v3, Lg6/i;->b:Lc5/q1;

    invoke-virtual {v3}, Lc5/q1;->o()I

    move-result v3

    neg-int v3, v3

    move v4, p2

    :goto_1f
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_33

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc5/b1$c;

    iget v6, v5, Lc5/b1$c;->d:I

    add-int/2addr v6, v3

    iput v6, v5, Lc5/b1$c;->d:I

    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_33
    iput-boolean v0, v2, Lc5/b1$c;->e:Z

    iget-boolean v1, p0, Lc5/b1;->j:Z

    if-eqz v1, :cond_3c

    invoke-virtual {p0, v2}, Lc5/b1;->d(Lc5/b1$c;)V

    :cond_3c
    add-int/lit8 p2, p2, -0x1

    goto :goto_2

    :cond_3f
    return-void
.end method

###### Class c5.b1.a (c5.b1$a)
.class public final Lc5/b1$a;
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
.field public final a:Lc5/b1$c;

.field public b:Lg6/u$a;

.field public c:Lcom/google/android/exoplayer2/drm/d$a;

.field public final synthetic d:Lc5/b1;


# direct methods
.method public constructor <init>(Lc5/b1;Lc5/b1$c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/b1$a;->d:Lc5/b1;

    iget-object v0, p1, Lc5/b1;->e:Lg6/u$a;

    iput-object v0, p0, Lc5/b1$a;->b:Lg6/u$a;

    iget-object p1, p1, Lc5/b1;->f:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p2, p0, Lc5/b1$a;->a:Lc5/b1$c;

    return-void
.end method


# virtual methods
.method public final B(ILg6/q$a;I)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1, p3}, Lcom/google/android/exoplayer2/drm/d$a;->c(I)V

    :cond_b
    return-void
.end method

.method public final G(ILg6/q$a;Ljava/lang/Exception;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1, p3}, Lcom/google/android/exoplayer2/drm/d$a;->d(Ljava/lang/Exception;)V

    :cond_b
    return-void
.end method

.method public final K(ILg6/q$a;Lg6/k;Lg6/n;Ljava/io/IOException;Z)V
    .registers 7

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3, p4, p5, p6}, Lg6/u$a;->k(Lg6/k;Lg6/n;Ljava/io/IOException;Z)V

    :cond_b
    return-void
.end method

.method public final O(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->b()V

    :cond_b
    return-void
.end method

.method public final Q(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3}, Lg6/u$a;->n(Lg6/n;)V

    :cond_b
    return-void
.end method

.method public final X(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3, p4}, Lg6/u$a;->e(Lg6/k;Lg6/n;)V

    :cond_b
    return-void
.end method

.method public final Y(ILg6/q$a;Lg6/n;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3}, Lg6/u$a;->c(Lg6/n;)V

    :cond_b
    return-void
.end method

.method public final a(ILg6/q$a;)Z
    .registers 12

    iget-object v0, p0, Lc5/b1$a;->a:Lc5/b1$c;

    const/4 v1, 0x0

    if-eqz p2, :cond_34

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    iget-object v4, v0, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_31

    iget-object v4, v0, Lc5/b1$c;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lg6/q$a;

    iget-wide v4, v4, Lg6/p;->d:J

    iget-wide v6, p2, Lg6/p;->d:J

    cmp-long v8, v4, v6

    if-nez v8, :cond_2e

    iget-object v1, p2, Lg6/p;->a:Ljava/lang/Object;

    iget-object v3, v0, Lc5/b1$c;->b:Ljava/lang/Object;

    sget v4, Lc5/a;->d:I

    invoke-static {v3, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    invoke-virtual {p2, v1}, Lg6/q$a;->b(Ljava/lang/Object;)Lg6/q$a;

    move-result-object v1

    goto :goto_31

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_31
    :goto_31
    if-nez v1, :cond_34

    return v2

    :cond_34
    move-object v6, v1

    iget p2, v0, Lc5/b1$c;->d:I

    add-int v5, p1, p2

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    iget p2, p1, Lg6/u$a;->a:I

    iget-object v0, p0, Lc5/b1$a;->d:Lc5/b1;

    if-ne p2, v5, :cond_49

    iget-object p1, p1, Lg6/u$a;->b:Lg6/q$a;

    invoke-static {p1, v6}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_56

    :cond_49
    iget-object p1, v0, Lc5/b1;->e:Lg6/u$a;

    new-instance v3, Lg6/u$a;

    iget-object v4, p1, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-wide/16 v7, 0x0

    invoke-direct/range {v3 .. v8}, Lg6/u$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;J)V

    iput-object v3, p0, Lc5/b1$a;->b:Lg6/u$a;

    :cond_56
    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    iget p2, p1, Lcom/google/android/exoplayer2/drm/d$a;->a:I

    const/4 v1, 0x1

    if-ne p2, v5, :cond_67

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/d$a;->b:Lg6/q$a;

    invoke-static {p1, v6}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_66

    goto :goto_67

    :cond_66
    return v1

    :cond_67
    :goto_67
    iget-object p1, v0, Lc5/b1;->f:Lcom/google/android/exoplayer2/drm/d$a;

    new-instance p2, Lcom/google/android/exoplayer2/drm/d$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p2, p1, v5, v6}, Lcom/google/android/exoplayer2/drm/d$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;)V

    iput-object p2, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    return v1
.end method

.method public final l(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->e()V

    :cond_b
    return-void
.end method

.method public final q(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3, p4}, Lg6/u$a;->m(Lg6/k;Lg6/n;)V

    :cond_b
    return-void
.end method

.method public final s(ILg6/q$a;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->c:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->a()V

    :cond_b
    return-void
.end method

.method public final v(ILg6/q$a;Lg6/k;Lg6/n;)V
    .registers 5

    invoke-virtual {p0, p1, p2}, Lc5/b1$a;->a(ILg6/q$a;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lc5/b1$a;->b:Lg6/u$a;

    invoke-virtual {p1, p3, p4}, Lg6/u$a;->h(Lg6/k;Lg6/n;)V

    :cond_b
    return-void
.end method

###### Class c5.b1.b (c5.b1$b)
.class public final Lc5/b1$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lg6/q;

.field public final b:Lc5/a1;

.field public final c:Lc5/b1$a;


# direct methods
.method public constructor <init>(Lg6/q;Lc5/a1;Lc5/b1$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/b1$b;->a:Lg6/q;

    iput-object p2, p0, Lc5/b1$b;->b:Lc5/a1;

    iput-object p3, p0, Lc5/b1$b;->c:Lc5/b1$a;

    return-void
.end method

###### Class c5.b1.c (c5.b1$c)
.class public final Lc5/b1$c;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/z0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Lg6/m;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/util/ArrayList;

.field public d:I

.field public e:Z


# direct methods
.method public constructor <init>(Lg6/q;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lg6/m;

    invoke-direct {v0, p1, p2}, Lg6/m;-><init>(Lg6/q;Z)V

    iput-object v0, p0, Lc5/b1$c;->a:Lg6/m;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc5/b1$c;->c:Ljava/util/ArrayList;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/b1$c;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lc5/b1$c;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final b()Lc5/q1;
    .registers 2

    iget-object v0, p0, Lc5/b1$c;->a:Lg6/m;

    iget-object v0, v0, Lg6/m;->n:Lg6/m$a;

    return-object v0
.end method

###### Class c5.a1 (c5.a1)
.class public final synthetic Lc5/a1;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/q$b;


# instance fields
.field public final synthetic a:Lc5/b1;


# direct methods
.method public synthetic constructor <init>(Lc5/b1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/a1;->a:Lc5/b1;

    return-void
.end method


# virtual methods
.method public final a(Lg6/a;Lc5/q1;)V
    .registers 3

    iget-object p1, p0, Lc5/a1;->a:Lc5/b1;

    iget-object p1, p1, Lc5/b1;->d:Lc5/m0;

    iget-object p1, p1, Lc5/m0;->g:Ld7/k;

    const/16 p2, 0x16

    invoke-interface {p1, p2}, Ld7/k;->k(I)Z

    return-void
.end method

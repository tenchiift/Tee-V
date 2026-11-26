###### Class com.google.android.gms.internal.cast.g (com.google.android.gms.internal.cast.g)
.class public final Lcom/google/android/gms/internal/cast/g;
.super Lcom/google/android/gms/internal/cast/c8;


# instance fields
.field public final a:Landroidx/mediarouter/media/w;

.field public final b:Ljava/util/HashMap;

.field public final c:Lcom/google/android/gms/internal/cast/i;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w;Lcom/google/android/gms/cast/framework/CastOptions;)V
    .registers 7

    const-string v0, "com.google.android.gms.cast.framework.internal.IMediaRouter"

    invoke-direct {p0, v0}, Lcom/google/android/gms/internal/cast/o;-><init>(Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-le p1, v0, :cond_75

    iget-boolean v1, p2, Lcom/google/android/gms/cast/framework/CastOptions;->j:Z

    iget-boolean p2, p2, Lcom/google/android/gms/cast/framework/CastOptions;->k:Z

    new-instance v2, Landroidx/mediarouter/media/n0$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    if-lt p1, v0, :cond_21

    iput-boolean v1, v2, Landroidx/mediarouter/media/n0$a;->a:Z

    :cond_21
    if-lt p1, v0, :cond_25

    iput-boolean p2, v2, Landroidx/mediarouter/media/n0$a;->b:Z

    :cond_25
    new-instance p1, Landroidx/mediarouter/media/n0;

    invoke-direct {p1, v2}, Landroidx/mediarouter/media/n0;-><init>(Landroidx/mediarouter/media/n0$a;)V

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iget-object v2, v0, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    iput-object p1, v0, Landroidx/mediarouter/media/w$d;->n:Landroidx/mediarouter/media/n0;

    iget-boolean v3, v0, Landroidx/mediarouter/media/w$d;->b:Z

    if-eqz v3, :cond_54

    if-nez v2, :cond_3b

    const/4 v2, 0x0

    goto :goto_3d

    :cond_3b
    iget-boolean v2, v2, Landroidx/mediarouter/media/n0;->b:Z

    :goto_3d
    iget-boolean p1, p1, Landroidx/mediarouter/media/n0;->b:Z

    if-eq v2, p1, :cond_54

    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->c:Landroidx/mediarouter/media/e;

    iget-object v0, v0, Landroidx/mediarouter/media/w$d;->w:Landroidx/mediarouter/media/o;

    iput-object v0, p1, Landroidx/mediarouter/media/p;->e:Landroidx/mediarouter/media/o;

    iget-boolean v0, p1, Landroidx/mediarouter/media/p;->f:Z

    if-nez v0, :cond_54

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/mediarouter/media/p;->f:Z

    iget-object p1, p1, Landroidx/mediarouter/media/p;->c:Landroidx/mediarouter/media/p$c;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_54
    if-eqz v1, :cond_5b

    sget-object p1, Lcom/google/android/gms/internal/cast/c2;->K:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    :cond_5b
    if-eqz p2, :cond_75

    new-instance p1, Lcom/google/android/gms/internal/cast/i;

    invoke-direct {p1}, Lcom/google/android/gms/internal/cast/i;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/g;->c:Lcom/google/android/gms/internal/cast/i;

    new-instance p2, Lcom/google/android/gms/internal/cast/d;

    invoke-direct {p2, p1}, Lcom/google/android/gms/internal/cast/d;-><init>(Lcom/google/android/gms/internal/cast/i;)V

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object p1, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iput-object p2, p1, Landroidx/mediarouter/media/w$d;->y:Lcom/google/android/gms/internal/cast/d;

    sget-object p1, Lcom/google/android/gms/internal/cast/c2;->L:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    :cond_75
    return-void
.end method


# virtual methods
.method public final e1(Landroid/support/v4/media/session/MediaSessionCompat;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Landroidx/mediarouter/media/w;->c:Z

    if-eqz v0, :cond_c

    invoke-static {p1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    iput-object p1, v0, Landroidx/mediarouter/media/w$d;->B:Landroid/support/v4/media/session/MediaSessionCompat;

    if-eqz p1, :cond_18

    new-instance v1, Landroidx/mediarouter/media/w$d$d;

    invoke-direct {v1, v0, p1}, Landroidx/mediarouter/media/w$d$d;-><init>(Landroidx/mediarouter/media/w$d;Landroid/support/v4/media/session/MediaSessionCompat;)V

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    iget-object p1, v0, Landroidx/mediarouter/media/w$d;->A:Landroidx/mediarouter/media/w$d$d;

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$d$d;->a()V

    :cond_20
    iput-object v1, v0, Landroidx/mediarouter/media/w$d;->A:Landroidx/mediarouter/media/w$d$d;

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroidx/mediarouter/media/w$d;->k()V

    :cond_27
    return-void
.end method

.method public final t1(Landroidx/mediarouter/media/v;I)V
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/media/w$a;

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v2, p1, v1, p2}, Landroidx/mediarouter/media/w;->a(Landroidx/mediarouter/media/v;Landroidx/mediarouter/media/w$a;I)V

    goto :goto_c

    :cond_1e
    return-void
.end method

.method public final u1(Landroidx/mediarouter/media/v;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/g;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/w$a;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/g;->a:Landroidx/mediarouter/media/w;

    invoke-virtual {v1, v0}, Landroidx/mediarouter/media/w;->g(Landroidx/mediarouter/media/w$a;)V

    goto :goto_c

    :cond_1e
    return-void
.end method

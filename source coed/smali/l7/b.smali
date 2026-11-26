###### Class l7.b (l7.b)
.class public final Ll7/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/google/android/gms/cast/framework/media/ImageHints;

.field public c:Landroid/net/Uri;

.field public d:Ll7/d;

.field public e:Ll7/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    new-instance v0, Lcom/google/android/gms/cast/framework/media/ImageHints;

    const/4 v1, -0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/google/android/gms/cast/framework/media/ImageHints;-><init>(III)V

    invoke-direct {p0, p1, v0}, Ll7/b;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/media/ImageHints;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/media/ImageHints;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll7/b;->a:Landroid/content/Context;

    iput-object p2, p0, Ll7/b;->b:Lcom/google/android/gms/cast/framework/media/ImageHints;

    invoke-virtual {p0}, Ll7/b;->b()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/net/Uri;)V
    .registers 6

    if-nez p1, :cond_6

    invoke-virtual {p0}, Ll7/b;->b()V

    return-void

    :cond_6
    iget-object v0, p0, Ll7/b;->c:Landroid/net/Uri;

    invoke-virtual {p1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    invoke-virtual {p0}, Ll7/b;->b()V

    iput-object p1, p0, Ll7/b;->c:Landroid/net/Uri;

    iget-object p1, p0, Ll7/b;->b:Lcom/google/android/gms/cast/framework/media/ImageHints;

    iget v0, p1, Lcom/google/android/gms/cast/framework/media/ImageHints;->b:I

    const/4 v1, 0x0

    iget-object v2, p0, Ll7/b;->a:Landroid/content/Context;

    if-eqz v0, :cond_29

    iget p1, p1, Lcom/google/android/gms/cast/framework/media/ImageHints;->c:I

    if-nez p1, :cond_21

    goto :goto_29

    :cond_21
    new-instance v3, Ll7/d;

    invoke-direct {v3, v2, v0, p1, p0}, Ll7/d;-><init>(Landroid/content/Context;IILl7/b;)V

    iput-object v3, p0, Ll7/b;->d:Ll7/d;

    goto :goto_30

    :cond_29
    :goto_29
    new-instance p1, Ll7/d;

    invoke-direct {p1, v2, v1, v1, p0}, Ll7/d;-><init>(Landroid/content/Context;IILl7/b;)V

    iput-object p1, p0, Ll7/b;->d:Ll7/d;

    :goto_30
    iget-object p1, p0, Ll7/b;->d:Ll7/d;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v0, p0, Ll7/b;->c:Landroid/net/Uri;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v3, 0x1

    new-array v3, v3, [Landroid/net/Uri;

    aput-object v0, v3, v1

    invoke-virtual {p1, v2, v3}, Landroid/os/AsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_44
    return-void
.end method

.method public final b()V
    .registers 4

    iget-object v0, p0, Ll7/b;->d:Ll7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    iput-object v1, p0, Ll7/b;->d:Ll7/d;

    :cond_b
    iput-object v1, p0, Ll7/b;->c:Landroid/net/Uri;

    return-void
.end method

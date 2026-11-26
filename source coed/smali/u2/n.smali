###### Class u2.n (u2.n)
.class public final Lu2/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lv2/c;

.field public final synthetic b:Ljava/util/UUID;

.field public final synthetic c:Lk2/g;

.field public final synthetic d:Landroid/content/Context;

.field public final synthetic e:Lu2/o;


# direct methods
.method public constructor <init>(Lu2/o;Lv2/c;Ljava/util/UUID;Lk2/g;Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/n;->e:Lu2/o;

    iput-object p2, p0, Lu2/n;->a:Lv2/c;

    iput-object p3, p0, Lu2/n;->b:Ljava/util/UUID;

    iput-object p4, p0, Lu2/n;->c:Lk2/g;

    iput-object p5, p0, Lu2/n;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lu2/n;->a:Lv2/c;

    iget-object v0, v0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v0, v0, Lv2/a$b;

    if-nez v0, :cond_43

    iget-object v0, p0, Lu2/n;->b:Ljava/util/UUID;

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lu2/n;->e:Lu2/o;

    iget-object v1, v1, Lu2/o;->c:Lt2/q;

    check-cast v1, Lt2/z;

    invoke-virtual {v1, v0}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lk2/p;->k()Z

    move-result v1

    if-nez v1, :cond_3b

    iget-object v1, p0, Lu2/n;->e:Lu2/o;

    iget-object v1, v1, Lu2/o;->b:Ls2/a;

    iget-object v2, p0, Lu2/n;->c:Lk2/g;

    check-cast v1, Ll2/c;

    invoke-virtual {v1, v0, v2}, Ll2/c;->g(Ljava/lang/String;Lk2/g;)V

    iget-object v1, p0, Lu2/n;->d:Landroid/content/Context;

    iget-object v2, p0, Lu2/n;->c:Lk2/g;

    invoke-static {v1, v0, v2}, Ls2/c;->a(Landroid/content/Context;Ljava/lang/String;Lk2/g;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lu2/n;->d:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_43

    :catchall_39
    move-exception v0

    goto :goto_4a

    :cond_3b
    const-string v0, "Calls to setForegroundAsync() must complete before a ListenableWorker signals completion of work by returning an instance of Result."

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    :goto_43
    iget-object v0, p0, Lu2/n;->a:Lv2/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv2/c;->i(Ljava/lang/Object;)Z
    :try_end_49
    .catchall {:try_start_0 .. :try_end_49} :catchall_39

    return-void

    :goto_4a
    iget-object v1, p0, Lu2/n;->a:Lv2/c;

    invoke-virtual {v1, v0}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    return-void
.end method

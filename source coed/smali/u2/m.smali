###### Class u2.m (u2.m)
.class public final Lu2/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic g:I


# instance fields
.field public final a:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Landroid/content/Context;

.field public final c:Lt2/p;

.field public final d:Landroidx/work/ListenableWorker;

.field public final e:Lu2/o;

.field public final f:Lw2/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkForegroundRunnable"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lt2/p;Landroidx/work/ListenableWorker;Lu2/o;Lw2/b;)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "LambdaLast"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    iput-object v0, p0, Lu2/m;->a:Lv2/c;

    iput-object p1, p0, Lu2/m;->b:Landroid/content/Context;

    iput-object p2, p0, Lu2/m;->c:Lt2/p;

    iput-object p3, p0, Lu2/m;->d:Landroidx/work/ListenableWorker;

    iput-object p4, p0, Lu2/m;->e:Lu2/o;

    iput-object p5, p0, Lu2/m;->f:Lw2/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "UnsafeExperimentalUsageError"
        }
    .end annotation

    iget-object v0, p0, Lu2/m;->c:Lt2/p;

    iget-boolean v0, v0, Lt2/p;->q:Z

    if-eqz v0, :cond_2b

    invoke-static {}, Lp0/a;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_2b

    :cond_d
    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    iget-object v1, p0, Lu2/m;->f:Lw2/a;

    check-cast v1, Lw2/b;

    iget-object v2, v1, Lw2/b;->c:Lw2/b$a;

    new-instance v3, Lu2/m$a;

    invoke-direct {v3, p0, v0}, Lu2/m$a;-><init>(Lu2/m;Lv2/c;)V

    invoke-virtual {v2, v3}, Lw2/b$a;->execute(Ljava/lang/Runnable;)V

    new-instance v2, Lu2/m$b;

    invoke-direct {v2, p0, v0}, Lu2/m$b;-><init>(Lu2/m;Lv2/c;)V

    iget-object v1, v1, Lw2/b;->c:Lw2/b$a;

    invoke-virtual {v0, v2, v1}, Lv2/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :cond_2b
    :goto_2b
    iget-object v0, p0, Lu2/m;->a:Lv2/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv2/c;->i(Ljava/lang/Object;)Z

    return-void
.end method

###### Class u2.m.a (u2.m$a)
.class public final Lu2/m$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lv2/c;

.field public final synthetic b:Lu2/m;


# direct methods
.method public constructor <init>(Lu2/m;Lv2/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/m$a;->b:Lu2/m;

    iput-object p2, p0, Lu2/m$a;->a:Lv2/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lu2/m$a;->b:Lu2/m;

    iget-object v0, v0, Lu2/m;->d:Landroidx/work/ListenableWorker;

    invoke-virtual {v0}, Landroidx/work/ListenableWorker;->getForegroundInfoAsync()Lt9/a;

    move-result-object v0

    iget-object v1, p0, Lu2/m$a;->a:Lv2/c;

    invoke-virtual {v1, v0}, Lv2/c;->k(Lt9/a;)Z

    return-void
.end method

###### Class u2.m.b (u2.m$b)
.class public final Lu2/m$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lv2/c;

.field public final synthetic b:Lu2/m;


# direct methods
.method public constructor <init>(Lu2/m;Lv2/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/m$b;->b:Lu2/m;

    iput-object p2, p0, Lu2/m$b;->a:Lv2/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    iget-object v0, p0, Lu2/m$b;->b:Lu2/m;

    iget-object v1, v0, Lu2/m;->a:Lv2/c;

    iget-object v2, v0, Lu2/m;->d:Landroidx/work/ListenableWorker;

    iget-object v3, v0, Lu2/m;->c:Lt2/p;

    const-string v4, "Worker was marked important ("

    :try_start_a
    iget-object v5, p0, Lu2/m$b;->a:Lv2/c;

    invoke-virtual {v5}, Lv2/a;->get()Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lk2/g;

    if-eqz v10, :cond_49

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    sget v5, Lu2/m;->g:I

    iget-object v3, v3, Lt2/p;->c:Ljava/lang/String;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Throwable;

    invoke-virtual {v4, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroidx/work/ListenableWorker;->setRunInForeground(Z)V

    iget-object v7, v0, Lu2/m;->e:Lu2/o;

    iget-object v11, v0, Lu2/m;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroidx/work/ListenableWorker;->getId()Ljava/util/UUID;

    move-result-object v9

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v8, Lv2/c;

    invoke-direct {v8}, Lv2/a;-><init>()V

    iget-object v0, v7, Lu2/o;->a:Lw2/a;

    new-instance v6, Lu2/n;

    invoke-direct/range {v6 .. v11}, Lu2/n;-><init>(Lu2/o;Lv2/c;Ljava/util/UUID;Lk2/g;Landroid/content/Context;)V

    check-cast v0, Lw2/b;

    invoke-virtual {v0, v6}, Lw2/b;->a(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v8}, Lv2/c;->k(Lt9/a;)Z

    return-void

    :catchall_47
    move-exception v0

    goto :goto_62

    :cond_49
    iget-object v0, v3, Lt2/p;->c:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") but did not provide ForegroundInfo"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_62
    .catchall {:try_start_a .. :try_end_62} :catchall_47

    :goto_62
    invoke-virtual {v1, v0}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    return-void
.end method

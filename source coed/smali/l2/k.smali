###### Class l2.k (l2.k)
.class public final Ll2/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lt9/a;

.field public final synthetic b:Lv2/c;

.field public final synthetic c:Ll2/m;


# direct methods
.method public constructor <init>(Ll2/m;Lv2/c;Lv2/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2/k;->c:Ll2/m;

    iput-object p2, p0, Ll2/k;->a:Lt9/a;

    iput-object p3, p0, Ll2/k;->b:Lv2/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Ll2/k;->b:Lv2/c;

    iget-object v1, p0, Ll2/k;->c:Ll2/m;

    :try_start_4
    iget-object v2, p0, Ll2/k;->a:Lt9/a;

    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v3, Ll2/m;->t:Ljava/lang/String;

    iget-object v3, v1, Ll2/m;->e:Lt2/p;

    iget-object v3, v3, Lt2/p;->c:Ljava/lang/String;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v2, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    invoke-virtual {v2}, Landroidx/work/ListenableWorker;->startWork()Lt9/a;

    move-result-object v2

    iput-object v2, v1, Ll2/m;->r:Lt9/a;

    invoke-virtual {v0, v2}, Lv2/c;->k(Lt9/a;)Z
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_25

    return-void

    :catchall_25
    move-exception v1

    invoke-virtual {v0, v1}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    return-void
.end method

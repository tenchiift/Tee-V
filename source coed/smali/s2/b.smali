###### Class s2.b (s2.b)
.class public final Ls2/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/work/impl/WorkDatabase;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ls2/c;


# direct methods
.method public constructor <init>(Ls2/c;Landroidx/work/impl/WorkDatabase;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls2/b;->c:Ls2/c;

    iput-object p2, p0, Ls2/b;->a:Landroidx/work/impl/WorkDatabase;

    iput-object p3, p0, Ls2/b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Ls2/b;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v0

    iget-object v1, p0, Ls2/b;->b:Ljava/lang/String;

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v1}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v0

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lt2/p;->b()Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, p0, Ls2/b;->c:Ls2/c;

    iget-object v1, v1, Ls2/c;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1b
    iget-object v2, p0, Ls2/b;->c:Ls2/c;

    iget-object v2, v2, Ls2/c;->f:Ljava/util/HashMap;

    iget-object v3, p0, Ls2/b;->b:Ljava/lang/String;

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Ls2/b;->c:Ls2/c;

    iget-object v2, v2, Ls2/c;->g:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Ls2/b;->c:Ls2/c;

    iget-object v2, v0, Ls2/c;->h:Lp2/d;

    iget-object v0, v0, Ls2/c;->g:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Lp2/d;->c(Ljava/util/Collection;)V

    monitor-exit v1

    return-void

    :catchall_36
    move-exception v0

    monitor-exit v1
    :try_end_38
    .catchall {:try_start_1b .. :try_end_38} :catchall_36

    throw v0

    :cond_39
    return-void
.end method

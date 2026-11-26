###### Class androidx.lifecycle.x (androidx.lifecycle.x)
.class public Landroidx/lifecycle/x;
.super Landroidx/lifecycle/w;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/lifecycle/w;-><init>()V

    return-void
.end method


# virtual methods
.method public i(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    const-string v0, "setValue"

    invoke-static {v0}, Landroidx/lifecycle/w;->a(Ljava/lang/String;)V

    iget v0, p0, Landroidx/lifecycle/w;->g:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/lifecycle/w;->g:I

    iput-object p1, p0, Landroidx/lifecycle/w;->e:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/lifecycle/w;->c(Landroidx/lifecycle/w$d;)V

    return-void
.end method

.method public final j(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/lifecycle/w;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/lifecycle/w;->f:Ljava/lang/Object;

    sget-object v2, Landroidx/lifecycle/w;->k:Ljava/lang/Object;

    if-ne v1, v2, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    iput-object p1, p0, Landroidx/lifecycle/w;->f:Ljava/lang/Object;

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_1c

    if-nez v1, :cond_12

    return-void

    :cond_12
    invoke-static {}, Lo/b;->s()Lo/b;

    move-result-object p1

    iget-object v0, p0, Landroidx/lifecycle/w;->j:Landroidx/lifecycle/w$a;

    invoke-virtual {p1, v0}, Lo/b;->t(Ljava/lang/Runnable;)V

    return-void

    :catchall_1c
    move-exception p1

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p1
.end method

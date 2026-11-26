###### Class o7.e0 (o7.e0)
.class public final Lo7/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lo7/g0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lo7/g0;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/e0;->a:Lo7/g0;

    iput-object p2, p0, Lo7/e0;->b:Ljava/lang/String;

    iput-object p3, p0, Lo7/e0;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lo7/e0;->a:Lo7/g0;

    iget-object v0, v0, Lo7/g0;->D:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lo7/e0;->a:Lo7/g0;

    iget-object v1, v1, Lo7/g0;->D:Ljava/util/HashMap;

    iget-object v2, p0, Lo7/e0;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li7/a$d;

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_2a

    if-eqz v1, :cond_1a

    iget-object v0, p0, Lo7/e0;->c:Ljava/lang/String;

    invoke-interface {v1, v0}, Li7/a$d;->a(Ljava/lang/String;)V

    return-void

    :cond_1a
    sget-object v0, Lo7/g0;->T:Lo7/b;

    iget-object v1, p0, Lo7/e0;->b:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "Discarded message for unknown namespace \'%s\'"

    invoke-virtual {v0, v1, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catchall_2a
    move-exception v1

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    throw v1
.end method

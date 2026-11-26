###### Class vh.e0 (vh.e0)
.class public final synthetic Lvh/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lnh/u;

.field public final synthetic b:J


# direct methods
.method public synthetic constructor <init>(Lnh/u;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/e0;->a:Lnh/u;

    iput-wide p2, p0, Lvh/e0;->b:J

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, p0, Lvh/e0;->a:Lnh/u;

    iget-wide v2, p0, Lvh/e0;->b:J

    invoke-virtual {v0, v2, v3}, Lnh/u;->i(J)Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_3d

    :cond_13
    :try_start_13
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->e:Lah/i0;

    iget-object v4, v0, Lnh/u;->b:Lng/e;

    const-wide/16 v6, 0x0

    const/4 v8, 0x6

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    iput-object v2, v0, Lnh/u;->d:Lng/h;

    iget-object v4, v0, Lnh/u;->b:Lng/e;

    const-wide/16 v6, 0x0

    const/4 v8, 0x4

    const/4 v5, 0x1

    invoke-static/range {v3 .. v8}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    iput-object v2, v0, Lnh/u;->k:Lng/h;
    :try_end_32
    .catchall {:try_start_13 .. :try_end_32} :catchall_38

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_38
    move-exception v0

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0

    :cond_3d
    :goto_3d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

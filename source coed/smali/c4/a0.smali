###### Class c4.a0 (c4.a0)
.class public final Lc4/a0;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lc4/a0;->a:Ljava/lang/Object;

    iput-object p2, p0, Lc4/a0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Lv1/g;

    const/4 v1, 0x1

    const-string v2, "SELECT long_value FROM Preference where `key`=?"

    invoke-static {v1, v2}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v2

    invoke-virtual {v2, v1, p1}, Lv1/i;->k(ILjava/lang/String;)V

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v2}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object p1

    :try_start_15
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_24

    goto :goto_2f

    :cond_24
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1
    :try_end_2c
    .catchall {:try_start_15 .. :try_end_2c} :catchall_2d

    goto :goto_2f

    :catchall_2d
    move-exception v0

    goto :goto_36

    :cond_2f
    :goto_2f
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    return-object v1

    :goto_36
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v2}, Lv1/i;->l()V

    throw v0
.end method

.method public b(Lt2/c;)V
    .registers 4

    iget-object v0, p0, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Lv1/g;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_a
    iget-object v1, p0, Lc4/a0;->b:Ljava/lang/Object;

    check-cast v1, Lt2/d;

    invoke-virtual {v1, p1}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_14
    .catchall {:try_start_a .. :try_end_14} :catchall_18

    invoke-virtual {v0}, Lv1/g;->f()V

    return-void

    :catchall_18
    move-exception p1

    invoke-virtual {v0}, Lv1/g;->f()V

    throw p1
.end method

.method public c()Z
    .registers 3

    iget-object v0, p0, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    return v1
.end method

.method public d()V
    .registers 7

    invoke-virtual {p0}, Lc4/a0;->c()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lwf/e;

    invoke-direct {v2, p0}, Lwf/e;-><init>(Lc4/a0;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_29

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_29
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

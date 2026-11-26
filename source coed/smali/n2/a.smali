###### Class n2.a (n2.a)
.class public final Ln2/a;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "Alarms"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;ILjava/lang/String;)V
    .registers 6

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-static {p0, p2}, Ln2/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_15

    const/high16 v1, 0x24000000

    goto :goto_17

    :cond_15
    const/high16 v1, 0x20000000

    :goto_17
    invoke-static {p0, p1, p2, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz p0, :cond_2c

    if-eqz v0, :cond_2c

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Throwable;

    invoke-virtual {p1, p2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    :cond_2c
    return-void
.end method

.method public static b(Landroid/content/Context;Ll2/j;Ljava/lang/String;J)V
    .registers 8

    iget-object p1, p1, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {p1}, Landroidx/work/impl/WorkDatabase;->k()Lt2/h;

    move-result-object v0

    invoke-virtual {v0, p2}, Lt2/h;->a(Ljava/lang/String;)Lt2/e;

    move-result-object v1

    if-eqz v1, :cond_17

    iget p1, v1, Lt2/e;->b:I

    invoke-static {p0, p1, p2}, Ln2/a;->a(Landroid/content/Context;ILjava/lang/String;)V

    iget p1, v1, Lt2/e;->b:I

    invoke-static {p0, p1, p2, p3, p4}, Ln2/a;->c(Landroid/content/Context;ILjava/lang/String;J)V

    return-void

    :cond_17
    new-instance v1, Lu2/e;

    invoke-direct {v1, p1}, Lu2/e;-><init>(Landroidx/work/impl/WorkDatabase;)V

    const-class p1, Lu2/e;

    monitor-enter p1

    :try_start_1f
    const-string v2, "next_alarm_manager_id"

    invoke-virtual {v1, v2}, Lu2/e;->a(Ljava/lang/String;)I

    move-result v1

    monitor-exit p1
    :try_end_26
    .catchall {:try_start_1f .. :try_end_26} :catchall_32

    new-instance p1, Lt2/e;

    invoke-direct {p1, p2, v1}, Lt2/e;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, p1}, Lt2/h;->b(Lt2/e;)V

    invoke-static {p0, v1, p2, p3, p4}, Ln2/a;->c(Landroid/content/Context;ILjava/lang/String;J)V

    return-void

    :catchall_32
    move-exception p0

    :try_start_33
    monitor-exit p1
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p0
.end method

.method public static c(Landroid/content/Context;ILjava/lang/String;J)V
    .registers 8

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_11

    const/high16 v1, 0xc000000

    goto :goto_13

    :cond_11
    const/high16 v1, 0x8000000

    :goto_13
    invoke-static {p0, p2}, Ln2/b;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-static {p0, p1, p2, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    if-eqz v0, :cond_21

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p3, p4, p0}, Landroid/app/AlarmManager;->setExact(IJLandroid/app/PendingIntent;)V

    :cond_21
    return-void
.end method

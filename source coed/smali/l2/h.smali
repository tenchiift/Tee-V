###### Class l2.h (l2.h)
.class public final Ll2/h;
.super Lv1/g$b;


# virtual methods
.method public final a(La2/a;)V
    .registers 7

    invoke-virtual {p1}, La2/a;->a()V

    :try_start_3
    sget v0, Landroidx/work/impl/WorkDatabase;->k:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DELETE FROM workspec WHERE state IN (2, 3, 5) AND (period_start_time + minimum_retention_duration) < "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Landroidx/work/impl/WorkDatabase;->j:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " AND (SELECT COUNT(*)=0 FROM dependency WHERE     prerequisite_id=id AND     work_spec_id NOT IN         (SELECT id FROM workspec WHERE state IN (2, 3, 5)))"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, La2/a;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, La2/a;->k()V
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_29

    invoke-virtual {p1}, La2/a;->b()V

    return-void

    :catchall_29
    move-exception v0

    invoke-virtual {p1}, La2/a;->b()V

    throw v0
.end method

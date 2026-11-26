###### Class bg.g (bg.g)
.class public final Lbg/g;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Callback;
.implements Lcd/j0;
.implements Lcd/d;
.implements Ly3/g$a;


# instance fields
.field public a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcd/k0;Lzc/z1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbg/g;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lbg/g;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final o(J)Ljava/lang/String;
    .registers 7

    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x3e8

    cmp-long v4, p0, v0

    if-ltz v4, :cond_e

    div-long/2addr p0, v2

    invoke-static {p0, p1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    neg-long p0, p0

    div-long/2addr p0, v2

    invoke-static {p0, p1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const-string v0, "-"

    if-eqz p1, :cond_25

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_25
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public a()I
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_4f

    :cond_e
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v2

    if-nez v2, :cond_1e

    invoke-virtual {v0}, Lk7/d;->m()Z

    move-result v2

    if-nez v2, :cond_4f

    :cond_1e
    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v2

    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v3, v2

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p0}, Lbg/g;->e()I

    move-result v0

    invoke-virtual {p0}, Lbg/g;->d()I

    move-result v2

    sget-object v4, Lo7/a;->a:Ljava/util/regex/Pattern;

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    :cond_40
    invoke-virtual {p0}, Lbg/g;->b()I

    move-result v0

    sget-object v2, Lo7/a;->a:Ljava/util/regex/Pattern;

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    :cond_4f
    :goto_4f
    return v1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashMap;

    check-cast p1, Landroid/database/Cursor;

    sget-object v1, Ly3/g;->e:Lp3/b;

    :goto_8
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    if-nez v3, :cond_2b

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b
    new-instance v1, Ly3/g$b;

    const/4 v2, 0x1

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Ly3/g$b;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_3e
    const/4 p1, 0x0

    return-object p1
.end method

.method public b()I
    .registers 6

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const-wide/16 v1, 0x1

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_57

    :cond_f
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v3

    if-nez v3, :cond_39

    invoke-virtual {v0}, Lk7/d;->m()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-virtual {v0}, Lk7/d;->e()Lcom/google/android/gms/cast/MediaQueueItem;

    move-result-object v0

    if-eqz v0, :cond_57

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaQueueItem;->a:Lcom/google/android/gms/cast/MediaInfo;

    if-eqz v0, :cond_57

    iget-wide v3, v0, Lcom/google/android/gms/cast/MediaInfo;->e:J

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_57

    :cond_30
    invoke-virtual {v0}, Lk7/d;->i()J

    move-result-wide v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    goto :goto_57

    :cond_39
    invoke-virtual {p0}, Lbg/g;->j()Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_44

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_57

    :cond_44
    invoke-virtual {p0}, Lbg/g;->h()Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_4f

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    goto :goto_57

    :cond_4f
    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v3

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    :cond_57
    :goto_57
    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-int v0, v1

    const/4 v1, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lcd/k0;

    invoke-virtual {v0, p1, p2}, Lcd/k0;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method

.method public d()I
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    if-eqz v0, :cond_43

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_43

    :cond_17
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_23

    return v1

    :cond_23
    invoke-virtual {p0}, Lbg/g;->h()Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v0, v2

    invoke-virtual {p0}, Lbg/g;->b()I

    move-result v2

    sget-object v3, Lo7/a;->a:Ljava/util/regex/Pattern;

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    :cond_43
    :goto_43
    invoke-virtual {p0}, Lbg/g;->b()I

    move-result v0

    return v0
.end method

.method public e()I
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_42

    :cond_22
    invoke-virtual {p0}, Lbg/g;->i()Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v0, v2

    invoke-virtual {p0}, Lbg/g;->b()I

    move-result v2

    sget-object v3, Lo7/a;->a:Ljava/util/regex/Pattern;

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0

    :cond_42
    :goto_42
    return v1
.end method

.method public g()J
    .registers 3

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_36

    :cond_17
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {p0}, Lbg/g;->k()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_26
    invoke-virtual {p0}, Lbg/g;->i()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_31

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_31
    invoke-virtual {v0}, Lk7/d;->d()J

    move-result-wide v0

    return-wide v0

    :cond_36
    :goto_36
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public h()Ljava/lang/Long;
    .registers 11

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_5e

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-nez v0, :cond_21

    goto :goto_5e

    :cond_21
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v1

    if-eqz v1, :cond_5e

    iget-object v1, v1, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-eqz v1, :cond_5e

    iget-object v1, v0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_32
    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v3, v0, Lk7/d;->c:Lo7/n;

    iget-object v0, v3, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    const-wide/16 v4, 0x0

    if-nez v0, :cond_40

    goto :goto_55

    :cond_40
    iget-object v0, v0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-nez v0, :cond_45

    goto :goto_55

    :cond_45
    iget-wide v6, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->b:J

    iget-boolean v0, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->d:Z

    if-nez v0, :cond_54

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/16 v8, -0x1

    invoke-virtual/range {v3 .. v9}, Lo7/n;->e(DJJ)J

    move-result-wide v4

    goto :goto_55

    :cond_54
    move-wide v4, v6

    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_32 .. :try_end_56} :catchall_5b

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :catchall_5b
    move-exception v0

    :try_start_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v0

    :cond_5e
    :goto_5e
    const/4 v0, 0x0

    return-object v0
.end method

.method public i()Ljava/lang/Long;
    .registers 11

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-nez v0, :cond_22

    goto :goto_6a

    :cond_22
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v2

    if-eqz v2, :cond_6a

    iget-object v2, v2, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-eqz v2, :cond_6a

    iget-object v2, v0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v2

    :try_start_33
    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v3, v0, Lk7/d;->c:Lo7/n;

    iget-object v0, v3, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    const-wide/16 v4, 0x0

    if-nez v0, :cond_41

    goto :goto_61

    :cond_41
    iget-object v0, v0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-nez v0, :cond_46

    goto :goto_61

    :cond_46
    iget-wide v6, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->a:J

    iget-boolean v1, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->c:Z

    if-eqz v1, :cond_56

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/16 v8, -0x1

    invoke-virtual/range {v3 .. v9}, Lo7/n;->e(DJJ)J

    move-result-wide v3

    move-wide v4, v3

    goto :goto_57

    :cond_56
    move-wide v4, v6

    :goto_57
    iget-boolean v1, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->d:Z

    if-eqz v1, :cond_61

    iget-wide v0, v0, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->b:J

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    :cond_61
    :goto_61
    monitor-exit v2
    :try_end_62
    .catchall {:try_start_33 .. :try_end_62} :catchall_67

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :catchall_67
    move-exception v0

    :try_start_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v0

    :cond_6a
    :goto_6a
    return-object v1
.end method

.method public j()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_57

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_57

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_57

    :cond_18
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_2f

    :cond_25
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    if-nez v0, :cond_31

    :cond_2f
    :goto_2f
    move-object v0, v1

    goto :goto_33

    :cond_31
    iget-object v0, v0, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    :goto_33
    if-eqz v0, :cond_57

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    const-string v2, "com.google.android.gms.cast.metadata.SECTION_DURATION"

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-virtual {p0}, Lbg/g;->k()Ljava/lang/Long;

    move-result-object v3

    if-eqz v3, :cond_57

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const/4 v1, 0x5

    invoke-static {v1, v2}, Lcom/google/android/gms/cast/MediaMetadata;->g(ILjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    add-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_57
    :goto_57
    return-object v1
.end method

.method public k()Ljava/lang/Long;
    .registers 6

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_64

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_64

    :cond_18
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v2

    iget-object v3, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v3, Lk7/d;

    if-eqz v3, :cond_37

    invoke-virtual {v3}, Lk7/d;->j()Z

    move-result v3

    if-nez v3, :cond_2d

    goto :goto_37

    :cond_2d
    iget-object v3, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v3, Lk7/d;

    invoke-virtual {v3}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v3

    if-nez v3, :cond_39

    :cond_37
    :goto_37
    move-object v3, v1

    goto :goto_3b

    :cond_39
    iget-object v3, v3, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    :goto_3b
    if-eqz v2, :cond_64

    if-eqz v3, :cond_64

    iget-object v2, v3, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    const-string v3, "com.google.android.gms.cast.metadata.SECTION_START_TIME_IN_MEDIA"

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_64

    const-string v4, "com.google.android.gms.cast.metadata.SECTION_DURATION"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_57

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-eqz v0, :cond_64

    :cond_57
    const/4 v0, 0x5

    invoke-static {v0, v3}, Lcom/google/android/gms/cast/MediaMetadata;->g(ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_64
    :goto_64
    return-object v1
.end method

.method public l()Ljava/lang/Long;
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_2f

    :cond_18
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-wide v2, v0, Lcom/google/android/gms/cast/MediaInfo;->m:J

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_2f

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    :cond_2f
    :goto_2f
    return-object v1
.end method

.method public m(J)Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_66

    :cond_d
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x1

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v2

    if-nez v2, :cond_1c

    :cond_1a
    const/4 v2, 0x1

    goto :goto_2d

    :cond_1c
    iget-object v2, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v2, Lk7/d;

    invoke-virtual {v2}, Lk7/d;->l()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-virtual {p0}, Lbg/g;->l()Ljava/lang/Long;

    move-result-object v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x2

    :goto_2d
    add-int/lit8 v2, v2, -0x1

    if-eq v2, v1, :cond_4c

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v0

    if-eqz v0, :cond_42

    invoke-virtual {p0}, Lbg/g;->k()Ljava/lang/Long;

    move-result-object v0

    if-nez v0, :cond_42

    invoke-static {p1, p2}, Lbg/g;->o(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_42
    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v0

    sub-long/2addr p1, v0

    invoke-static {p1, p2}, Lbg/g;->o(J)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4c
    invoke-virtual {p0}, Lbg/g;->l()Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-static {}, Ljava/text/DateFormat;->getTimeInstance()Ljava/text/DateFormat;

    move-result-object v2

    new-instance v3, Ljava/util/Date;

    add-long/2addr v0, p1

    invoke-direct {v3, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_66
    :goto_66
    const/4 p1, 0x0

    return-object p1
.end method

.method public n(J)Z
    .registers 9

    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_2c

    :cond_e
    iget-object v0, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast v0, Lk7/d;

    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v0

    if-nez v0, :cond_19

    return v1

    :cond_19
    invoke-virtual {p0}, Lbg/g;->d()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {p0}, Lbg/g;->g()J

    move-result-wide v4

    add-long/2addr v4, v2

    sub-long/2addr v4, p1

    const-wide/16 p1, 0x2710

    cmp-long v0, v4, p1

    if-gez v0, :cond_2c

    const/4 p1, 0x1

    return p1

    :cond_2c
    :goto_2c
    return v1
.end method

.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .registers 3

    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .registers 3

    :try_start_0
    iget-object p1, p0, Lbg/g;->a:Ljava/lang/Object;

    check-cast p1, Lpc/l;

    invoke-interface {p1, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

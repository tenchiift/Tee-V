###### Class o7.n (o7.n)
.class public final Lo7/n;
.super Lo7/s;


# static fields
.field public static final A:Ljava/lang/String;


# instance fields
.field public e:J

.field public f:Lcom/google/android/gms/cast/MediaStatus;

.field public g:Ljava/lang/Long;

.field public h:Lk7/f0;

.field public i:I

.field public final j:Lo7/q;

.field public final k:Lo7/q;

.field public final l:Lo7/q;

.field public final m:Lo7/q;

.field public final n:Lo7/q;

.field public final o:Lo7/q;

.field public final p:Lo7/q;

.field public final q:Lo7/q;

.field public final r:Lo7/q;

.field public final s:Lo7/q;

.field public final t:Lo7/q;

.field public final u:Lo7/q;

.field public final v:Lo7/q;

.field public final w:Lo7/q;

.field public final x:Lo7/q;

.field public final y:Lo7/q;

.field public z:Lcom/google/android/gms/tasks/TaskCompletionSource;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/tasks/TaskCompletionSource<",
            "Lcom/google/android/gms/cast/SessionState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Lo7/a;->a:Ljava/util/regex/Pattern;

    const-string v0, "urn:x-cast:"

    const-string v1, "com.google.cast.media"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lo7/n;->A:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 23

    move-object/from16 v0, p0

    sget-object v1, Lo7/n;->A:Ljava/lang/String;

    invoke-direct {v0, v1}, Lo7/s;-><init>(Ljava/lang/String;)V

    const/4 v1, -0x1

    iput v1, v0, Lo7/n;->i:I

    new-instance v1, Lo7/q;

    const-wide/32 v2, 0x5265c00

    invoke-direct {v1, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v1, v0, Lo7/n;->j:Lo7/q;

    new-instance v4, Lo7/q;

    invoke-direct {v4, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v4, v0, Lo7/n;->k:Lo7/q;

    new-instance v5, Lo7/q;

    invoke-direct {v5, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v5, v0, Lo7/n;->l:Lo7/q;

    new-instance v6, Lo7/q;

    invoke-direct {v6, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v6, v0, Lo7/n;->m:Lo7/q;

    new-instance v7, Lo7/q;

    const-wide/16 v8, 0x2710

    invoke-direct {v7, v8, v9}, Lo7/q;-><init>(J)V

    iput-object v7, v0, Lo7/n;->n:Lo7/q;

    new-instance v8, Lo7/q;

    invoke-direct {v8, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v8, v0, Lo7/n;->o:Lo7/q;

    new-instance v9, Lo7/q;

    invoke-direct {v9, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v9, v0, Lo7/n;->p:Lo7/q;

    new-instance v10, Lo7/q;

    invoke-direct {v10, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v10, v0, Lo7/n;->q:Lo7/q;

    new-instance v11, Lo7/q;

    invoke-direct {v11, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v11, v0, Lo7/n;->r:Lo7/q;

    new-instance v12, Lo7/q;

    invoke-direct {v12, v2, v3}, Lo7/q;-><init>(J)V

    new-instance v13, Lo7/q;

    invoke-direct {v13, v2, v3}, Lo7/q;-><init>(J)V

    new-instance v14, Lo7/q;

    invoke-direct {v14, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v14, v0, Lo7/n;->s:Lo7/q;

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    move-object/from16 v16, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    move-object/from16 v17, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->t:Lo7/q;

    move-object/from16 v18, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->v:Lo7/q;

    move-object/from16 v19, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->u:Lo7/q;

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->w:Lo7/q;

    move-object/from16 v20, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->x:Lo7/q;

    move-object/from16 v21, v15

    new-instance v15, Lo7/q;

    invoke-direct {v15, v2, v3}, Lo7/q;-><init>(J)V

    iput-object v15, v0, Lo7/n;->y:Lo7/q;

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v4}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v5}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v6}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v7}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v8}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v9}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v10}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v11}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v12}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v13}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v14}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v16

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v18

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v19

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v20

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0, v15}, Lo7/s;->a(Lo7/q;)V

    invoke-virtual {v0}, Lo7/n;->g()V

    return-void
.end method

.method public static f(Lorg/json/JSONObject;)Lo7/m;
    .registers 4

    invoke-static {p0}, Lcom/google/android/gms/cast/MediaError;->f(Lorg/json/JSONObject;)Lcom/google/android/gms/cast/MediaError;

    new-instance v0, Lo7/m;

    invoke-direct {v0}, Lo7/m;-><init>()V

    const-string v1, "customData"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    :cond_13
    return-object v0
.end method

.method public static m(Lorg/json/JSONArray;)[I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_b
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1a

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_1a
    return-object v0
.end method


# virtual methods
.method public final d(Lo7/o;IJILjava/lang/Integer;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/lang/IllegalStateException;,
            Lo7/l;
        }
    .end annotation

    const-wide/16 v0, -0x1

    cmp-long v2, p3, v0

    if-eqz v2, :cond_26

    const-wide/16 v0, 0x0

    cmp-long v3, p3, v0

    if-ltz v3, :cond_d

    goto :goto_26

    :cond_d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const/16 p5, 0x35

    invoke-direct {p2, p5}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string p5, "playPosition cannot be negative: "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_26
    :goto_26
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lo7/s;->b()J

    move-result-wide v3

    :try_start_2f
    const-string v1, "requestId"

    invoke-virtual {v0, v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "type"

    const-string v5, "QUEUE_UPDATE"

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "mediaSessionId"

    invoke-virtual {p0}, Lo7/n;->p()J

    move-result-wide v5

    invoke-virtual {v0, v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p2, :cond_4b

    const-string v1, "currentItemId"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_4b
    if-eqz p5, :cond_52

    const-string p2, "jump"

    invoke-virtual {v0, p2, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_52
    invoke-static {p6}, Lp7/a;->b(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_5d

    const-string p5, "repeatMode"

    invoke-virtual {v0, p5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5d
    if-eqz v2, :cond_6b

    const-string p2, "currentTime"

    long-to-double p3, p3

    const-wide p5, 0x408f400000000000L    # 1000.0

    div-double/2addr p3, p5

    invoke-virtual {v0, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_6b
    iget p2, p0, Lo7/n;->i:I

    const/4 p3, -0x1

    if-eq p2, p3, :cond_72

    const/4 p3, 0x1

    goto :goto_73

    :cond_72
    const/4 p3, 0x0

    :goto_73
    if-eqz p3, :cond_7a

    const-string p3, "sequenceNumber"

    invoke-virtual {v0, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_7a
    .catch Lorg/json/JSONException; {:try_start_2f .. :try_end_7a} :catch_7a

    :catch_7a
    :cond_7a
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, v3, v4, p2}, Lo7/s;->c(JLjava/lang/String;)V

    new-instance p2, Lo7/k;

    invoke-direct {p2, p0, p1}, Lo7/k;-><init>(Lo7/n;Lo7/o;)V

    iget-object p1, p0, Lo7/n;->s:Lo7/q;

    invoke-virtual {p1, v3, v4, p2}, Lo7/q;->a(JLo7/o;)V

    return-void
.end method

.method public final e(DJJ)J
    .registers 12

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lo7/n;->e:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_e

    move-wide v0, v2

    :cond_e
    cmp-long v4, v0, v2

    if-nez v4, :cond_13

    return-wide p3

    :cond_13
    long-to-double v0, v0

    mul-double v0, v0, p1

    double-to-long p1, v0

    add-long/2addr p3, p1

    cmp-long p1, p5, v2

    if-lez p1, :cond_21

    cmp-long p1, p3, p5

    if-lez p1, :cond_21

    return-wide p5

    :cond_21
    cmp-long p1, p3, v2

    if-ltz p1, :cond_26

    return-wide p3

    :cond_26
    return-wide v2
.end method

.method public final g()V
    .registers 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lo7/n;->e:J

    const/4 v0, 0x0

    iput-object v0, p0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    iget-object v0, p0, Lo7/s;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo7/q;

    const/16 v2, 0x7d2

    invoke-virtual {v1, v2}, Lo7/q;->f(I)Z

    goto :goto_d

    :cond_1f
    return-void
.end method

.method public final h(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5

    const-string v0, "sequenceNumber"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 p2, -0x1

    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lo7/n;->i:I

    return-void

    :cond_10
    const-string p1, " message is missing a sequence number."

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    iget-object v0, p0, Lo7/s;->a:Lo7/b;

    iget-object v1, v0, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final i()V
    .registers 4

    iget-object v0, p0, Lo7/n;->h:Lk7/f0;

    if-eqz v0, :cond_32

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v1, v0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$b;

    invoke-interface {v2}, Lk7/d$b;->b()V

    goto :goto_c

    :cond_1c
    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_22

    :cond_32
    return-void
.end method

.method public final j()V
    .registers 4

    iget-object v0, p0, Lo7/n;->h:Lk7/f0;

    if-eqz v0, :cond_32

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v1, v0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$b;

    invoke-interface {v2}, Lk7/d$b;->l()V

    goto :goto_c

    :cond_1c
    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_22

    :cond_32
    return-void
.end method

.method public final k()V
    .registers 4

    iget-object v0, p0, Lo7/n;->h:Lk7/f0;

    if-eqz v0, :cond_32

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v1, v0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$b;

    invoke-interface {v2}, Lk7/d$b;->d()V

    goto :goto_c

    :cond_1c
    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Lk7/d$a;->b()V

    goto :goto_22

    :cond_32
    return-void
.end method

.method public final l()V
    .registers 8

    iget-object v0, p0, Lo7/n;->h:Lk7/f0;

    if-eqz v0, :cond_9c

    iget-object v0, v0, Lk7/f0;->a:Lk7/d;

    iget-object v1, v0, Lk7/d;->j:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_70

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/h0;

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v3

    if-eqz v3, :cond_38

    iget-boolean v3, v2, Lk7/h0;->d:Z

    if-nez v3, :cond_38

    iget-object v3, v2, Lk7/h0;->e:Lk7/d;

    iget-object v3, v3, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-object v4, v2, Lk7/h0;->c:Lk7/g0;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v5, 0x1

    iput-boolean v5, v2, Lk7/h0;->d:Z

    iget-wide v5, v2, Lk7/h0;->b:J

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4e

    :cond_38
    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v3

    if-nez v3, :cond_4e

    iget-boolean v3, v2, Lk7/h0;->d:Z

    if-eqz v3, :cond_4e

    iget-object v3, v2, Lk7/h0;->e:Lk7/d;

    iget-object v3, v3, Lk7/d;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-object v4, v2, Lk7/h0;->c:Lk7/g0;

    invoke-virtual {v3, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v3, 0x0

    iput-boolean v3, v2, Lk7/h0;->d:Z

    :cond_4e
    :goto_4e
    iget-boolean v3, v2, Lk7/h0;->d:Z

    if-eqz v3, :cond_10

    invoke-virtual {v0}, Lk7/d;->k()Z

    move-result v3

    if-nez v3, :cond_6a

    invoke-virtual {v0}, Lk7/d;->x()Z

    move-result v3

    if-nez v3, :cond_6a

    invoke-virtual {v0}, Lk7/d;->n()Z

    move-result v3

    if-nez v3, :cond_6a

    invoke-virtual {v0}, Lk7/d;->m()Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_6a
    iget-object v2, v2, Lk7/h0;->a:Ljava/util/HashSet;

    invoke-virtual {v0, v2}, Lk7/d;->z(Ljava/util/Set;)V

    goto :goto_10

    :cond_70
    iget-object v1, v0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_76
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lk7/d$b;

    invoke-interface {v2}, Lk7/d$b;->n()V

    goto :goto_76

    :cond_86
    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Lk7/d$a;->d()V

    goto :goto_8c

    :cond_9c
    return-void
.end method

.method public final n()V
    .registers 5

    iget-object v0, p0, Lo7/s;->d:Ljava/util/List;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lo7/s;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo7/q;

    const/16 v3, 0x7d2

    invoke-virtual {v2, v3}, Lo7/q;->f(I)Z

    goto :goto_9

    :catchall_1b
    move-exception v1

    goto :goto_22

    :cond_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1b

    invoke-virtual {p0}, Lo7/n;->g()V

    return-void

    :goto_22
    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_1b

    throw v1
.end method

.method public final o()J
    .registers 13

    iget-object v0, p0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v2, v1

    goto :goto_9

    :cond_7
    iget-object v2, v0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    :goto_9
    const-wide/16 v3, 0x0

    if-eqz v2, :cond_9d

    if-nez v0, :cond_11

    goto/16 :goto_9d

    :cond_11
    iget-object v5, p0, Lo7/n;->g:Ljava/lang/Long;

    if-eqz v5, :cond_7c

    const-wide v6, 0x3e800000000L

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    iget-object v2, v0, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-eqz v2, :cond_51

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object v2, p0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v2, :cond_34

    :goto_32
    move-object v6, p0

    goto :goto_4c

    :cond_34
    iget-object v2, v2, Lcom/google/android/gms/cast/MediaStatus;->u:Lcom/google/android/gms/cast/MediaLiveSeekableRange;

    if-nez v2, :cond_39

    goto :goto_32

    :cond_39
    iget-wide v8, v2, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->b:J

    iget-boolean v2, v2, Lcom/google/android/gms/cast/MediaLiveSeekableRange;->d:Z

    if-nez v2, :cond_4a

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/16 v10, -0x1

    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lo7/n;->e(DJJ)J

    move-result-wide v3

    move-object v6, v5

    goto :goto_4c

    :cond_4a
    move-object v6, p0

    move-wide v3, v8

    :goto_4c
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_51
    move-object v6, p0

    if-nez v0, :cond_56

    move-object v0, v1

    goto :goto_58

    :cond_56
    iget-object v0, v0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    :goto_58
    if-eqz v0, :cond_5d

    iget-wide v7, v0, Lcom/google/android/gms/cast/MediaInfo;->e:J

    goto :goto_5e

    :cond_5d
    move-wide v7, v3

    :goto_5e
    cmp-long v0, v7, v3

    if-ltz v0, :cond_77

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    iget-object v0, v6, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-nez v0, :cond_6b

    goto :goto_6d

    :cond_6b
    iget-object v1, v0, Lcom/google/android/gms/cast/MediaStatus;->a:Lcom/google/android/gms/cast/MediaInfo;

    :goto_6d
    if-eqz v1, :cond_71

    iget-wide v3, v1, Lcom/google/android/gms/cast/MediaInfo;->e:J

    :cond_71
    invoke-static {v7, v8, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_76
    move-object v6, p0

    :cond_77
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_7c
    move-object v6, p0

    iget-wide v7, v6, Lo7/n;->e:J

    cmp-long v1, v7, v3

    if-nez v1, :cond_84

    goto :goto_9d

    :cond_84
    iget-wide v6, v0, Lcom/google/android/gms/cast/MediaStatus;->d:D

    iget-wide v8, v0, Lcom/google/android/gms/cast/MediaStatus;->g:J

    iget v0, v0, Lcom/google/android/gms/cast/MediaStatus;->e:I

    const-wide/16 v3, 0x0

    cmpl-double v1, v6, v3

    if-eqz v1, :cond_9c

    const/4 v1, 0x2

    if-eq v0, v1, :cond_94

    goto :goto_9c

    :cond_94
    iget-wide v10, v2, Lcom/google/android/gms/cast/MediaInfo;->e:J

    move-object v5, p0

    invoke-virtual/range {v5 .. v11}, Lo7/n;->e(DJJ)J

    move-result-wide v0

    return-wide v0

    :cond_9c
    :goto_9c
    return-wide v8

    :cond_9d
    :goto_9d
    return-wide v3
.end method

.method public final p()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation

    iget-object v0, p0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-eqz v0, :cond_7

    iget-wide v0, v0, Lcom/google/android/gms/cast/MediaStatus;->b:J

    return-wide v0

    :cond_7
    new-instance v0, Lo7/l;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
.end method

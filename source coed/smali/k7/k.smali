###### Class k7.k (k7.k)
.class public final Lk7/k;
.super Lk7/d0;


# instance fields
.field public final synthetic n:[Lcom/google/android/gms/cast/MediaQueueItem;

.field public final synthetic o:I

.field public final synthetic p:I

.field public final synthetic q:J

.field public final synthetic r:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;[Lcom/google/android/gms/cast/MediaQueueItem;IIJ)V
    .registers 7

    iput-object p1, p0, Lk7/k;->r:Lk7/d;

    iput-object p2, p0, Lk7/k;->n:[Lcom/google/android/gms/cast/MediaQueueItem;

    iput p3, p0, Lk7/k;->o:I

    iput p4, p0, Lk7/k;->p:I

    iput-wide p5, p0, Lk7/k;->q:J

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lk7/d0;-><init>(Lk7/d;Z)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 15

    iget-object v0, p0, Lk7/k;->r:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v1

    iget v2, p0, Lk7/k;->p:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lk7/k;->n:[Lcom/google/android/gms/cast/MediaQueueItem;

    array-length v4, v3

    if-eqz v4, :cond_df

    iget v5, p0, Lk7/k;->o:I

    if-ltz v5, :cond_c6

    if-ge v5, v4, :cond_c6

    const-wide/16 v6, -0x1

    iget-wide v8, p0, Lk7/k;->q:J

    cmp-long v4, v8, v6

    if-eqz v4, :cond_40

    const-wide/16 v6, 0x0

    cmp-long v10, v8, v6

    if-ltz v10, :cond_27

    goto :goto_40

    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x36

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "playPosition can not be negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    :goto_40
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lo7/s;->b()J

    move-result-wide v10

    iget-object v7, v0, Lo7/n;->j:Lo7/q;

    invoke-virtual {v7, v10, v11, v1}, Lo7/q;->a(JLo7/o;)V

    :try_start_4e
    const-string v1, "requestId"

    invoke-virtual {v6, v1, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v1, "type"

    const-string v7, "QUEUE_LOAD"

    invoke-virtual {v6, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    const/4 v7, 0x0

    const/4 v12, 0x0

    :goto_61
    array-length v13, v3

    if-ge v12, v13, :cond_70

    aget-object v13, v3, v12

    invoke-virtual {v13}, Lcom/google/android/gms/cast/MediaQueueItem;->g()Lorg/json/JSONObject;

    move-result-object v13

    invoke-virtual {v1, v12, v13}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v12, v12, 0x1

    goto :goto_61

    :cond_70
    const-string v3, "items"

    invoke-virtual {v6, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lp7/a;->b(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_a5

    const-string v2, "repeatMode"

    invoke-virtual {v6, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "startIndex"

    invoke-virtual {v6, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    if-eqz v4, :cond_97

    const-string v1, "currentTime"

    long-to-double v2, v8

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-virtual {v6, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    :cond_97
    iget v1, v0, Lo7/n;->i:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_9d

    const/4 v7, 0x1

    :cond_9d
    if-eqz v7, :cond_be

    const-string v2, "sequenceNumber"

    invoke-virtual {v6, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_be

    :cond_a5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v4, "Invalid repeat mode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_be
    .catch Lorg/json/JSONException; {:try_start_4e .. :try_end_be} :catch_be

    :catch_be
    :cond_be
    :goto_be
    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v10, v11, v1}, Lo7/s;->c(JLjava/lang/String;)V

    return-void

    :cond_c6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x1f

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "Invalid startIndex: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_df
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "items must not be null or empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

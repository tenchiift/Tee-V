###### Class k7.w (k7.w)
.class public final Lk7/w;
.super Lk7/d0;


# instance fields
.field public final synthetic n:D

.field public final synthetic o:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;D)V
    .registers 4

    iput-object p1, p0, Lk7/w;->o:Lk7/d;

    iput-wide p2, p0, Lk7/w;->n:D

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lk7/d0;-><init>(Lk7/d;Z)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation

    iget-object v0, p0, Lk7/w;->o:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v1

    iget-wide v2, p0, Lk7/w;->n:D

    iget-object v4, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-eqz v4, :cond_45

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lo7/s;->b()J

    move-result-wide v5

    :try_start_17
    const-string v7, "requestId"

    invoke-virtual {v4, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "type"

    const-string v8, "SET_PLAYBACK_RATE"

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "playbackRate"

    invoke-virtual {v4, v7, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    iget-object v2, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    const-string v3, "mediaStatus should not be null"

    invoke-static {v2, v3}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "mediaSessionId"

    iget-object v3, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    iget-wide v7, v3, Lcom/google/android/gms/cast/MediaStatus;->b:J

    invoke-virtual {v4, v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_38
    .catch Lorg/json/JSONException; {:try_start_17 .. :try_end_38} :catch_38

    :catch_38
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v5, v6, v2}, Lo7/s;->c(JLjava/lang/String;)V

    iget-object v0, v0, Lo7/n;->w:Lo7/q;

    invoke-virtual {v0, v5, v6, v1}, Lo7/q;->a(JLo7/o;)V

    return-void

    :cond_45
    new-instance v0, Lo7/l;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    throw v0
.end method

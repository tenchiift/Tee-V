###### Class k7.i (k7.i)
.class public final Lk7/i;
.super Lk7/d0;


# instance fields
.field public final synthetic n:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;)V
    .registers 3

    iput-object p1, p0, Lk7/i;->n:Lk7/d;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lk7/d0;-><init>(Lk7/d;Z)V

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

    iget-object v0, p0, Lk7/i;->n:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lo7/s;->b()J

    move-result-wide v3

    :try_start_14
    const-string v5, "requestId"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v5, "type"

    const-string v6, "GET_STATUS"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v5, v0, Lo7/n;->f:Lcom/google/android/gms/cast/MediaStatus;

    if-eqz v5, :cond_2b

    const-string v6, "mediaSessionId"

    iget-wide v7, v5, Lcom/google/android/gms/cast/MediaStatus;->b:J

    invoke-virtual {v2, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_2b
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_2b} :catch_2b

    :catch_2b
    :cond_2b
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v4, v2}, Lo7/s;->c(JLjava/lang/String;)V

    iget-object v0, v0, Lo7/n;->q:Lo7/q;

    invoke-virtual {v0, v3, v4, v1}, Lo7/q;->a(JLo7/o;)V

    return-void
.end method

###### Class k7.j (k7.j)
.class public final Lk7/j;
.super Lk7/d0;


# instance fields
.field public final synthetic n:[J

.field public final synthetic o:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;[J)V
    .registers 3

    iput-object p1, p0, Lk7/j;->o:Lk7/d;

    iput-object p2, p0, Lk7/j;->n:[J

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lk7/d0;-><init>(Lk7/d;Z)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation

    iget-object v0, p0, Lk7/j;->o:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v1

    iget-object v2, p0, Lk7/j;->n:[J

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lo7/s;->b()J

    move-result-wide v4

    :try_start_16
    const-string v6, "requestId"

    invoke-virtual {v3, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v6, "type"

    const-string v7, "EDIT_TRACKS_INFO"

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "mediaSessionId"

    invoke-virtual {v0}, Lo7/n;->p()J

    move-result-wide v7

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    const/4 v7, 0x0

    :goto_31
    array-length v8, v2

    if-ge v7, v8, :cond_3c

    aget-wide v8, v2, v7

    invoke-virtual {v6, v7, v8, v9}, Lorg/json/JSONArray;->put(IJ)Lorg/json/JSONArray;

    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    :cond_3c
    const-string v2, "activeTrackIds"

    invoke-virtual {v3, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_41
    .catch Lorg/json/JSONException; {:try_start_16 .. :try_end_41} :catch_41

    :catch_41
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v4, v5, v2}, Lo7/s;->c(JLjava/lang/String;)V

    iget-object v0, v0, Lo7/n;->r:Lo7/q;

    invoke-virtual {v0, v4, v5, v1}, Lo7/q;->a(JLo7/o;)V

    return-void
.end method

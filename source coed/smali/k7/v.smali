###### Class k7.v (k7.v)
.class public final Lk7/v;
.super Lk7/d0;


# instance fields
.field public final synthetic n:Li7/e;

.field public final synthetic o:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;Li7/e;)V
    .registers 3

    iput-object p1, p0, Lk7/v;->o:Lk7/d;

    iput-object p2, p0, Lk7/v;->n:Li7/e;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lk7/d0;-><init>(Lk7/d;Z)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation

    iget-object v0, p0, Lk7/v;->o:Lk7/d;

    iget-object v0, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v0}, Lo7/s;->b()J

    move-result-wide v3

    iget-object v5, p0, Lk7/v;->n:Li7/e;

    iget-boolean v6, v5, Li7/e;->b:Z

    if-eqz v6, :cond_20

    const-wide v5, 0x3e800000000L

    goto :goto_22

    :cond_20
    iget-wide v5, v5, Li7/e;->a:J

    :goto_22
    :try_start_22
    const-string v7, "requestId"

    invoke-virtual {v2, v7, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "type"

    const-string v8, "SEEK"

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "mediaSessionId"

    invoke-virtual {v0}, Lo7/n;->p()J

    move-result-wide v8

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v7, "currentTime"

    long-to-double v8, v5

    const-wide v10, 0x408f400000000000L    # 1000.0

    div-double/2addr v8, v10

    invoke-virtual {v2, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_43
    .catch Lorg/json/JSONException; {:try_start_22 .. :try_end_43} :catch_43

    :catch_43
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v4, v2}, Lo7/s;->c(JLjava/lang/String;)V

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iput-object v2, v0, Lo7/n;->g:Ljava/lang/Long;

    iget-object v2, v0, Lo7/n;->n:Lo7/q;

    new-instance v5, Lo7/j;

    invoke-direct {v5, v0, v1}, Lo7/j;-><init>(Lo7/n;Lo7/o;)V

    invoke-virtual {v2, v3, v4, v5}, Lo7/q;->a(JLo7/o;)V

    return-void
.end method

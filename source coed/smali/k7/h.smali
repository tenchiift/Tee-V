###### Class k7.h (k7.h)
.class public final Lk7/h;
.super Lk7/d0;


# instance fields
.field public final synthetic n:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;)V
    .registers 3

    iput-object p1, p0, Lk7/h;->n:Lk7/d;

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

    iget-object v0, p0, Lk7/h;->n:Lk7/d;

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

    const-string v6, "SKIP_AD"

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "mediaSessionId"

    invoke-virtual {v0}, Lo7/n;->p()J

    move-result-wide v6

    invoke-virtual {v2, v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_29
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_29} :catch_2a

    goto :goto_45

    :catch_2a
    move-exception v5

    iget-object v6, v0, Lo7/s;->a:Lo7/b;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Error creating SkipAd message: "

    invoke-static {v7, v5}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    new-array v7, v7, [Ljava/lang/Object;

    iget-object v8, v6, Lo7/b;->a:Ljava/lang/String;

    invoke-virtual {v6, v5, v7}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_45
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v4, v2}, Lo7/s;->c(JLjava/lang/String;)V

    iget-object v0, v0, Lo7/n;->x:Lo7/q;

    invoke-virtual {v0, v3, v4, v1}, Lo7/q;->a(JLo7/o;)V

    return-void
.end method

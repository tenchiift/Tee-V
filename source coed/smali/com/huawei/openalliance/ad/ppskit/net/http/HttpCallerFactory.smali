###### Class com.huawei.openalliance.ad.ppskit.net.http.HttpCallerFactory (com.huawei.openalliance.ad.ppskit.net.http.HttpCallerFactory)
.class abstract Lcom/huawei/openalliance/ad/ppskit/net/http/HttpCallerFactory;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HttpCallerFactory"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/net/http/g;
    .registers 3

    const-string v0, "HttpCallerFactory"

    :try_start_2
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->g()Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "create OkHttpCaller"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/OkHttpCaller;-><init>(Landroid/content/Context;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_12} :catch_15
    .catchall {:try_start_2 .. :try_end_12} :catchall_13

    return-object v1

    :catchall_13
    move-exception p0

    goto :goto_17

    :catch_15
    move-exception p0

    goto :goto_1d

    :goto_17
    const-string v1, "createOkHttpCaller Exception:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_22

    :goto_1d
    const-string v1, "createOkHttpCaller RuntimeException:"

    invoke-static {p0, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    :goto_22
    const/4 p0, 0x0

    return-object p0
.end method

.method public static a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/net/http/g;
    .registers 4

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/i;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/i;-><init>(Landroid/content/Context;)V

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    const/4 v1, 0x1

    if-ne p1, v1, :cond_11

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpCallerFactory;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    move-result-object v0

    :cond_11
    if-nez v0, :cond_20

    const-string p1, "HttpCallerFactory"

    const-string v0, "create HttpUrlConnectionCaller"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/net/http/f;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/f;-><init>(Landroid/content/Context;)V

    return-object p1

    :cond_20
    return-object v0
.end method

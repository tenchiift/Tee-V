###### Class com.huawei.openalliance.ad.ppskit.utils.ba (com.huawei.openalliance.ad.ppskit.utils.ba)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ba;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HttpUtils"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_7

    return v0

    :catchall_7
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "HttpUtils"

    const-string v3, "check okhttp error:%s"

    invoke-static {v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

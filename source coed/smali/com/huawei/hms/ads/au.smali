###### Class com.huawei.hms.ads.au (com.huawei.hms.ads.au)
.class public Lcom/huawei/hms/ads/au;
.super Lcom/huawei/hms/ads/as;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbOnAgReserveStatusChange"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.listener.appreservestatus"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/hms/ads/au$a;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/au$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/ag;->I:Ljava/lang/String;

    invoke-virtual {p1, p3, p2, v0}, Lcom/huawei/hms/ads/au$a;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.au.a (com.huawei.hms.ads.au$a)
.class Lcom/huawei/hms/ads/au$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final Code:[B

.field private static V:Lcom/huawei/hms/ads/au$a;


# instance fields
.field private I:Ljava/lang/String;

.field private Z:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/au$a;->Code:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/ax$c;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ax$c;-><init>(I)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/au$a;->Z:Ljava/util/Map;

    const-string v0, "jsb"

    const-string v1, "ReserveStatusListener init"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Lcom/huawei/openalliance/ad/download/f;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/au$a;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/au$a;->Code:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/au$a;->V:Lcom/huawei/hms/ads/au$a;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/au$a;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/au$a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/au$a;->V:Lcom/huawei/hms/ads/au$a;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/au$a;->V:Lcom/huawei/hms/ads/au$a;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/au$a;->Z:Ljava/util/Map;

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/huawei/hms/ads/au$a;->I:Ljava/lang/String;

    return-void
.end method

.method public Code(Ljava/lang/String;I)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/au$a;->Z:Ljava/util/Map;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_32

    iget-object v0, p0, Lcom/huawei/hms/ads/au$a;->Z:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/au$a;->I:Ljava/lang/String;

    new-instance v3, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    invoke-direct {v3, p1, p2}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Ljava/lang/String;I)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    invoke-static {v1, v2, v5, v3, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    goto :goto_14

    :cond_32
    return-void
.end method

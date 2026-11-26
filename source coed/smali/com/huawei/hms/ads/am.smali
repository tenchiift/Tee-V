###### Class com.huawei.hms.ads.am (com.huawei.hms.ads.am)
.class Lcom/huawei/hms/ads/am;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final B:I = -0x1

.field private static final Z:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.consent.query"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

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

    new-instance v0, Lcom/huawei/hms/ads/am$1;

    invoke-direct {v0, p0, p3, p1}, Lcom/huawei/hms/ads/am$1;-><init>(Lcom/huawei/hms/ads/am;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Landroid/content/Context;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.am.AnonymousClass1 (com.huawei.hms.ads.am$1)
.class Lcom/huawei/hms/ads/am$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic I:Lcom/huawei/hms/ads/am;

.field final synthetic V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/am;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/am$1;->I:Lcom/huawei/hms/ads/am;

    iput-object p2, p0, Lcom/huawei/hms/ads/am$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p3, p0, Lcom/huawei/hms/ads/am$1;->V:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    const/4 v0, 0x1

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/huawei/hms/ads/am$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/am$1;->I:Lcom/huawei/hms/ads/am;

    iget-object v1, v1, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    const/16 v2, 0xbba

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_10
    iget-object v1, p0, Lcom/huawei/hms/ads/am$1;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/am$1;->I:Lcom/huawei/hms/ads/am;

    iget-object v2, v2, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/hms/ads/am$1;->V:Landroid/content/Context;

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x0

    goto :goto_21

    :cond_20
    const/4 p1, -0x1

    :goto_21
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v3, 0x3e8

    invoke-static {v1, v2, v3, p1, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

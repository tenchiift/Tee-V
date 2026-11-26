###### Class com.huawei.hms.ads.dl (com.huawei.hms.ads.dl)
.class public Lcom/huawei/hms/ads/dl;
.super Lcom/huawei/hms/ads/dk;


# static fields
.field private static final B:Ljava/lang/String; = "117"

.field private static final I:Ljava/lang/String; = "115"

.field private static final V:Ljava/lang/String; = "ConfirmDownloadAlertStrategy"

.field private static final Z:Ljava/lang/String; = "116"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/dk;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/dl;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/dl;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showConfirmDownloadAlert, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dk;->Code()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfirmDownloadAlertStrategy"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "115"

    invoke-direct {p0, v0, p2}, Lcom/huawei/hms/ads/dl;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dk;->Code()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/dl$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/huawei/hms/ads/dl$1;-><init>(Lcom/huawei/hms/ads/dl;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/download/app/f;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/n$a;)V

    return-void
.end method

.method private Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/dk;->Code:Landroid/content/Context;

    new-instance v1, Lcom/huawei/hms/ads/dl$a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/huawei/hms/ads/dl$a;-><init>(Lcom/huawei/hms/ads/dl$1;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, p2, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V
    .registers 5

    if-eqz p1, :cond_9

    if-nez p2, :cond_5

    goto :goto_9

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/dl;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :cond_9
    :goto_9
    const-string p2, "ConfirmDownloadAlertStrategy"

    const-string p3, "appInfo or contentRecord is empty"

    invoke-static {p2, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/dk;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.hms.ads.dl.AnonymousClass1 (com.huawei.hms.ads.dl$1)
.class Lcom/huawei/hms/ads/dl$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/n$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic I:Lcom/huawei/hms/ads/dl;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/dl;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/dl$1;->I:Lcom/huawei/hms/ads/dl;

    iput-object p2, p0, Lcom/huawei/hms/ads/dl$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object p3, p0, Lcom/huawei/hms/ads/dl$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dl$1;->I:Lcom/huawei/hms/ads/dl;

    const-string v1, "116"

    iget-object v2, p0, Lcom/huawei/hms/ads/dl$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/dl;->Code(Lcom/huawei/hms/ads/dl;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/dl$1;->I:Lcom/huawei/hms/ads/dl;

    iget-object v1, p0, Lcom/huawei/hms/ads/dl$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

.method public V()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/dl$1;->I:Lcom/huawei/hms/ads/dl;

    const-string v1, "117"

    iget-object v2, p0, Lcom/huawei/hms/ads/dl$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/dl;->Code(Lcom/huawei/hms/ads/dl;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/dl$1;->I:Lcom/huawei/hms/ads/dl;

    iget-object v1, p0, Lcom/huawei/hms/ads/dl$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.hms.ads.dl.a (com.huawei.hms.ads.dl$a)
.class Lcom/huawei/hms/ads/dl$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/dl$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/dl$a;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    const-string p1, "ConfirmDownloadAlertStrategy"

    const-string p2, "confirm reminder reject"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

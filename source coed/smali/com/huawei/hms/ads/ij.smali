###### Class com.huawei.hms.ads.ij (com.huawei.hms.ads.ij)
.class public Lcom/huawei/hms/ads/ij;
.super Lcom/huawei/hms/ads/ig;

# interfaces
.implements Lcom/huawei/hms/ads/iv;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/kb;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/ig;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kc;)V

    return-void
.end method


# virtual methods
.method public Code(JJJJ)V
    .registers 11

    move-wide v0, p1

    iget-object p1, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    long-to-int p4, p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    long-to-int p4, p7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    move-object p5, p3

    const-string p3, "playEnd"

    move-object p4, v0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "rptSoundBtnEvent"

    invoke-virtual {p1, v2, v0, v1, v1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public S()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playStart"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kb;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->B()V

    const-string v0, "onMaterialLoaded - begin to load video"

    const-string v1, "PPSVideoViewPresenter"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    const-string v0, "video is cached."

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kb;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/kb;->Code(Ljava/lang/String;)V

    return-void

    :cond_31
    const-string v0, "check if video cached."

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ij$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/ij$1;-><init>(Lcom/huawei/hms/ads/ij;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ij.AnonymousClass1 (com.huawei.hms.ads.ij$1)
.class Lcom/huawei/hms/ads/ij$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/hms/ads/ij;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ij;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ij$1;->V:Lcom/huawei/hms/ads/ij;

    iput-object p2, p0, Lcom/huawei/hms/ads/ij$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "video_download_url"

    iget-object v2, p0, Lcom/huawei/hms/ads/ij$1;->Code:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/hms/ads/ij$1;->V:Lcom/huawei/hms/ads/ij;

    iget-object v1, v1, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v1

    const-string v2, "checkCachedVideo"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/huawei/hms/ads/ij$1$1;

    invoke-direct {v3, p0}, Lcom/huawei/hms/ads/ij$1$1;-><init>(Lcom/huawei/hms/ads/ij$1;)V

    const-class v4, Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_24
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_24} :catch_25

    return-void

    :catch_25
    const-string v0, "PPSVideoViewPresenter"

    const-string v1, "check video cache jsonEx"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ij$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/ij$1$2;-><init>(Lcom/huawei/hms/ads/ij$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ij.AnonymousClass1.C01221 (com.huawei.hms.ads.ij$1$1)
.class Lcom/huawei/hms/ads/ij$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ij$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ij$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ij$1$1;->Code:Lcom/huawei/hms/ads/ij$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_20

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_20

    new-instance p2, Lcom/huawei/hms/ads/ij$1$1$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/hms/ads/ij$1$1$1;-><init>(Lcom/huawei/hms/ads/ij$1$1;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_20
    return-void
.end method

###### Class com.huawei.hms.ads.ij.AnonymousClass1.C01221.RunnableC01231 (com.huawei.hms.ads.ij$1$1$1)
.class Lcom/huawei/hms/ads/ij$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/hms/ads/ij$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ij$1$1;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ij$1$1$1;->V:Lcom/huawei/hms/ads/ij$1$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/ij$1$1$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ij$1$1$1;->V:Lcom/huawei/hms/ads/ij$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ij$1$1;->Code:Lcom/huawei/hms/ads/ij$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ij$1;->V:Lcom/huawei/hms/ads/ij;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kb;

    iget-object v1, p0, Lcom/huawei/hms/ads/ij$1$1$1;->Code:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kb;->Code(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ij.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.ij$1$2)
.class Lcom/huawei/hms/ads/ij$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ij$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ij$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ij$1$2;->Code:Lcom/huawei/hms/ads/ij$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ij$1$2;->Code:Lcom/huawei/hms/ads/ij$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ij$1;->V:Lcom/huawei/hms/ads/ij;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kb;

    iget-object v1, p0, Lcom/huawei/hms/ads/ij$1$2;->Code:Lcom/huawei/hms/ads/ij$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/ij$1;->Code:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kb;->Code(Ljava/lang/String;)V

    return-void
.end method

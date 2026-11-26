###### Class com.huawei.hms.ads.nativead.NativeAppDownloadManager (com.huawei.hms.ads.nativead.NativeAppDownloadManager)
.class public Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$ResultCode;,
        Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;
    }
.end annotation


# static fields
.field private static I:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

.field private static final V:[B


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

.field private Z:Lcom/huawei/openalliance/ad/inter/IHiAd;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getAppDownloadManager()Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    return-void
.end method

.method private static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->I:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->I:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->I:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Code(Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_9

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->S:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne p1, v0, :cond_10

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    goto :goto_11

    :cond_10
    move-object v0, p1

    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->C:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne p1, v1, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    :cond_17
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-static {p0}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public cancelDownload(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-eqz v0, :cond_13

    instance-of v1, p2, Lcom/huawei/hms/ads/bw;

    if-nez v1, :cond_9

    goto :goto_13

    :cond_9
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->C(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)V

    return-void

    :cond_13
    :goto_13
    const-string p1, "NativeAppDownloadManager"

    const-string p2, "ad is not native ad when cancel download"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getAppStatus(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)Ljava/lang/String;
    .registers 6
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    const-string v1, "NativeAppDownloadManager"

    if-eqz v0, :cond_28

    instance-of v2, p2, Lcom/huawei/hms/ads/bw;

    if-nez v2, :cond_b

    goto :goto_28

    :cond_b
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->S(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object p1

    if-nez p1, :cond_23

    const-string p1, "appStatus obj is null when get app status"

    :goto_19
    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_23
    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_28
    :goto_28
    const-string p1, "ad is not native ad when get app status"

    goto :goto_19
.end method

.method public getDownloadProgress(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)I
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-eqz v0, :cond_14

    instance-of v1, p2, Lcom/huawei/hms/ads/bw;

    if-nez v1, :cond_9

    goto :goto_14

    :cond_9
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->F(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result p1

    return p1

    :cond_14
    :goto_14
    const-string p1, "NativeAppDownloadManager"

    const-string p2, "ad is not native ad when get download progress"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public pauseDownload(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-eqz v0, :cond_13

    instance-of v1, p2, Lcom/huawei/hms/ads/bw;

    if-nez v1, :cond_9

    goto :goto_13

    :cond_9
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->B(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    return-void

    :cond_13
    :goto_13
    const-string p1, "NativeAppDownloadManager"

    const-string p2, "appDownloadManager is null or nativeAd is invalid when resume download"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public resumeDownload(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)I
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-eqz v0, :cond_14

    instance-of v1, p2, Lcom/huawei/hms/ads/bw;

    if-nez v1, :cond_9

    goto :goto_14

    :cond_9
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->Z(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result p1

    return p1

    :cond_14
    :goto_14
    const-string p1, "NativeAppDownloadManager"

    const-string p2, "appDownloadManager is null or nativeAd is invalid when resume download"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

.method public setAppDownloadListener(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;-><init>(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Z:Lcom/huawei/openalliance/ad/inter/IHiAd;

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setAppDownloadListener(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    return-void
.end method

.method public startDownload(Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;)I
    .registers 5
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->B:Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;

    if-eqz v0, :cond_14

    instance-of v1, p2, Lcom/huawei/hms/ads/bw;

    if-nez v1, :cond_9

    goto :goto_14

    :cond_9
    check-cast p2, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/IAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)I

    move-result p1

    return p1

    :cond_14
    :goto_14
    const-string p1, "NativeAppDownloadManager"

    const-string p2, "appDownloadManager is null or nativeAd is invalid when start download"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    return p1
.end method

###### Class com.huawei.hms.ads.nativead.NativeAppDownloadManager.AnonymousClass1 (com.huawei.hms.ads.nativead.NativeAppDownloadManager$1)
.class Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

.field final synthetic V:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->V:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    iput-object p2, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    if-eqz v0, :cond_41

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStatusChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeAppDownloadManager"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onStatusChanged after switch: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->V:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Code(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->V:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;->Code(Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;->onStatusChanged(Ljava/lang/String;Ljava/lang/String;)V

    :cond_41
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    if-eqz v0, :cond_9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p1

    nop

    :cond_9
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    if-eqz v0, :cond_1d

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->L()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, p1, v0}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;->onAppOpen(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;

    if-eqz v0, :cond_11

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;->onUserCancel(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAppDownloadManager.AppDownloadListener (com.huawei.hms.ads.nativead.NativeAppDownloadManager$AppDownloadListener)
.class public interface abstract Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$AppDownloadListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "AppDownloadListener"
.end annotation


# virtual methods
.method public abstract onAppOpen(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onDownloadProgress(ILjava/lang/String;)V
.end method

.method public abstract onStatusChanged(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onUserCancel(Ljava/lang/String;Ljava/lang/String;)V
.end method

###### Class com.huawei.hms.ads.nativead.NativeAppDownloadManager.ResultCode (com.huawei.hms.ads.nativead.NativeAppDownloadManager$ResultCode)
.class public interface abstract Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager$ResultCode;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAppDownloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ResultCode"
.end annotation


# static fields
.field public static final DOWNLOAD_NO_PERMISSION:I = -0x2

.field public static final DOWNLOAD_PARAMS_ERROR:I = -0x1

.field public static final DOWNLOAD_SUCCESS:I

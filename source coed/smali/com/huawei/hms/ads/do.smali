###### Class com.huawei.hms.ads.Cdo (com.huawei.hms.ads.do)
.class public Lcom/huawei/hms/ads/do;
.super Lcom/huawei/hms/ads/dk;


# static fields
.field public static final I:Ljava/lang/String; = "16"

.field public static final V:Ljava/lang/String; = "15"

.field private static final Z:Ljava/lang/String; = "AlertReminder"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/dk;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showNonWifiAlert, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dk;->Code()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertReminder"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dk;->Code()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/do$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/huawei/hms/ads/do$1;-><init>(Lcom/huawei/hms/ads/do;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {v0, p3, p4, v1}, Lcom/huawei/openalliance/ad/download/app/f;->V(Landroid/content/Context;JLcom/huawei/openalliance/ad/utils/n$a;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V
    .registers 5

    if-eqz p1, :cond_9

    if-nez p2, :cond_5

    goto :goto_9

    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/do;->I(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V

    return-void

    :cond_9
    :goto_9
    const-string p2, "AlertReminder"

    const-string p3, "appInfo or contentRecord is empty"

    invoke-static {p2, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/dk;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.hms.ads.Cdo.AnonymousClass1 (com.huawei.hms.ads.do$1)
.class Lcom/huawei/hms/ads/do$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/do;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/do;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/do$1;->I:Lcom/huawei/hms/ads/do;

    iput-object p2, p0, Lcom/huawei/hms/ads/do$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object p3, p0, Lcom/huawei/hms/ads/do$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/do$1;->I:Lcom/huawei/hms/ads/do;

    iget-object v0, v0, Lcom/huawei/hms/ads/dk;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/do$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-instance v2, Lcom/huawei/hms/ads/do$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/do$1$1;-><init>(Lcom/huawei/hms/ads/do$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "15"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/do$1;->I:Lcom/huawei/hms/ads/do;

    iget-object v1, p0, Lcom/huawei/hms/ads/do$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

.method public V()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/do$1;->I:Lcom/huawei/hms/ads/do;

    iget-object v0, v0, Lcom/huawei/hms/ads/dk;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/do$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-instance v2, Lcom/huawei/hms/ads/do$1$2;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/do$1$2;-><init>(Lcom/huawei/hms/ads/do$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "16"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/do$1;->I:Lcom/huawei/hms/ads/do;

    iget-object v1, p0, Lcom/huawei/hms/ads/do$1;->V:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.hms.ads.Cdo.AnonymousClass1.C01091 (com.huawei.hms.ads.do$1$1)
.class Lcom/huawei/hms/ads/do$1$1;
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
.field final synthetic Code:Lcom/huawei/hms/ads/do$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/do$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/do$1$1;->Code:Lcom/huawei/hms/ads/do$1;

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

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    const-string p1, "AlertReminder"

    const-string p2, " traffic reminder accept"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.hms.ads.Cdo.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.do$1$2)
.class Lcom/huawei/hms/ads/do$1$2;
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
.field final synthetic Code:Lcom/huawei/hms/ads/do$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/do$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/do$1$2;->Code:Lcom/huawei/hms/ads/do$1;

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

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    const-string p1, "AlertReminder"

    const-string p2, " traffic reminder reject"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.hms.ads.im (com.huawei.hms.ads.im)
.class public Lcom/huawei/hms/ads/im;
.super Lcom/huawei/hms/ads/ib;

# interfaces
.implements Lcom/huawei/hms/ads/iz;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/kh;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/ib;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    if-nez p1, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_d
    iput-object p1, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public C()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PlacementVideoViewPresenter_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/o;)V
    .registers 2

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    :goto_6
    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void

    :cond_9
    const/4 p1, 0x0

    goto :goto_6
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Lcom/huawei/hms/ads/im;->C()Ljava/lang/String;

    move-result-object v0

    const-string v1, "checkVideoHash"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/im$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/im$1;-><init>(Lcom/huawei/hms/ads/im;Lcom/huawei/openalliance/ad/inter/data/q;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.im.AnonymousClass1 (com.huawei.hms.ads.im$1)
.class Lcom/huawei/hms/ads/im$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/q;

.field final synthetic V:Lcom/huawei/hms/ads/im;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/im;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    iput-object p2, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->I()Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    new-instance v1, Lcom/huawei/hms/ads/im$1$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/hms/ads/im$1$1;-><init>(Lcom/huawei/hms/ads/im$1;Z)V

    :goto_23
    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    goto :goto_68

    :cond_27
    :try_start_27
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "video_download_url"

    iget-object v3, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    iget-object v2, v2, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v2

    const-string v3, "checkCachedVideo"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/huawei/hms/ads/im$1$2;

    invoke-direct {v4, p0}, Lcom/huawei/hms/ads/im$1$2;-><init>(Lcom/huawei/hms/ads/im$1;)V

    const-class v5, Ljava/lang/String;

    invoke-virtual {v2, v3, v1, v4, v5}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_27 .. :try_end_4f} :catch_57
    .catchall {:try_start_27 .. :try_end_4f} :catchall_55

    new-instance v1, Lcom/huawei/hms/ads/im$1$3;

    invoke-direct {v1, p0, v0}, Lcom/huawei/hms/ads/im$1$3;-><init>(Lcom/huawei/hms/ads/im$1;Z)V

    goto :goto_23

    :catchall_55
    move-exception v1

    goto :goto_82

    :catch_57
    :try_start_57
    iget-object v1, p0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/im;->C()Ljava/lang/String;

    move-result-object v1

    const-string v2, "check video cache jsonEx"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_62
    .catchall {:try_start_57 .. :try_end_62} :catchall_55

    new-instance v1, Lcom/huawei/hms/ads/im$1$3;

    invoke-direct {v1, p0, v0}, Lcom/huawei/hms/ads/im$1$3;-><init>(Lcom/huawei/hms/ads/im$1;Z)V

    goto :goto_23

    :goto_68
    iget-object v0, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->c()I

    move-result v0

    const/4 v1, 0x2

    if-eq v1, v0, :cond_79

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->I()Z

    move-result v0

    if-eqz v0, :cond_81

    :cond_79
    new-instance v0, Lcom/huawei/hms/ads/im$1$4;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/im$1$4;-><init>(Lcom/huawei/hms/ads/im$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_81
    return-void

    :goto_82
    new-instance v2, Lcom/huawei/hms/ads/im$1$3;

    invoke-direct {v2, p0, v0}, Lcom/huawei/hms/ads/im$1$3;-><init>(Lcom/huawei/hms/ads/im$1;Z)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    throw v1
.end method

###### Class com.huawei.hms.ads.im.AnonymousClass1.RunnableC01241 (com.huawei.hms.ads.im$1$1)
.class Lcom/huawei/hms/ads/im$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Z

.field final synthetic V:Lcom/huawei/hms/ads/im$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/im$1;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/im$1$1;->V:Lcom/huawei/hms/ads/im$1;

    iput-boolean p2, p0, Lcom/huawei/hms/ads/im$1$1;->Code:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1$1;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/im;->C()Ljava/lang/String;

    move-result-object v0

    const-string v1, "video is cached."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1$1;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kh;

    iget-object v1, p0, Lcom/huawei/hms/ads/im$1$1;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    iget-boolean v2, p0, Lcom/huawei/hms/ads/im$1$1;->Code:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/kh;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.im.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.im$1$2)
.class Lcom/huawei/hms/ads/im$1$2;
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
.field final synthetic Code:Lcom/huawei/hms/ads/im$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/im$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/im$1$2;->Code:Lcom/huawei/hms/ads/im$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4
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

    if-nez p2, :cond_2c

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2c

    iget-object p2, p0, Lcom/huawei/hms/ads/im$1$2;->Code:Lcom/huawei/hms/ads/im$1;

    iget-object p2, p2, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {p2}, Lcom/huawei/hms/ads/im;->C()Ljava/lang/String;

    move-result-object p2

    const-string v0, "got video cached url"

    invoke-static {p2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/im$1$2;->Code:Lcom/huawei/hms/ads/im$1;

    iget-object p2, p2, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/q;->V(Ljava/lang/String;)V

    :cond_2c
    return-void
.end method

###### Class com.huawei.hms.ads.im.AnonymousClass1.AnonymousClass3 (com.huawei.hms.ads.im$1$3)
.class Lcom/huawei/hms/ads/im$1$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Z

.field final synthetic V:Lcom/huawei/hms/ads/im$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/im$1;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/im$1$3;->V:Lcom/huawei/hms/ads/im$1;

    iput-boolean p2, p0, Lcom/huawei/hms/ads/im$1$3;->Code:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1$3;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/im;->C()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/im$1$3;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->e()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "video path: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1$3;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kh;

    iget-object v1, p0, Lcom/huawei/hms/ads/im$1$3;->V:Lcom/huawei/hms/ads/im$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    iget-boolean v2, p0, Lcom/huawei/hms/ads/im$1$3;->Code:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/kh;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.im.AnonymousClass1.AnonymousClass4 (com.huawei.hms.ads.im$1$4)
.class Lcom/huawei/hms/ads/im$1$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/im$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/im$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/im$1$4;->Code:Lcom/huawei/hms/ads/im$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/im$1$4;->Code:Lcom/huawei/hms/ads/im$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/im$1;->V:Lcom/huawei/hms/ads/im;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kh;

    iget-object v1, p0, Lcom/huawei/hms/ads/im$1$4;->Code:Lcom/huawei/hms/ads/im$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/im$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/kh;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Z)V

    return-void
.end method

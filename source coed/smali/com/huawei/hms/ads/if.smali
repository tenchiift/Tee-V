###### Class com.huawei.hms.ads.Cif (com.huawei.hms.ads.if)
.class public Lcom/huawei/hms/ads/if;
.super Lcom/huawei/hms/ads/ib;

# interfaces
.implements Lcom/huawei/hms/ads/is;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/jt;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/ib;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v1, :cond_36

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v2

    goto :goto_38

    :cond_36
    const/4 v1, 0x0

    move-object v2, v1

    :goto_38
    iget-object v3, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    new-instance v4, Lcom/huawei/hms/ads/if$2;

    invoke-direct {v4, p0, p1}, Lcom/huawei/hms/ads/if$2;-><init>(Lcom/huawei/hms/ads/if;Lcom/huawei/openalliance/ad/inter/data/k;)V

    invoke-static {v3, v0, v1, v2, v4}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method


# virtual methods
.method public C()Ljava/lang/String;
    .registers 2

    const-string v0, "NativeVideoP"

    return-object v0
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/if;->V(Lcom/huawei/openalliance/ad/inter/data/k;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/m;)V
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

.method public Code(Lcom/huawei/openalliance/ad/inter/data/u;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code()Z

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "NativeVideoP"

    if-nez v2, :cond_2e

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    const-string v1, "video is cached."

    invoke-static {v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/jt;

    invoke-interface {v1, p1, v0}, Lcom/huawei/hms/ads/jt;->Code(Lcom/huawei/openalliance/ad/inter/data/u;Z)V

    return-void

    :cond_2e
    const-string v1, "check if video cached."

    invoke-static {v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/if$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/hms/ads/if$1;-><init>(Lcom/huawei/hms/ads/if;Lcom/huawei/openalliance/ad/inter/data/u;Z)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.Cif.AnonymousClass1 (com.huawei.hms.ads.if$1)
.class Lcom/huawei/hms/ads/if$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/u;

.field final synthetic I:Lcom/huawei/hms/ads/if;

.field final synthetic V:Z


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/if;Lcom/huawei/openalliance/ad/inter/data/u;Z)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/if$1;->I:Lcom/huawei/hms/ads/if;

    iput-object p2, p0, Lcom/huawei/hms/ads/if$1;->Code:Lcom/huawei/openalliance/ad/inter/data/u;

    iput-boolean p3, p0, Lcom/huawei/hms/ads/if$1;->V:Z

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

    iget-object v2, p0, Lcom/huawei/hms/ads/if$1;->Code:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/hms/ads/if$1;->I:Lcom/huawei/hms/ads/if;

    iget-object v1, v1, Lcom/huawei/hms/ads/ib;->V:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v1

    const-string v2, "checkCachedVideo"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/huawei/hms/ads/if$1$1;

    invoke-direct {v3, p0}, Lcom/huawei/hms/ads/if$1$1;-><init>(Lcom/huawei/hms/ads/if$1;)V

    const-class v4, Ljava/lang/String;

    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_28
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_28} :catch_33
    .catchall {:try_start_0 .. :try_end_28} :catchall_31

    new-instance v0, Lcom/huawei/hms/ads/if$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/if$1$2;-><init>(Lcom/huawei/hms/ads/if$1;)V

    :goto_2d
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :catchall_31
    move-exception v0

    goto :goto_40

    :catch_33
    :try_start_33
    const-string v0, "NativeVideoP"

    const-string v1, "check video cache jsonEx"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_31

    new-instance v0, Lcom/huawei/hms/ads/if$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/if$1$2;-><init>(Lcom/huawei/hms/ads/if$1;)V

    goto :goto_2d

    :goto_40
    new-instance v1, Lcom/huawei/hms/ads/if$1$2;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/if$1$2;-><init>(Lcom/huawei/hms/ads/if$1;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    throw v0
.end method

###### Class com.huawei.hms.ads.Cif.AnonymousClass1.C01201 (com.huawei.hms.ads.if$1$1)
.class Lcom/huawei/hms/ads/if$1$1;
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
.field final synthetic Code:Lcom/huawei/hms/ads/if$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/if$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/if$1$1;->Code:Lcom/huawei/hms/ads/if$1;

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

    if-nez p2, :cond_1f

    sget-object p2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1f

    iget-object p2, p0, Lcom/huawei/hms/ads/if$1$1;->Code:Lcom/huawei/hms/ads/if$1;

    iget-object p2, p2, Lcom/huawei/hms/ads/if$1;->Code:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/u;->V(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method

###### Class com.huawei.hms.ads.Cif.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.if$1$2)
.class Lcom/huawei/hms/ads/if$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/if$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/if$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/if$1$2;->Code:Lcom/huawei/hms/ads/if$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/if$1$2;->Code:Lcom/huawei/hms/ads/if$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/if$1;->Code:Lcom/huawei/openalliance/ad/inter/data/u;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->V()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "NativeVideoP"

    const-string v2, "video path: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/if$1$2;->Code:Lcom/huawei/hms/ads/if$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/if$1;->I:Lcom/huawei/hms/ads/if;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jt;

    iget-object v1, p0, Lcom/huawei/hms/ads/if$1$2;->Code:Lcom/huawei/hms/ads/if$1;

    iget-object v2, v1, Lcom/huawei/hms/ads/if$1;->Code:Lcom/huawei/openalliance/ad/inter/data/u;

    iget-boolean v1, v1, Lcom/huawei/hms/ads/if$1;->V:Z

    invoke-interface {v0, v2, v1}, Lcom/huawei/hms/ads/jt;->Code(Lcom/huawei/openalliance/ad/inter/data/u;Z)V

    return-void
.end method

###### Class com.huawei.hms.ads.Cif.AnonymousClass2 (com.huawei.hms.ads.if$2)
.class Lcom/huawei/hms/ads/if$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/k;

.field final synthetic V:Lcom/huawei/hms/ads/if;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/if;Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/if$2;->V:Lcom/huawei/hms/ads/if;

    iput-object p2, p0, Lcom/huawei/hms/ads/if$2;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "NativeVideoP"

    const-string v1, "cover image load fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/if$2;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    new-instance p1, Lcom/huawei/hms/ads/if$2$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/if$2$1;-><init>(Lcom/huawei/hms/ads/if$2;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_16
    return-void
.end method

###### Class com.huawei.hms.ads.Cif.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.if$2$1)
.class Lcom/huawei/hms/ads/if$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/graphics/drawable/Drawable;

.field final synthetic V:Lcom/huawei/hms/ads/if$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/if$2;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/if$2$1;->V:Lcom/huawei/hms/ads/if$2;

    iput-object p2, p0, Lcom/huawei/hms/ads/if$2$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/if$2$1;->V:Lcom/huawei/hms/ads/if$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/if$2;->V:Lcom/huawei/hms/ads/if;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jt;

    iget-object v1, p0, Lcom/huawei/hms/ads/if$2$1;->V:Lcom/huawei/hms/ads/if$2;

    iget-object v1, v1, Lcom/huawei/hms/ads/if$2;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    iget-object v2, p0, Lcom/huawei/hms/ads/if$2$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jt;->Code(Lcom/huawei/openalliance/ad/inter/data/k;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

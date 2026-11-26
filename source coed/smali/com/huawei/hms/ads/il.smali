###### Class com.huawei.hms.ads.il (com.huawei.hms.ads.il)
.class public Lcom/huawei/hms/ads/il;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/iy;


# instance fields
.field private I:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/kd;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/il;->I:Landroid/content/Context;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/il;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/il;->I:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/il;->V(Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/il;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/il;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void
.end method

.method private Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    if-eqz p1, :cond_9

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/q;->V(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void

    :cond_9
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/q;->I()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    iget-object v1, p0, Lcom/huawei/hms/ads/il;->I:Landroid/content/Context;

    new-instance v2, Lcom/huawei/hms/ads/il$3;

    invoke-direct {v2, p0, p1}, Lcom/huawei/hms/ads/il$3;-><init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/o;)V
    .registers 5

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_13

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void

    :cond_13
    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-direct {p0, v1, v0}, Lcom/huawei/hms/ads/il;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void

    :cond_23
    new-instance v1, Lcom/huawei/hms/ads/il$2;

    invoke-direct {v1, p0, v0, p1}, Lcom/huawei/hms/ads/il$2;-><init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;Lcom/huawei/openalliance/ad/inter/data/o;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    :cond_2b
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    if-nez p1, :cond_d

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/kd;

    const/4 v0, 0x0

    invoke-interface {p1, v0, v0}, Lcom/huawei/hms/ads/kd;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_d
    new-instance v0, Lcom/huawei/hms/ads/il$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/il$1;-><init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass1 (com.huawei.hms.ads.il$1)
.class Lcom/huawei/hms/ads/il$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/il;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/il$1;->V:Lcom/huawei/hms/ads/il;

    iput-object p2, p0, Lcom/huawei/hms/ads/il$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/il$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->I()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/hms/ads/il$1;->V:Lcom/huawei/hms/ads/il;

    iget-object v1, p0, Lcom/huawei/hms/ads/il$1;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V

    :cond_f
    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass2 (com.huawei.hms.ads.il$2)
.class Lcom/huawei/hms/ads/il$2;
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

.field final synthetic I:Lcom/huawei/hms/ads/il;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/data/o;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;Lcom/huawei/openalliance/ad/inter/data/o;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/il$2;->I:Lcom/huawei/hms/ads/il;

    iput-object p2, p0, Lcom/huawei/hms/ads/il$2;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    iput-object p3, p0, Lcom/huawei/hms/ads/il$2;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    iget-object v1, p0, Lcom/huawei/hms/ads/il$2;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/il$2;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    const-string v1, "placement"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/il$2;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/q;->L()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_27

    const/4 v1, 0x1

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    iget-object v1, p0, Lcom/huawei/hms/ads/il$2;->I:Lcom/huawei/hms/ads/il;

    invoke-static {v1}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/hms/ads/il;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/utils/ap;->c()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_45

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(I)V

    :cond_45
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_4a
    const-string v2, "content_id"

    iget-object v3, p0, Lcom/huawei/hms/ads/il$2;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "slotid"

    iget-object v3, p0, Lcom/huawei/hms/ads/il$2;->V:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "content"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/huawei/hms/ads/il$2;->I:Lcom/huawei/hms/ads/il;

    invoke-static {v0}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/hms/ads/il;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v2, "downSourceFetcher"

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/huawei/hms/ads/il$2$1;

    invoke-direct {v3, p0}, Lcom/huawei/hms/ads/il$2$1;-><init>(Lcom/huawei/hms/ads/il$2;)V

    const-class v4, Ljava/lang/String;

    invoke-virtual {v0, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_83
    .catch Lorg/json/JSONException; {:try_start_4a .. :try_end_83} :catch_84

    return-void

    :catch_84
    const-string v0, "PlacementImageViewPresenter"

    const-string v1, "loadImageInfo jsonex"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.il$2$1)
.class Lcom/huawei/hms/ads/il$2$1;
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
.field final synthetic Code:Lcom/huawei/hms/ads/il$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/il$2$1;->Code:Lcom/huawei/hms/ads/il$2;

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

    iget-object p2, p0, Lcom/huawei/hms/ads/il$2$1;->Code:Lcom/huawei/hms/ads/il$2;

    iget-object v0, p2, Lcom/huawei/hms/ads/il$2;->I:Lcom/huawei/hms/ads/il;

    iget-object p2, p2, Lcom/huawei/hms/ads/il$2;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/il;->Code(Lcom/huawei/hms/ads/il;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/q;)V

    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass3 (com.huawei.hms.ads.il$3)
.class Lcom/huawei/hms/ads/il$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/q;

.field final synthetic V:Lcom/huawei/hms/ads/il;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il;Lcom/huawei/openalliance/ad/inter/data/q;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/il$3;->V:Lcom/huawei/hms/ads/il;

    iput-object p2, p0, Lcom/huawei/hms/ads/il$3;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PlacementImageViewPresenter"

    const-string v1, "placement image load failed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/il$3$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/il$3$2;-><init>(Lcom/huawei/hms/ads/il$3;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/il$3;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    new-instance p1, Lcom/huawei/hms/ads/il$3$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/il$3$1;-><init>(Lcom/huawei/hms/ads/il$3;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_16
    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass3.AnonymousClass1 (com.huawei.hms.ads.il$3$1)
.class Lcom/huawei/hms/ads/il$3$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/il$3;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il$3;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/il$3$1;->V:Lcom/huawei/hms/ads/il$3;

    iput-object p2, p0, Lcom/huawei/hms/ads/il$3$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/il$3$1;->V:Lcom/huawei/hms/ads/il$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/il$3;->V:Lcom/huawei/hms/ads/il;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kd;

    iget-object v1, p0, Lcom/huawei/hms/ads/il$3$1;->V:Lcom/huawei/hms/ads/il$3;

    iget-object v1, v1, Lcom/huawei/hms/ads/il$3;->Code:Lcom/huawei/openalliance/ad/inter/data/q;

    iget-object v2, p0, Lcom/huawei/hms/ads/il$3$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/kd;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.il.AnonymousClass3.AnonymousClass2 (com.huawei.hms.ads.il$3$2)
.class Lcom/huawei/hms/ads/il$3$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/il$3;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/il$3;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/il$3$2;->Code:Lcom/huawei/hms/ads/il$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/il$3$2;->Code:Lcom/huawei/hms/ads/il$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/il$3;->V:Lcom/huawei/hms/ads/il;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kd;

    const/4 v1, 0x0

    invoke-interface {v0, v1, v1}, Lcom/huawei/hms/ads/kd;->Code(Lcom/huawei/openalliance/ad/inter/data/q;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

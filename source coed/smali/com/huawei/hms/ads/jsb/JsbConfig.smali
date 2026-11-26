###### Class com.huawei.hms.ads.jsb.JsbConfig (com.huawei.hms.ads.jsb.JsbConfig)
.class public Lcom/huawei/hms/ads/jsb/JsbConfig;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
    }
.end annotation


# instance fields
.field private Code:Z

.field private I:Ljava/lang/String;

.field private V:Ljava/lang/String;

.field private Z:Z


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->Code:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Code(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->Code:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->V(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->V:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->I(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->I:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Z(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->Z:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;Lcom/huawei/hms/ads/jsb/JsbConfig$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/jsb/JsbConfig;-><init>(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->Code:Z

    return v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->I:Ljava/lang/String;

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->V:Ljava/lang/String;

    return-object v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig;->Z:Z

    return v0
.end method

###### Class com.huawei.hms.ads.jsb.JsbConfig.AnonymousClass1 (com.huawei.hms.ads.jsb.JsbConfig$1)
.class synthetic Lcom/huawei/hms/ads/jsb/JsbConfig$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.jsb.JsbConfig.Builder (com.huawei.hms.ads.jsb.JsbConfig$Builder)
.class public final Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/jsb/JsbConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private Code:Z

.field private I:Ljava/lang/String;

.field private V:Ljava/lang/String;

.field private Z:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Code:Z

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Code:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->I:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->V:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Z:Z

    return p0
.end method


# virtual methods
.method public final build()Lcom/huawei/hms/ads/jsb/JsbConfig;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/jsb/JsbConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/jsb/JsbConfig;-><init>(Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;Lcom/huawei/hms/ads/jsb/JsbConfig$1;)V

    return-object v0
.end method

.method public final enableLog(Z)Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Z:Z

    return-object p0
.end method

.method public final enableUserInfo(Z)Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->Code:Z

    return-object p0
.end method

.method public final initGrs(Ljava/lang/String;)Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->V:Ljava/lang/String;

    return-object p0
.end method

.method public final initGrs(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->V:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/hms/ads/jsb/JsbConfig$Builder;->I:Ljava/lang/String;

    return-object p0
.end method

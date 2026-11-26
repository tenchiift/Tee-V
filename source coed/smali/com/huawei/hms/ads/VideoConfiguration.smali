###### Class com.huawei.hms.ads.VideoConfiguration (com.huawei.hms.ads.VideoConfiguration)
.class public Lcom/huawei/hms/ads/VideoConfiguration;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/VideoConfiguration$Builder;
    }
.end annotation


# instance fields
.field private Code:Z

.field private I:Z

.field private V:Z

.field private Z:I


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Code:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/hms/ads/VideoConfiguration;->V:Z

    iput-boolean v1, p0, Lcom/huawei/hms/ads/VideoConfiguration;->I:Z

    iput v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Z:I

    if-eqz p1, :cond_27

    invoke-static {p1}, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Code(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Code:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->V(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->I:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->I(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->V:Z

    invoke-static {p1}, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Z(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Z:I

    :cond_27
    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/VideoConfiguration$Builder;Lcom/huawei/hms/ads/VideoConfiguration$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/VideoConfiguration;-><init>(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)V

    return-void
.end method


# virtual methods
.method public getAudioFocusType()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Z:I

    return v0
.end method

.method public final isClickToFullScreenRequested()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->I:Z

    return v0
.end method

.method public final isCustomizeOperateRequested()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->V:Z

    return v0
.end method

.method public final isStartMuted()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration;->Code:Z

    return v0
.end method

###### Class com.huawei.hms.ads.VideoConfiguration.AnonymousClass1 (com.huawei.hms.ads.VideoConfiguration$1)
.class synthetic Lcom/huawei/hms/ads/VideoConfiguration$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.VideoConfiguration.Builder (com.huawei.hms.ads.VideoConfiguration$Builder)
.class public final Lcom/huawei/hms/ads/VideoConfiguration$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/VideoConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private Code:Z

.field private I:Z

.field private V:Z

.field private Z:I


# direct methods
.method public constructor <init>()V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Code:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->V:Z

    iput-boolean v1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->I:Z

    iput v0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Z:I

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Code:Z

    return p0
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->V:Z

    return p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->I:Z

    return p0
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/VideoConfiguration$Builder;)I
    .registers 1

    iget p0, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Z:I

    return p0
.end method


# virtual methods
.method public final build()Lcom/huawei/hms/ads/VideoConfiguration;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/VideoConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/VideoConfiguration;-><init>(Lcom/huawei/hms/ads/VideoConfiguration$Builder;Lcom/huawei/hms/ads/VideoConfiguration$1;)V

    return-object v0
.end method

.method public setAudioFocusType(I)Lcom/huawei/hms/ads/VideoConfiguration$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput p1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Z:I

    return-object p0
.end method

.method public setClickToFullScreenRequested(Z)Lcom/huawei/hms/ads/VideoConfiguration$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->I:Z

    return-object p0
.end method

.method public setCustomizeOperateRequested(Z)Lcom/huawei/hms/ads/VideoConfiguration$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->V:Z

    return-object p0
.end method

.method public setStartMuted(Z)Lcom/huawei/hms/ads/VideoConfiguration$Builder;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/hms/ads/VideoConfiguration$Builder;->Code:Z

    return-object p0
.end method

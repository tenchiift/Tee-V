###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration (com.huawei.hms.ads.nativead.NativeAdConfiguration)
.class public Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;,
        Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$ChoicesPosition;,
        Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$MediaAspect;,
        Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Direction;
    }
.end annotation


# instance fields
.field Code:Lcom/huawei/hms/ads/t;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;)V

    return-void
.end method


# virtual methods
.method public final Code()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->S()Z

    move-result v0

    return v0
.end method

.method public V()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->F()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public final getAdSize()Lcom/huawei/hms/ads/AdSize;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->D()Lcom/huawei/hms/ads/AdSize;

    move-result-object v0

    return-object v0
.end method

.method public final getAdType()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->L()I

    move-result v0

    return v0
.end method

.method public final getChoicesPosition()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->B()I

    move-result v0

    return v0
.end method

.method public final getMediaAspect()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->I()I

    move-result v0

    return v0
.end method

.method public final getMediaDirection()I
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->V()I

    move-result v0

    return v0
.end method

.method public final getVideoConfiguration()Lcom/huawei/hms/ads/VideoConfiguration;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->C()Lcom/huawei/hms/ads/VideoConfiguration;

    move-result-object v0

    return-object v0
.end method

.method public final isRequestMultiImages()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->Z()Z

    move-result v0

    return v0
.end method

.method public final isReturnUrlsForImages()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0}, Lcom/huawei/hms/ads/t;->Code()Z

    move-result v0

    return v0
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration.AnonymousClass1 (com.huawei.hms.ads.nativead.NativeAdConfiguration$1)
.class synthetic Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration.Builder (com.huawei.hms.ads.nativead.NativeAdConfiguration$Builder)
.class public final Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field Code:Lcom/huawei/hms/ads/t;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/v;

    invoke-direct {v0}, Lcom/huawei/hms/ads/v;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    return-void
.end method


# virtual methods
.method public final build()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$1;)V

    return-object v0
.end method

.method public final setAdSize(Lcom/huawei/hms/ads/AdSize;)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->Code(Lcom/huawei/hms/ads/AdSize;)V

    return-object p0
.end method

.method public final setAdType(I)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->Z(I)V

    return-object p0
.end method

.method public final setChoicesPosition(I)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->I(I)V

    return-object p0
.end method

.method public final setMediaAspect(I)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->V(I)V

    return-object p0
.end method

.method public final setMediaDirection(I)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->Code(I)V

    return-object p0
.end method

.method public final setRequestCustomDislikeThisAd(Z)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->I(Z)V

    return-object p0
.end method

.method public final setRequestMultiImages(Z)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->V(Z)V

    return-object p0
.end method

.method public final setReturnUrlsForImages(Z)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->Code(Z)V

    return-object p0
.end method

.method public final setVideoConfiguration(Lcom/huawei/hms/ads/VideoConfiguration;)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Builder;->Code:Lcom/huawei/hms/ads/t;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/t;->Code(Lcom/huawei/hms/ads/VideoConfiguration;)V

    return-object p0
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration.ChoicesPosition (com.huawei.hms.ads.nativead.NativeAdConfiguration$ChoicesPosition)
.class public interface abstract Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$ChoicesPosition;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ChoicesPosition"
.end annotation


# static fields
.field public static final BOTTOM_LEFT:I = 0x3

.field public static final BOTTOM_RIGHT:I = 0x2

.field public static final INVISIBLE:I = 0x4

.field public static final TOP_LEFT:I = 0x0

.field public static final TOP_RIGHT:I = 0x1

###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration.Direction (com.huawei.hms.ads.nativead.NativeAdConfiguration$Direction)
.class public interface abstract Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$Direction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Direction"
.end annotation


# static fields
.field public static final ANY:I = 0x0

.field public static final LANDSCAPE:I = 0x2

.field public static final PORTRAIT:I = 0x1

###### Class com.huawei.hms.ads.nativead.NativeAdConfiguration.MediaAspect (com.huawei.hms.ads.nativead.NativeAdConfiguration$MediaAspect)
.class public interface abstract Lcom/huawei/hms/ads/nativead/NativeAdConfiguration$MediaAspect;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "MediaAspect"
.end annotation


# static fields
.field public static final ASPECT_ANY:I = 0x1

.field public static final ASPECT_CUSTOM_SIZE:I = -0x1

.field public static final ASPECT_LANDSCAPE:I = 0x2

.field public static final ASPECT_PORTRAIT:I = 0x3

.field public static final ASPECT_SQUARE:I = 0x4

.field public static final ASPECT_UNKNOWN:I

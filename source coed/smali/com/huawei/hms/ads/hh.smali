###### Class com.huawei.hms.ads.hh (com.huawei.hms.ads.hh)
.class public Lcom/huawei/hms/ads/hh;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/hm;


# static fields
.field private static Code:Z


# instance fields
.field private final V:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.publisher.AdSessionStatePublisher"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/hh;->Code:Z

    return-void
.end method

.method public constructor <init>(Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/hh;->V:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    return-void
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/hh;->Code:Z

    return v0
.end method


# virtual methods
.method public V()Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hh;->V:Lcom/iab/omid/library/huawei/publisher/AdSessionStatePublisher;

    return-object v0
.end method

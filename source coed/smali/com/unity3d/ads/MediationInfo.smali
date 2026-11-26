###### Class com.unity3d.ads.MediationInfo (com.unity3d.ads.MediationInfo)
.class public final Lcom/unity3d/ads/MediationInfo;
.super Ljava/lang/Object;


# instance fields
.field private final adapterVersion:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/unity3d/ads/MediationInfo;->version:Ljava/lang/String;

    iput-object p3, p0, Lcom/unity3d/ads/MediationInfo;->adapterVersion:Ljava/lang/String;

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/ads/MediationInfo;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getAdapterVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/MediationInfo;->adapterVersion:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/MediationInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/unity3d/ads/MediationInfo;->version:Ljava/lang/String;

    return-object v0
.end method

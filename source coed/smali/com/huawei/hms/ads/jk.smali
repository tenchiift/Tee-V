###### Class com.huawei.hms.ads.jk (com.huawei.hms.ads.jk)
.class public Lcom/huawei/hms/ads/jk;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "TemplateActionProcessor"

.field private static I:Lcom/huawei/hms/ads/jk;

.field private static final V:[B


# instance fields
.field private B:Ljava/lang/String;

.field private C:Ljava/lang/String;

.field private Z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/jk;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/jk;->B:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/hms/ads/jk;->C:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;
    .registers 1

    invoke-static {p0}, Lcom/huawei/hms/ads/jk;->V(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object p0

    return-object p0
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v1

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object v1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    const-string v1, "0,0"

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V

    return-void
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/jk;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/jk;->I:Lcom/huawei/hms/ads/jk;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/jk;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/jk;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/jk;->I:Lcom/huawei/hms/ads/jk;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/hms/ads/jk;->I:Lcom/huawei/hms/ads/jk;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    const-string v0, "TemplateActionProcessor"

    const-string v1, "onPrepare"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    if-eqz v0, :cond_26

    if-eqz p1, :cond_26

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->Code(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    if-eqz v0, :cond_3a

    if-eqz p1, :cond_3a

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->C:Ljava/lang/String;

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    :cond_1c
    const-string v0, "TemplateActionProcessor"

    const-string v1, "onFail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/jk;->C:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->Code(Ljava/lang/String;I)V

    :cond_3a
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V
    .registers 12

    const-string v0, "TemplateActionProcessor"

    const-string v1, "onEnd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "startTime"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const-string v0, "endTime"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v0, "startProgress"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v0, "endProgress"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v2, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    const-string v4, "easterEggEnd"

    move-object v3, p1

    invoke-static/range {v2 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/jk;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 5

    const-string v0, "TemplateActionProcessor"

    const-string v1, "onShow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    const-string p2, "0,0"

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    iget-object p2, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object v0

    const-string v1, "easterEggImp"

    invoke-static {p2, p1, v0, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object p2

    if-eqz p2, :cond_3e

    if-eqz p1, :cond_3e

    iget-object p2, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->I(Ljava/lang/String;)V

    :cond_3e
    return-void
.end method

.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;Ljava/lang/String;)Z
    .registers 18

    move-object v2, p2

    move-object/from16 v0, p3

    const-string v1, "onClick"

    const-string v10, "TemplateActionProcessor"

    invoke-static {v10, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v11, 0x1

    const/4 v12, 0x0

    :try_start_c
    const-string v1, "xAxis"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v1, "yAxis"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v1, "clickSource"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v1, "click_info"

    invoke-virtual {v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    new-array v5, v12, [Ljava/lang/Class;

    invoke-static {v0, v1, v5}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0, v12}, Ljava/util/HashMap;-><init>(I)V

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v5

    if-eqz v5, :cond_81

    invoke-direct/range {p0 .. p2}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x0

    move-object/from16 v8, p4

    invoke-static/range {v1 .. v9}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    if-eqz v0, :cond_6f

    if-eqz p2, :cond_6f

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->Z(Ljava/lang/String;)V
    :try_end_6c
    .catchall {:try_start_c .. :try_end_6c} :catchall_6d

    goto :goto_6f

    :catchall_6d
    move-exception v0

    goto :goto_70

    :cond_6f
    :goto_6f
    return v11

    :goto_70
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v1, v11, [Ljava/lang/Object;

    aput-object v0, v1, v12

    const-string v0, "deal with click err: %s"

    invoke-static {v10, v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_81
    return v12
.end method

.method public I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V
    .registers 5

    :try_start_0
    const-string v0, "errCode"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p2
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    goto :goto_1e

    :catchall_7
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "TemplateActionProcessor"

    const-string v1, "get errCode err: %s"

    invoke-static {p2, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p2, -0x1

    :goto_1e
    invoke-virtual {p0, p1, p2}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    if-eqz v0, :cond_3b

    if-eqz p1, :cond_3b

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->B:Ljava/lang/String;

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    :cond_1c
    const-string v0, "TemplateActionProcessor"

    const-string v1, "onDismiss"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/jk;->B:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->V(Ljava/lang/String;)V

    return-void

    :cond_3b
    if-nez p1, :cond_57

    iget-object p1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object p1

    if-eqz p1, :cond_57

    iget-object p1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->getExtensionActionListener()Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/inter/listeners/ExtensionActionListener;->V(Ljava/lang/String;)V

    :cond_57
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V
    .registers 6

    const-string v0, "TemplateActionProcessor"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "xAxis"

    invoke-virtual {p2, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "yAxis"

    invoke-virtual {p2, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p2

    iget-object v1, p0, Lcom/huawei/hms/ads/jk;->Z:Landroid/content/Context;

    const-string v2, "easterEggClose"

    invoke-static {v1, p1, v0, p2, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/jk;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

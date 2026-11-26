###### Class com.huawei.openalliance.ad.inter.m (com.huawei.openalliance.ad.inter.m)
.class public Lcom/huawei/openalliance/ad/inter/m;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/i;


# static fields
.field private static final V:Ljava/lang/String; = "m"


# instance fields
.field private A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

.field private B:Lcom/huawei/openalliance/ad/inter/m$a;

.field private final C:[Ljava/lang/String;

.field Code:Z

.field private D:Ljava/lang/String;

.field private F:Lcom/huawei/openalliance/ad/inter/listeners/j;

.field private I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private L:Z

.field private S:Lcom/huawei/openalliance/ad/inter/listeners/n;

.field private Z:Lcom/huawei/openalliance/ad/inter/listeners/e;

.field private a:Z

.field private b:Z

.field private c:Z

.field private d:Landroid/content/Context;

.field private e:I

.field private f:Lcom/huawei/hms/ads/RequestOptions;

.field private g:Landroid/location/Location;

.field private h:Ljava/lang/Integer;

.field private i:I

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;

.field private l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private m:I

.field private n:Ljava/lang/Integer;

.field private o:Ljava/lang/Integer;

.field private p:Ljava/lang/Integer;

.field private q:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

.field private r:Ljava/lang/String;

.field private s:J

.field private t:J

.field private u:J

.field private v:Ljava/lang/String;

.field private w:Lcom/huawei/hms/ads/App;

.field private x:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/lang/Integer;

.field private z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/m;-><init>(Landroid/content/Context;[Ljava/lang/String;Z)V

    iput p3, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/m;-><init>(Landroid/content/Context;[Ljava/lang/String;Z)V

    iput p3, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/inter/m;->I:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m$a;->Code:Lcom/huawei/openalliance/ad/inter/m$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->B:Lcom/huawei/openalliance/ad/inter/m$a;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/m;->c:Z

    const/4 v1, 0x3

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    new-instance v1, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1f

    new-array p1, v0, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->C:[Ljava/lang/String;

    return-void

    :cond_1f
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    if-eqz p2, :cond_34

    array-length p1, p2

    if-lez p1, :cond_34

    array-length p1, p2

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->C:[Ljava/lang/String;

    array-length v1, p2

    invoke-static {p2, v0, p1, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_38

    :cond_34
    new-array p1, v0, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->C:[Ljava/lang/String;

    :goto_38
    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/inter/m;->L:Z

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/e;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->Z:Lcom/huawei/openalliance/ad/inter/listeners/e;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/n;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->S:Lcom/huawei/openalliance/ad/inter/listeners/n;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/m;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/m;->u:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/m;Lcom/huawei/openalliance/ad/inter/m$a;)Lcom/huawei/openalliance/ad/inter/m$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->B:Lcom/huawei/openalliance/ad/inter/m$a;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/m;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->v:Ljava/lang/String;

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/huawei/openalliance/ad/inter/m$2;

    invoke-direct {v5, p0}, Lcom/huawei/openalliance/ad/inter/m$2;-><init>(Lcom/huawei/openalliance/ad/inter/m;)V

    const-class v6, Ljava/lang/String;

    const-string v2, "reqNativeAd"

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/m;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V

    return-void
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/inter/m;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/j;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->F:Lcom/huawei/openalliance/ad/inter/listeners/j;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/m;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->v:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/inter/m;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    return p0
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/inter/m;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/m;->t:J

    return-wide v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/m;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/m;->u:J

    return-wide v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/m;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/m;->t:J

    return-wide p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/m;->q:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    return-object p0
.end method

.method public static synthetic Z()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m;->V:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/inter/m;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/m;->s:J

    return-wide v0
.end method


# virtual methods
.method public B(Ljava/lang/Integer;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->y:Ljava/lang/Integer;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/m;->i:I

    return-void
.end method

.method public Code(ILjava/lang/String;Z)V
    .registers 14

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/inter/m;->s:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v0

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/inter/m;->s:J

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->Code(J)V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m;->V:Ljava/lang/String;

    const-string v1, "loadAds"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_27

    const/16 p1, 0x3e9

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    return-void

    :cond_27
    sget-object v1, Lcom/huawei/openalliance/ad/inter/m$a;->V:Lcom/huawei/openalliance/ad/inter/m$a;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m;->B:Lcom/huawei/openalliance/ad/inter/m$a;

    if-ne v1, v3, :cond_38

    const-string p1, "waiting for request finish"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2bd

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    return-void

    :cond_38
    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m;->C:[Ljava/lang/String;

    if-eqz v3, :cond_3f

    array-length v3, v3

    if-nez v3, :cond_42

    :cond_3f
    move-object v5, p0

    goto/16 :goto_148

    :cond_42
    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m;->w:Lcom/huawei/hms/ads/App;

    if-eqz v3, :cond_59

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_59

    const-string p1, "hms ver not support set appInfo."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2c2

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    return-void

    :cond_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m;->f:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/m;->B:Lcom/huawei/openalliance/ad/inter/m$a;

    new-instance v8, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {v8}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m;->C:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->f:Lcom/huawei/hms/ads/RequestOptions;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->g:Landroid/location/Location;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget p2, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget p2, p0, Lcom/huawei/openalliance/ad/inter/m;->i:I

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->j:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget p2, p0, Lcom/huawei/openalliance/ad/inter/m;->m:I

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->l:Ljava/util/Set;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/Set;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->k:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->n:Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->w:Lcom/huawei/hms/ads/App;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/App;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->h:Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->r:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->x:Ljava/util/List;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->z:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/m;->c:Z

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->o:Ljava/lang/Integer;

    if-eqz p1, :cond_fe

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m;->p:Ljava/lang/Integer;

    if-eqz p2, :cond_fe

    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->p:Ljava/lang/Integer;

    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    :cond_fe
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->y:Ljava/lang/Integer;

    if-eqz p1, :cond_105

    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(Ljava/lang/Integer;)V

    :cond_105
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->q:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    if-eqz p1, :cond_117

    const/4 p1, 0x0

    xor-int/2addr p1, v2

    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->q:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->isRequestMultiImages()Z

    move-result p1

    invoke-virtual {v8, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Z)V

    :cond_117
    new-instance v9, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;

    invoke-direct {v9}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;-><init>()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->D:Ljava/lang/String;

    invoke-virtual {v9, p1}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;->Code(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->a:Z

    invoke-virtual {v9, p1}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;->V(Z)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->L:Z

    invoke-virtual {v9, p1}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;->Code(Z)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->b:Z

    invoke-virtual {v9, p1}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;->I(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->I:Ljava/util/List;

    invoke-virtual {v9, p1}, Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;->Code(Ljava/util/List;)V

    iget-wide p1, p0, Lcom/huawei/openalliance/ad/inter/m;->s:J

    invoke-virtual {v9, p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;->Code(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    new-instance v4, Lcom/huawei/openalliance/ad/inter/m$1;

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lcom/huawei/openalliance/ad/inter/m$1;-><init>(Lcom/huawei/openalliance/ad/inter/m;JLcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void

    :goto_148
    const-string p1, "empty ad ids"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2be

    invoke-virtual {p0, p1, v2}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    return-void
.end method

.method public Code(IZ)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/inter/m;->Code(ILjava/lang/String;Z)V

    return-void
.end method

.method public Code(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->g:Landroid/location/Location;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->f:Lcom/huawei/hms/ads/RequestOptions;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/RequestOptions;->getApp()Lcom/huawei/hms/ads/App;

    move-result-object p1

    if-eqz p1, :cond_a

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->w:Lcom/huawei/hms/ads/App;

    :cond_a
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->q:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->Z:Lcom/huawei/openalliance/ad/inter/listeners/e;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/j;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->F:Lcom/huawei/openalliance/ad/inter/listeners/j;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/n;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->S:Lcom/huawei/openalliance/ad/inter/listeners/n;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->n:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->D:Ljava/lang/String;

    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->x:Ljava/util/List;

    return-void
.end method

.method public Code(Ljava/util/Map;Z)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;>;Z)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAdsLoaded, size:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_14

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_15

    :cond_14
    const/4 v2, 0x0

    :goto_15
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", listener:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/m;->S:Lcom/huawei/openalliance/ad/inter/listeners/n;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " innerlistener: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/m;->F:Lcom/huawei/openalliance/ad/inter/listeners/j;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->D(J)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/inter/m;->Code:Z

    if-nez v1, :cond_51

    new-instance v2, Lcom/huawei/openalliance/ad/inter/m$3;

    move-object v3, p0

    move-object v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/inter/m$3;-><init>(Lcom/huawei/openalliance/ad/inter/m;JLjava/util/Map;Z)V

    move-object p1, v3

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_51
    move-object v6, p1

    move v7, p2

    move-object p1, p0

    iget-object p2, p1, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {p2, v4, v5}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->L(J)V

    const-string p2, "onAdsLoaded thread"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lcom/huawei/openalliance/ad/inter/m;->S:Lcom/huawei/openalliance/ad/inter/listeners/n;

    if-eqz p2, :cond_65

    invoke-interface {p2, v6}, Lcom/huawei/openalliance/ad/inter/listeners/n;->Code(Ljava/util/Map;)V

    :cond_65
    iget-object p2, p1, Lcom/huawei/openalliance/ad/inter/m;->F:Lcom/huawei/openalliance/ad/inter/listeners/j;

    if-eqz p2, :cond_6c

    invoke-interface {p2, v6, v7}, Lcom/huawei/openalliance/ad/inter/listeners/j;->Code(Ljava/util/Map;Z)V

    :cond_6c
    iget-object v2, p1, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    move-wide v9, v4

    iget-object v4, p1, Lcom/huawei/openalliance/ad/inter/m;->v:Ljava/lang/String;

    iget v5, p1, Lcom/huawei/openalliance/ad/inter/m;->e:I

    iget-wide v7, p1, Lcom/huawei/openalliance/ad/inter/m;->s:J

    iget-wide v11, p1, Lcom/huawei/openalliance/ad/inter/m;->u:J

    const/16 v3, 0xc8

    invoke-static/range {v2 .. v12}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

.method public Code(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->l:Ljava/util/Set;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->a:Z

    return-void
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/m;->e:I

    return-void
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->p:Ljava/lang/Integer;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->k:Ljava/lang/String;

    return-void
.end method

.method public I(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->Code:Z

    return-void
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/m;->m:I

    return-void
.end method

.method public V(IZ)V
    .registers 16

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onAdFailed, errorCode:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m;->A:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->D(J)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/inter/m;->Code:Z

    if-nez v1, :cond_31

    new-instance v2, Lcom/huawei/openalliance/ad/inter/m$4;

    move-object v3, p0

    move v6, p1

    move v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/inter/m$4;-><init>(Lcom/huawei/openalliance/ad/inter/m;JIZ)V

    move-object p1, v3

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_31
    move v3, p1

    move v7, p2

    move-object p1, p0

    const-string p2, "onAdFailed thread"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p1, Lcom/huawei/openalliance/ad/inter/m;->S:Lcom/huawei/openalliance/ad/inter/listeners/n;

    if-eqz p2, :cond_40

    invoke-interface {p2, v3}, Lcom/huawei/openalliance/ad/inter/listeners/n;->Code(I)V

    :cond_40
    iget-object p2, p1, Lcom/huawei/openalliance/ad/inter/m;->F:Lcom/huawei/openalliance/ad/inter/listeners/j;

    if-eqz p2, :cond_47

    invoke-interface {p2, v3, v7}, Lcom/huawei/openalliance/ad/inter/listeners/j;->Code(IZ)V

    :cond_47
    iget-object v2, p1, Lcom/huawei/openalliance/ad/inter/m;->d:Landroid/content/Context;

    move-wide v9, v4

    iget-object v4, p1, Lcom/huawei/openalliance/ad/inter/m;->v:Ljava/lang/String;

    iget v5, p1, Lcom/huawei/openalliance/ad/inter/m;->e:I

    iget-wide v7, p1, Lcom/huawei/openalliance/ad/inter/m;->s:J

    iget-wide v11, p1, Lcom/huawei/openalliance/ad/inter/m;->u:J

    const/4 v6, 0x0

    invoke-static/range {v2 .. v12}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->o:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->j:Ljava/lang/String;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->b:Z

    return-void
.end method

.method public Z(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->h:Ljava/lang/Integer;

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m;->z:Ljava/lang/String;

    return-void
.end method

.method public Z(Z)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m;->V:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "setSupportTptAd: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/m;->c:Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.m.AnonymousClass1 (com.huawei.openalliance.ad.inter.m$1)
.class Lcom/huawei/openalliance/ad/inter/m$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:J

.field final synthetic I:Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

.field final synthetic Z:Lcom/huawei/openalliance/ad/inter/m;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/m;JLcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$1;->Z:Lcom/huawei/openalliance/ad/inter/m;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/inter/m$1;->Code:J

    iput-object p4, p0, Lcom/huawei/openalliance/ad/inter/m$1;->V:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/inter/m$1;->I:Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$1;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/inter/m$1;->Code:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Z(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$1;->Z:Lcom/huawei/openalliance/ad/inter/m;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$1;->V:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/m$1;->I:Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/NativeAdReqParam;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.m.AnonymousClass2 (com.huawei.openalliance.ad.inter.m$2)
.class Lcom/huawei/openalliance/ad/inter/m$2;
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
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/m;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/m;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->V(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->c(J)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    const/4 v1, 0x1

    const-class v2, Ljava/util/List;

    const/4 v3, 0x0

    if-ne p1, v0, :cond_c6

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    aput-object v2, p2, v3

    const-class v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    aput-object v0, p2, v1

    const-class v0, Ljava/util/Map;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_be

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p2

    if-lez p2, :cond_be

    new-instance p2, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    invoke-direct {p2, v0}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_58
    :goto_58
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_58

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7f
    :goto_7f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/inter/m;->I(Lcom/huawei/openalliance/ad/inter/m;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_9c

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;Ljava/lang/String;)Ljava/lang/String;

    :cond_9c
    new-instance v5, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v5, v4}, Lcom/huawei/openalliance/ad/inter/data/m;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v6, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v6}, Lcom/huawei/openalliance/ad/inter/m;->Z(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-nez v3, :cond_7f

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ae()Z

    move-result v3

    goto :goto_7f

    :cond_b4
    invoke-virtual {p2, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_b8
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p1, p2, v3}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/util/Map;Z)V

    goto :goto_11c

    :cond_be
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    const/16 p2, 0xcc

    invoke-virtual {p1, p2, v1}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    goto :goto_11c

    :cond_c6
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0x25a

    if-ne p1, v0, :cond_ff

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Class;

    invoke-static {p1, v2, p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/inter/m;->B(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/e;

    move-result-object p2

    if-eqz p2, :cond_11c

    if-eqz p1, :cond_11c

    invoke-static {}, Lcom/huawei/openalliance/ad/inter/m;->Z()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v3

    const-string v0, "InValidContentIdsGot: %s"

    invoke-static {p2, v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/inter/m;->B(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/e;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/inter/listeners/e;->Code(Ljava/util/List;)V

    goto :goto_11c

    :cond_ff
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, -0xa

    if-eq v0, p1, :cond_11c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    invoke-virtual {p1, p2, v3}, Lcom/huawei/openalliance/ad/inter/m;->V(IZ)V

    :cond_11c
    :goto_11c
    if-eqz v3, :cond_125

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$2;->Code:Lcom/huawei/openalliance/ad/inter/m;

    sget-object p2, Lcom/huawei/openalliance/ad/inter/m$a;->Code:Lcom/huawei/openalliance/ad/inter/m$a;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;Lcom/huawei/openalliance/ad/inter/m$a;)Lcom/huawei/openalliance/ad/inter/m$a;

    :cond_125
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.m.AnonymousClass3 (com.huawei.openalliance.ad.inter.m$3)
.class Lcom/huawei/openalliance/ad/inter/m$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:J

.field final synthetic I:Z

.field final synthetic V:Ljava/util/Map;

.field final synthetic Z:Lcom/huawei/openalliance/ad/inter/m;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/m;JLjava/util/Map;Z)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Code:J

    iput-object p4, p0, Lcom/huawei/openalliance/ad/inter/m$3;->V:Ljava/util/Map;

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/inter/m$3;->I:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->C(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/n;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/m;->V(Lcom/huawei/openalliance/ad/inter/m;J)J

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->V(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Code:J

    sub-long/2addr v1, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->D(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/inter/m;->Z()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v2, v4

    const-string v1, "onAdsLoaded main thread switch: %s ms"

    invoke-static {v3, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_4e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->V:Ljava/util/Map;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/n;->Code(Ljava/util/Map;)V

    :cond_4e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->F(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/j;

    move-result-object v0

    if-eqz v0, :cond_5d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$3;->V:Ljava/util/Map;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/inter/m$3;->I:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/listeners/j;->Code(Ljava/util/Map;Z)V

    :cond_5d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->D(Lcom/huawei/openalliance/ad/inter/m;)Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->I(Lcom/huawei/openalliance/ad/inter/m;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->L(Lcom/huawei/openalliance/ad/inter/m;)I

    move-result v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/m$3;->V:Ljava/util/Map;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->a(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v8

    sub-long/2addr v6, v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$3;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v8

    const/16 v2, 0xc8

    invoke-static/range {v1 .. v8}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JLcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.m.AnonymousClass4 (com.huawei.openalliance.ad.inter.m$4)
.class Lcom/huawei/openalliance/ad/inter/m$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:J

.field final synthetic I:Z

.field final synthetic V:I

.field final synthetic Z:Lcom/huawei/openalliance/ad/inter/m;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/m;JIZ)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Code:J

    iput p4, p0, Lcom/huawei/openalliance/ad/inter/m$4;->V:I

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/inter/m$4;->I:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->C(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/n;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/m;->V(Lcom/huawei/openalliance/ad/inter/m;J)J

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->j()Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/AdTimeStatistics;->V(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Code:J

    sub-long/2addr v1, v3

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->D(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/inter/m;->Z()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v2, v4

    const-string v1, "onAdFailed main thread switch: %s ms"

    invoke-static {v3, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_4e

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->V:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/n;->Code(I)V

    :cond_4e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->F(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/inter/listeners/j;

    move-result-object v0

    if-eqz v0, :cond_5d

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/m$4;->V:I

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/inter/m$4;->I:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/listeners/j;->Code(IZ)V

    :cond_5d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->D(Lcom/huawei/openalliance/ad/inter/m;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/inter/m$4;->V:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->I(Lcom/huawei/openalliance/ad/inter/m;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->L(Lcom/huawei/openalliance/ad/inter/m;)I

    move-result v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->S(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->a(Lcom/huawei/openalliance/ad/inter/m;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/m$4;->Z:Lcom/huawei/openalliance/ad/inter/m;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/m;)Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    move-result-object v8

    move-wide v6, v5

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JLcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.m.a (com.huawei.openalliance.ad.inter.m$a)
.class final enum Lcom/huawei/openalliance/ad/inter/m$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/inter/m$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/openalliance/ad/inter/m$a;

.field private static final synthetic I:[Lcom/huawei/openalliance/ad/inter/m$a;

.field public static final enum V:Lcom/huawei/openalliance/ad/inter/m$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/inter/m$a;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/inter/m$a;->Code:Lcom/huawei/openalliance/ad/inter/m$a;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/m$a;

    const-string v3, "LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/inter/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/m$a;->V:Lcom/huawei/openalliance/ad/inter/m$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/huawei/openalliance/ad/inter/m$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/huawei/openalliance/ad/inter/m$a;->I:[Lcom/huawei/openalliance/ad/inter/m$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/m$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/inter/m$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/inter/m$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/inter/m$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/inter/m$a;->I:[Lcom/huawei/openalliance/ad/inter/m$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/inter/m$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/inter/m$a;

    return-object v0
.end method

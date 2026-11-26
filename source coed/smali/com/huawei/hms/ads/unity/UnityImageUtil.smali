###### Class com.huawei.hms.ads.unity.UnityImageUtil (com.huawei.hms.ads.unity.UnityImageUtil)
.class public Lcom/huawei/hms/ads/unity/UnityImageUtil;
.super Ljava/lang/Object;


# static fields
.field private static I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

.field private static final V:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil;->V:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/lang/String;Lcom/huawei/hms/ads/unity/UnityImageType;)Lcom/huawei/openalliance/ad/inter/data/k;
    .registers 6

    sget-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil$2;->Code:[I

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_30

    const/4 v0, 0x2

    if-eq p3, v0, :cond_10

    return-object v1

    :cond_10
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->Z()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    return-object p3

    :cond_2f
    return-object v1

    :cond_30
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->I()Lcom/huawei/openalliance/ad/inter/data/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3f

    return-object p1

    :cond_3f
    return-object v1
.end method

.method public static getInstance()Lcom/huawei/hms/ads/unity/UnityImageUtil;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    sget-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/unity/UnityImageUtil;->I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/unity/UnityImageUtil;

    invoke-direct {v1}, Lcom/huawei/hms/ads/unity/UnityImageUtil;-><init>()V

    sput-object v1, Lcom/huawei/hms/ads/unity/UnityImageUtil;->I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/hms/ads/unity/UnityImageUtil;->I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public unityLoadImage(Lcom/huawei/hms/ads/unity/UnityImageDelegate;Landroid/content/Context;Lcom/huawei/hms/ads/nativead/NativeAd;Lcom/huawei/hms/ads/unity/UnityImageType;)V
    .registers 9
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p1, :cond_61

    invoke-virtual {p1}, Lcom/huawei/hms/ads/unity/UnityImageDelegate;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_61

    :cond_9
    invoke-virtual {p1}, Lcom/huawei/hms/ads/unity/UnityImageDelegate;->getUri()Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    const-wide/32 v2, 0x3200000

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(J)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    if-eqz p3, :cond_61

    instance-of v2, p3, Lcom/huawei/hms/ads/bw;

    if-eqz v2, :cond_61

    check-cast p3, Lcom/huawei/hms/ads/bw;

    invoke-virtual {p3}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p3

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p3, v0, p4}, Lcom/huawei/hms/ads/unity/UnityImageUtil;->Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/lang/String;Lcom/huawei/hms/ads/unity/UnityImageType;)Lcom/huawei/openalliance/ad/inter/data/k;

    move-result-object p4

    if-nez p4, :cond_41

    const-string p1, "UnityImageUtil"

    const-string p2, "illegal image"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_41
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    if-eqz p3, :cond_61

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->n()Ljava/lang/String;

    move-result-object p3

    new-instance v2, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;

    invoke-direct {v2, p0, p4, p1}, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;-><init>(Lcom/huawei/hms/ads/unity/UnityImageUtil;Lcom/huawei/openalliance/ad/inter/data/k;Lcom/huawei/hms/ads/unity/UnityImageDelegate;)V

    invoke-static {p2, v1, v0, p3, v2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    :cond_61
    :goto_61
    return-void
.end method

###### Class com.huawei.hms.ads.unity.UnityImageUtil.AnonymousClass1 (com.huawei.hms.ads.unity.UnityImageUtil$1)
.class Lcom/huawei/hms/ads/unity/UnityImageUtil$1;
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

.field final synthetic I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

.field final synthetic V:Lcom/huawei/hms/ads/unity/UnityImageDelegate;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/unity/UnityImageUtil;Lcom/huawei/openalliance/ad/inter/data/k;Lcom/huawei/hms/ads/unity/UnityImageDelegate;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;->I:Lcom/huawei/hms/ads/unity/UnityImageUtil;

    iput-object p2, p0, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    iput-object p3, p0, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;->V:Lcom/huawei/hms/ads/unity/UnityImageDelegate;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "UnityImageUtil"

    const-string v1, "unity load image fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1a

    const-string p1, "UnityImageUtil"

    const-string v0, "unity load image success"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/unity/UnityImageUtil$1;->V:Lcom/huawei/hms/ads/unity/UnityImageDelegate;

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/unity/UnityImageDelegate;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_1a
    return-void
.end method

###### Class com.huawei.hms.ads.unity.UnityImageUtil.AnonymousClass2 (com.huawei.hms.ads.unity.UnityImageUtil$2)
.class synthetic Lcom/huawei/hms/ads/unity/UnityImageUtil$2;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic Code:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/unity/UnityImageType;->values()[Lcom/huawei/hms/ads/unity/UnityImageType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil$2;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/hms/ads/unity/UnityImageType;->ICON:Lcom/huawei/hms/ads/unity/UnityImageType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil$2;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/unity/UnityImageType;->IMAGES:Lcom/huawei/hms/ads/unity/UnityImageType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/hms/ads/unity/UnityImageUtil$2;->Code:[I

    sget-object v1, Lcom/huawei/hms/ads/unity/UnityImageType;->CHOICESINFO:Lcom/huawei/hms/ads/unity/UnityImageType;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

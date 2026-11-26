###### Class com.huawei.hms.ads.ia (com.huawei.hms.ads.ia)
.class public Lcom/huawei/hms/ads/ia;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/iq;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/hms/ads/fz<",
        "Lcom/huawei/hms/ads/jv;",
        ">;",
        "Lcom/huawei/hms/ads/iq<",
        "Lcom/huawei/hms/ads/jv;",
        ">;"
    }
.end annotation


# instance fields
.field private B:I

.field private C:Lcom/huawei/openalliance/ad/inter/i;

.field private D:Lcom/huawei/hms/ads/RequestOptions;

.field private F:Lcom/huawei/openalliance/ad/inter/data/g;

.field private L:Landroid/location/Location;

.field private S:Landroid/content/Context;

.field private a:Lcom/huawei/openalliance/ad/inter/data/s;

.field private b:Ljava/lang/Integer;

.field private c:Ljava/lang/Integer;

.field private d:Ljava/lang/Integer;

.field private e:Z

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/jv;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ia;->e:Z

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    if-nez p1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_10
    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/k;)Lcom/huawei/openalliance/ad/beans/inner/SourceParam;
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->I()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/k;->S()Z

    move-result p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(Z)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Z)V

    if-nez v0, :cond_2d

    const/high16 p1, 0x3200000

    goto :goto_31

    :cond_2d
    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->q()I

    move-result p1

    :goto_31
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(I)V

    return-object v1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia;Lcom/huawei/openalliance/ad/inter/data/g;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia;Ljava/util/Map;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ia;->Code(Ljava/util/Map;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p0

    return-object p0
.end method

.method private Code(Ljava/util/Map;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;>;)",
            "Lcom/huawei/openalliance/ad/inter/data/g;"
        }
    .end annotation

    if-eqz p1, :cond_2d

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/g;

    return-object p1

    :cond_2d
    const/4 p1, 0x0

    return-object p1
.end method

.method private Code(I)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/ia$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/ia$5;-><init>(Lcom/huawei/hms/ads/ia;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ia;->F()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ia;->Code(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/hms/ads/ia;->V(Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 2

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->d_()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ia;->e:Z

    return-void
.end method

.method private F()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    const/16 v1, 0x1f3

    const-string v2, "BannerPresenter"

    if-nez v0, :cond_11

    const-string v0, "downLoadBitmap nativeAd is null"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ia;->Code(I)V

    return-void

    :cond_11
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/g;->Z()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v0, "downLoadBitmap imageInfo is null"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ia;->Code(I)V

    return-void

    :cond_24
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/k;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/openalliance/ad/inter/data/k;)Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/inter/data/d;->n()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/huawei/hms/ads/ia$4;

    invoke-direct {v5, p0, v0}, Lcom/huawei/hms/ads/ia$4;-><init>(Lcom/huawei/hms/ads/ia;Lcom/huawei/openalliance/ad/inter/data/k;)V

    invoke-static {v2, v1, v3, v4, v5}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/ia;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    return-object p0
.end method

.method private S()V
    .registers 5

    iget v0, p0, Lcom/huawei/hms/ads/ia;->B:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_66

    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    if-nez v0, :cond_a

    goto :goto_66

    :cond_a
    instance-of v2, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v2, :cond_15

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->aq()Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "BannerPresenter"

    const-string v3, "setBannerRefresh: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_29

    goto :goto_66

    :cond_29
    const-string v1, "N"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_34

    const-wide/16 v0, 0x0

    goto :goto_4b

    :cond_34
    const-string v1, "Y"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->o()J

    move-result-wide v0

    goto :goto_4b

    :cond_47
    :try_start_47
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_4b
    .catch Ljava/lang/NumberFormatException; {:try_start_47 .. :try_end_4b} :catch_54

    :goto_4b
    new-instance v2, Lcom/huawei/hms/ads/ia$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/huawei/hms/ads/ia$3;-><init>(Lcom/huawei/hms/ads/ia;J)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :catch_54
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "parseIntOrDefault exception: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_66
    :goto_66
    return-void
.end method

.method private V(Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/ia$7;

    invoke-direct {v0, p0, p1, p3, p2}, Lcom/huawei/hms/ads/ia$7;-><init>(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/ia;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ia;->S()V

    return-void
.end method


# virtual methods
.method public C()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    const/4 v0, 0x1

    return v0
.end method

.method public Code(Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ia;->e:Z

    if-eqz v0, :cond_2c

    :try_start_4
    instance-of v0, p3, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_16

    const/high16 v0, 0x40a00000    # 5.0f

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, p3, v0, v1}, Lcom/huawei/openalliance/ad/utils/x;->Code(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    :catchall_14
    move-exception p1

    goto :goto_25

    :cond_16
    instance-of v0, p3, Lcom/huawei/hms/ads/dt;

    if-eqz v0, :cond_2c

    check-cast p3, Lcom/huawei/hms/ads/dt;

    new-instance v0, Lcom/huawei/hms/ads/ia$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/hms/ads/ia$6;-><init>(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/widget/ImageView;)V

    invoke-virtual {p3, v0}, Lcom/huawei/hms/ads/dt;->Code(Lcom/huawei/hms/ads/dt$a;)V
    :try_end_24
    .catchall {:try_start_4 .. :try_end_24} :catchall_14

    return-void

    :goto_25
    const-string p2, "BannerPresenter"

    const-string p3, "set banner background encounter exception: "

    invoke-static {p3, p2, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2c
    return-void
.end method

.method public Code(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->L:Landroid/location/Location;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->D:Lcom/huawei/hms/ads/RequestOptions;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->F:Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    :goto_8
    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void

    :cond_b
    const/4 p1, 0x0

    goto :goto_8
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/s;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->a:Lcom/huawei/openalliance/ad/inter/data/s;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->b:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/String;ILjava/util/List;I)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "BannerPresenter"

    if-eqz p1, :cond_eb

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    goto/16 :goto_eb

    :cond_c
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "loadAd ,adId:%s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    iput p4, p0, Lcom/huawei/hms/ads/ia;->B:I

    new-instance p4, Lcom/huawei/openalliance/ad/inter/m;

    iget-object v0, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-direct {p4, v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/inter/m;-><init>(Landroid/content/Context;[Ljava/lang/String;ILjava/util/List;)V

    iput-object p4, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    instance-of p1, p4, Lcom/huawei/openalliance/ad/inter/m;

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->L:Landroid/location/Location;

    invoke-virtual {p4, p1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Landroid/location/Location;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    check-cast p1, Lcom/huawei/openalliance/ad/inter/m;

    iget p2, p0, Lcom/huawei/hms/ads/ia;->B:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/m;->Z(Ljava/lang/Integer;)V

    :cond_3c
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p2, p0, Lcom/huawei/hms/ads/ia;->D:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {p2}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/inter/i;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p2, p0, Lcom/huawei/hms/ads/ia;->b:Ljava/lang/Integer;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/inter/i;->Code(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_68

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/views/PPSBannerView;

    if-eqz p1, :cond_68

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerSize()Lcom/huawei/openalliance/ad/inter/data/b;

    move-result-object p1

    goto :goto_69

    :cond_68
    move-object p1, p2

    :goto_69
    if-eqz p1, :cond_86

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/b;->I()I

    move-result p4

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/huawei/openalliance/ad/inter/i;->V(Ljava/lang/Integer;)V

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/b;->Z()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p3, p1}, Lcom/huawei/openalliance/ad/inter/i;->I(Ljava/lang/Integer;)V

    goto :goto_94

    :cond_86
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->c:Ljava/lang/Integer;

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->V(Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->d:Ljava/lang/Integer;

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->I(Ljava/lang/Integer;)V

    :goto_94
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->f:Ljava/lang/String;

    if-eqz p1, :cond_9d

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    invoke-interface {p3, p1}, Lcom/huawei/openalliance/ad/inter/i;->Z(Ljava/lang/String;)V

    :cond_9d
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->a:Lcom/huawei/openalliance/ad/inter/data/s;

    if-eqz p1, :cond_cb

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/s;->Code()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p3, p1}, Lcom/huawei/openalliance/ad/inter/i;->Code(Ljava/util/Set;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->a:Lcom/huawei/openalliance/ad/inter/data/s;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/s;->V()I

    move-result p3

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->Code(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->a:Lcom/huawei/openalliance/ad/inter/data/s;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/s;->I()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->V(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->a:Lcom/huawei/openalliance/ad/inter/data/s;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/inter/data/s;->Z()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->I(Ljava/lang/String;)V

    :cond_cb
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    new-instance p3, Lcom/huawei/hms/ads/ia$2;

    invoke-direct {p3, p0}, Lcom/huawei/hms/ads/ia$2;-><init>(Lcom/huawei/hms/ads/ia;)V

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->Code(Lcom/huawei/openalliance/ad/inter/listeners/n;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    new-instance p3, Lcom/huawei/hms/ads/ia$a;

    invoke-direct {p3, p0}, Lcom/huawei/hms/ads/ia$a;-><init>(Lcom/huawei/hms/ads/ia;)V

    invoke-interface {p1, p3}, Lcom/huawei/openalliance/ad/inter/i;->Code(Lcom/huawei/openalliance/ad/inter/listeners/e;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result p1

    iget-object p3, p0, Lcom/huawei/hms/ads/ia;->C:Lcom/huawei/openalliance/ad/inter/i;

    invoke-interface {p3, p1, p2, v2}, Lcom/huawei/openalliance/ad/inter/i;->Code(ILjava/lang/String;Z)V

    return-void

    :cond_eb
    :goto_eb
    const-string p1, "adId is null or empty when load ad"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/hms/ads/ia$1;

    invoke-direct {p1, p0}, Lcom/huawei/hms/ads/ia$1;-><init>(Lcom/huawei/hms/ads/ia;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/g;J)V
    .registers 6

    instance-of v0, p2, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_46

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p3, p4}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(J)V

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    :cond_36
    iget-object p1, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string p2, "rptAdInvalidEvt"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p3, p4, p4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_46
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/b;F)Z
    .registers 13

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/views/PPSBannerView;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    :cond_a
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-string v7, "BannerPresenter"

    if-eqz v4, :cond_3d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v9, v5, [Ljava/lang/Object;

    aput-object v4, v9, v1

    aput-object v8, v9, v6

    const-string v4, "banner view width: %s, height: %s"

    invoke-static {v7, v4, v9}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3d
    iget-object v4, p0, Lcom/huawei/hms/ads/ia;->S:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v8, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    if-gt v3, v8, :cond_ac

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, v4, :cond_4c

    goto :goto_ac

    :cond_4c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/b;->Code()I

    move-result v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/b;->V()I

    move-result p1

    sub-int v8, v4, v3

    int-to-float v8, v8

    int-to-float v4, v4

    div-float/2addr v8, v4

    sub-int v9, p1, v0

    int-to-float v9, v9

    int-to-float p1, p1

    div-float/2addr v9, p1

    cmpg-float v8, v8, p2

    if-gez v8, :cond_68

    cmpg-float p2, v9, p2

    if-gez p2, :cond_68

    const/4 p2, 0x1

    goto :goto_69

    :cond_68
    const/4 p2, 0x0

    :goto_69
    if-nez p2, :cond_ab

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result v2

    const/4 v8, 0x0

    cmpl-float v8, v2, v8

    if-lez v8, :cond_ab

    div-float/2addr v4, v2

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v4, v2, v1

    aput-object p1, v2, v6

    aput-object v3, v2, v5

    const/4 p1, 0x3

    aput-object v0, v2, p1

    const-string p1, "Not enough space to show ad. Needs %s\u00d7%s dp, but only has %s\u00d7%s dp"

    invoke-static {v7, p1, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_ab
    return p2

    :cond_ac
    :goto_ac
    const-string p1, "Ad view is off screen"

    invoke-static {v7, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public I(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->d:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->c:Ljava/lang/Integer;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia;->f:Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass1 (com.huawei.hms.ads.ia$1)
.class Lcom/huawei/hms/ads/ia$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$1;->Code:Lcom/huawei/hms/ads/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$1;->Code:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    const/16 v1, 0x2be

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jv;->Code(I)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass2 (com.huawei.hms.ads.ia$2)
.class Lcom/huawei/hms/ads/ia$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$2;->Code:Lcom/huawei/hms/ads/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 4

    const-string v0, "BannerPresenter"

    const-string v1, "loadAd onAdFailed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ia$2$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/ia$2$2;-><init>(Lcom/huawei/hms/ads/ia$2;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public Code(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;>;)V"
        }
    .end annotation

    const-string v0, "BannerPresenter"

    const-string v1, "loadAd onAdsLoaded"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$2;->Code:Lcom/huawei/hms/ads/ia;

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/hms/ads/ia;Ljava/util/Map;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/hms/ads/ia;Lcom/huawei/openalliance/ad/inter/data/g;)Lcom/huawei/openalliance/ad/inter/data/g;

    new-instance p1, Lcom/huawei/hms/ads/ia$2$1;

    invoke-direct {p1, p0}, Lcom/huawei/hms/ads/ia$2$1;-><init>(Lcom/huawei/hms/ads/ia$2;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia$2;->Code:Lcom/huawei/hms/ads/ia;

    invoke-static {p1}, Lcom/huawei/hms/ads/ia;->V(Lcom/huawei/hms/ads/ia;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.ia$2$1)
.class Lcom/huawei/hms/ads/ia$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ia$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$2$1;->Code:Lcom/huawei/hms/ads/ia$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$2$1;->Code:Lcom/huawei/hms/ads/ia$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/ia$2;->Code:Lcom/huawei/hms/ads/ia;

    invoke-static {v0}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/hms/ads/ia;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass2.RunnableC01192 (com.huawei.hms.ads.ia$2$2)
.class Lcom/huawei/hms/ads/ia$2$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/hms/ads/ia$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia$2;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$2$2;->V:Lcom/huawei/hms/ads/ia$2;

    iput p2, p0, Lcom/huawei/hms/ads/ia$2$2;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$2$2;->V:Lcom/huawei/hms/ads/ia$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/ia$2;->Code:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    iget v1, p0, Lcom/huawei/hms/ads/ia$2$2;->Code:I

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jv;->Code(I)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass3 (com.huawei.hms.ads.ia$3)
.class Lcom/huawei/hms/ads/ia$3;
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

.field final synthetic V:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;J)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$3;->V:Lcom/huawei/hms/ads/ia;

    iput-wide p2, p0, Lcom/huawei/hms/ads/ia$3;->Code:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$3;->V:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    iget-wide v1, p0, Lcom/huawei/hms/ads/ia$3;->Code:J

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jv;->Code(J)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass4 (com.huawei.hms.ads.ia$4)
.class Lcom/huawei/hms/ads/ia$4;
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

.field final synthetic V:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;Lcom/huawei/openalliance/ad/inter/data/k;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$4;->V:Lcom/huawei/hms/ads/ia;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$4;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "BannerPresenter"

    const-string v1, "loadImage onFail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$4;->V:Lcom/huawei/hms/ads/ia;

    const/16 v1, 0x1f3

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/hms/ads/ia;I)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$4;->Code:Lcom/huawei/openalliance/ad/inter/data/k;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/k;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_14

    new-instance p1, Lcom/huawei/hms/ads/ia$4$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/ia$4$1;-><init>(Lcom/huawei/hms/ads/ia$4;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_14
    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass4.AnonymousClass1 (com.huawei.hms.ads.ia$4$1)
.class Lcom/huawei/hms/ads/ia$4$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/ia$4;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia$4;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$4$1;->V:Lcom/huawei/hms/ads/ia$4;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$4$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$4$1;->V:Lcom/huawei/hms/ads/ia$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/ia$4;->V:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$4$1;->Code:Landroid/graphics/drawable/Drawable;

    iget-object v2, p0, Lcom/huawei/hms/ads/ia$4$1;->V:Lcom/huawei/hms/ads/ia$4;

    iget-object v2, v2, Lcom/huawei/hms/ads/ia$4;->V:Lcom/huawei/hms/ads/ia;

    invoke-static {v2}, Lcom/huawei/hms/ads/ia;->I(Lcom/huawei/hms/ads/ia;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jv;->Code(Landroid/graphics/drawable/Drawable;Lcom/huawei/openalliance/ad/inter/data/g;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass5 (com.huawei.hms.ads.ia$5)
.class Lcom/huawei/hms/ads/ia$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$5;->V:Lcom/huawei/hms/ads/ia;

    iput p2, p0, Lcom/huawei/hms/ads/ia$5;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$5;->V:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    iget v1, p0, Lcom/huawei/hms/ads/ia$5;->Code:I

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jv;->Code(I)V

    iget v0, p0, Lcom/huawei/hms/ads/ia$5;->Code:I

    const/16 v1, 0x1f3

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$5;->V:Lcom/huawei/hms/ads/ia;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    invoke-interface {v0}, Lcom/huawei/hms/ads/jv;->B()V

    :cond_1e
    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass6 (com.huawei.hms.ads.ia$6)
.class Lcom/huawei/hms/ads/ia$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/dt$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/hms/ads/ia;

.field final synthetic V:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/widget/ImageView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$6;->I:Lcom/huawei/hms/ads/ia;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$6;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/ia$6;->V:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Landroid/graphics/Bitmap;)V
    .registers 5

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$6;->Code:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ia$6;->I:Lcom/huawei/hms/ads/ia;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$6;->Code:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/ia$6;->V:Landroid/widget/ImageView;

    invoke-static {p1, v1, v2, v0}, Lcom/huawei/hms/ads/ia;->Code(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass7 (com.huawei.hms.ads.ia$7)
.class Lcom/huawei/hms/ads/ia$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Landroid/widget/ImageView;

.field final synthetic V:Landroid/graphics/drawable/Drawable;

.field final synthetic Z:Lcom/huawei/hms/ads/ia;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;Landroid/content/Context;Landroid/graphics/drawable/Drawable;Landroid/widget/ImageView;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$7;->Z:Lcom/huawei/hms/ads/ia;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$7;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/ia$7;->V:Landroid/graphics/drawable/Drawable;

    iput-object p4, p0, Lcom/huawei/hms/ads/ia$7;->I:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$7;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$7;->V:Landroid/graphics/drawable/Drawable;

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/x;->Code(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FF)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/ia$7$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/hms/ads/ia$7$1;-><init>(Lcom/huawei/hms/ads/ia$7;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.AnonymousClass7.AnonymousClass1 (com.huawei.hms.ads.ia$7$1)
.class Lcom/huawei/hms/ads/ia$7$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/ia$7;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia$7;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$7$1;->V:Lcom/huawei/hms/ads/ia$7;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$7$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$7$1;->V:Lcom/huawei/hms/ads/ia$7;

    iget-object v0, v0, Lcom/huawei/hms/ads/ia$7;->I:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$7$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.a (com.huawei.hms.ads.ia$a)
.class Lcom/huawei/hms/ads/ia$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/ia;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/ia$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ia$a;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ia$a;->Code:Ljava/lang/ref/WeakReference;

    return-object p0
.end method


# virtual methods
.method public Code(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/ia$a$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/ia$a$1;-><init>(Lcom/huawei/hms/ads/ia$a;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ia.a.AnonymousClass1 (com.huawei.hms.ads.ia$a$1)
.class Lcom/huawei/hms/ads/ia$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/util/List;

.field final synthetic V:Lcom/huawei/hms/ads/ia$a;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ia$a;Ljava/util/List;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ia$a$1;->V:Lcom/huawei/hms/ads/ia$a;

    iput-object p2, p0, Lcom/huawei/hms/ads/ia$a$1;->Code:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ia$a$1;->V:Lcom/huawei/hms/ads/ia$a;

    invoke-static {v0}, Lcom/huawei/hms/ads/ia$a;->Code(Lcom/huawei/hms/ads/ia$a;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/ia;

    const-string v1, "BannerPresenter"

    if-nez v0, :cond_16

    const-string v0, "onInValidContentIdsGot presenter is null"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    const-string v2, "loadAd onInValidContentIdsGot"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jv;

    iget-object v1, p0, Lcom/huawei/hms/ads/ia$a$1;->Code:Ljava/util/List;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jv;->Code(Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ih (com.huawei.hms.ads.ih)
.class public Lcom/huawei/hms/ads/ih;
.super Lcom/huawei/hms/ads/ig;

# interfaces
.implements Lcom/huawei/hms/ads/it;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/jw;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/ig;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/kc;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ih;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/ih;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method


# virtual methods
.method public V(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jw;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->B()V

    const-string v0, "PPSImageViewPresenter"

    const-string v1, "onMaterialLoaded - begin to load image"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    new-instance v2, Lcom/huawei/hms/ads/ih$1;

    invoke-direct {v2, p0, p1}, Lcom/huawei/hms/ads/ih$1;-><init>(Lcom/huawei/hms/ads/ih;Ljava/lang/String;)V

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ih.AnonymousClass1 (com.huawei.hms.ads.ih$1)
.class Lcom/huawei/hms/ads/ih$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/utils/am;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/hms/ads/ih;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ih;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    iput-object p2, p0, Lcom/huawei/hms/ads/ih$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PPSImageViewPresenter"

    const-string v1, "onMaterialLoaded - image load failed"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/ih$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/ih$1$2;-><init>(Lcom/huawei/hms/ads/ih$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    invoke-static {v0}, Lcom/huawei/hms/ads/ih;->V(Lcom/huawei/hms/ads/ih;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ig;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/ih$1;->Code:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_18

    const-string p1, "PPSImageViewPresenter"

    const-string v0, "onMaterialLoaded - image load success"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/hms/ads/ih$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/ih$1$1;-><init>(Lcom/huawei/hms/ads/ih$1;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Lcom/huawei/hms/ads/ih$1;->Code()V

    iget-object p1, p0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    iget-object p2, p1, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    const-string v0, "url not equals filePath"

    invoke-static {p1}, Lcom/huawei/hms/ads/ih;->Code(Lcom/huawei/hms/ads/ih;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    const/4 v1, 0x5

    invoke-static {p2, v1, v0, p1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ih.AnonymousClass1.RunnableC01211 (com.huawei.hms.ads.ih$1$1)
.class Lcom/huawei/hms/ads/ih$1$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/ih$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ih$1;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/ih$1$1;->V:Lcom/huawei/hms/ads/ih$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/ih$1$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ih$1$1;->V:Lcom/huawei/hms/ads/ih$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jw;

    iget-object v1, p0, Lcom/huawei/hms/ads/ih$1$1;->Code:Landroid/graphics/drawable/Drawable;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jw;->Code(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ih$1$1;->V:Lcom/huawei/hms/ads/ih$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jw;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->Z()V

    return-void
.end method

###### Class com.huawei.hms.ads.ih.AnonymousClass1.AnonymousClass2 (com.huawei.hms.ads.ih$1$2)
.class Lcom/huawei/hms/ads/ih$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ih$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ih$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ih$1$2;->Code:Lcom/huawei/hms/ads/ih$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ih$1$2;->Code:Lcom/huawei/hms/ads/ih$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/ih$1;->V:Lcom/huawei/hms/ads/ih;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jw;

    const/16 v1, -0x9

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kc;->Code(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;


# static fields
.field public static final a:Ljava/lang/String; = "xrinfo"

.field public static final b:Ljava/lang/String; = "1"

.field public static final c:I = 0x0

.field public static final d:I = 0x1

.field public static final e:I = 0x2

.field private static final g:Ljava/lang/String; = "PPSArActivity"

.field private static final h:[Ljava/lang/String;

.field private static final i:Ljava/lang/String; = "file:///android_asset/ar/sceneBackground.png"

.field private static final j:I = 0x1


# instance fields
.field f:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

.field private l:Landroid/content/Context;

.field private m:Landroid/content/Intent;

.field private n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private o:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;"
        }
    .end annotation
.end field

.field private p:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;

.field private q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

.field private r:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private s:Ljava/lang/String;

.field private t:I

.field private u:Lcom/huawei/openalliance/ad/ppskit/l;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "android.permission.CAMERA"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->h:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->o:Ljava/util/List;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->u:Lcom/huawei/openalliance/ad/ppskit/l;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;
    .registers 13

    const-string v0, "1"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2d

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ar"

    invoke-static {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Landroid/graphics/drawable/Drawable;

    goto :goto_2e

    :catchall_2a
    move-exception v0

    move-object p1, v0

    goto :goto_8a

    :cond_2d
    move-object v2, v1

    :goto_2e
    if-nez v2, :cond_3b

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0801a6

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_3b
    move-object v5, v2

    const-string v2, "file:///android_asset/ar/sceneBackground.png"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    if-eqz v3, :cond_52

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_52

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v2

    :cond_52
    move-object v6, v2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v2, :cond_61

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    move-object v10, v2

    goto :goto_62

    :cond_61
    move-object v10, v1

    :goto_62
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->f()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    const-string v7, ""

    invoke-direct/range {v3 .. v10}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_84

    goto :goto_86

    :cond_84
    const-string v0, "0"

    :goto_86
    invoke-virtual {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->f(Ljava/lang/String;)V
    :try_end_89
    .catchall {:try_start_3 .. :try_end_89} :catchall_2a

    return-object v3

    :goto_8a
    const-string v0, "PPSArActivity"

    const-string v2, "Exception setCardItem:"

    invoke-static {v2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p1
.end method

.method private a(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    .registers 12

    const-string v0, "file://"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->k(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "PPSArActivity"

    if-nez v1, :cond_73

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_73

    :cond_12
    :try_start_12
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ge v4, v5, :cond_30

    const-string v4, "content"

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2b

    goto :goto_30

    :cond_2b
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    goto :goto_49

    :cond_30
    :goto_30
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_43

    const-string v4, "file name:%s"

    new-array v5, v7, [Ljava/lang/Object;

    aput-object p1, v5, v6

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_43
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-static {v4, v1, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_49
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p3

    if-eqz p3, :cond_58

    const-string p3, "path:%s"

    new-array v1, v7, [Ljava/lang/Object;

    aput-object p1, v1, v6

    invoke-static {v3, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_58
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_72

    if-eqz p2, :cond_6c

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_6c
    .catchall {:try_start_12 .. :try_end_6c} :catchall_6d

    :cond_6c
    return-object p1

    :catchall_6d
    const-string p1, "copy image error"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_72
    return-object v2

    :cond_73
    :goto_73
    const-string p1, "file name is invalid"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/l;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/l;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/l;)V
    .registers 10

    const-string v0, "PPSArActivity"

    const-string v1, "start to copy ar files"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Z)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/l;->a()V

    return-void

    :cond_16
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_70

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_2f

    :cond_2d
    :goto_2d
    const/4 v0, 0x0

    goto :goto_70

    :cond_2f
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v5

    const-string v6, "xrinfo"

    invoke-direct {p0, v5, v0, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;ZLjava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_2d

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    invoke-direct {p0, v2, v4, v6, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;ZLjava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2d

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->j()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x2

    invoke-direct {p0, v3, v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;ZLjava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->i()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->j()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_2d

    :cond_70
    :goto_70
    if-eqz p2, :cond_7b

    if-eqz v0, :cond_78

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/l;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_78
    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/l;->a()V

    :cond_7b
    return-void
.end method

.method private a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ")V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_3c

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const-string v2, "fatsdk_open_ar"

    if-lt v0, v1, :cond_16

    const/4 v0, 0x0

    invoke-static {p1, v2, v0}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_13
    check-cast p1, Ljava/lang/String;

    goto :goto_1b

    :cond_16
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_13

    :goto_1b
    if-eqz p1, :cond_3c

    const-string v0, "1"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3c

    const-string p1, "PPSArActivity"

    const-string v0, "insert fat content"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l()V

    if-eqz p2, :cond_3c

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_3c
    return-void
.end method

.method private a(Z)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Z)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const-string v1, "PPSArActivity"

    if-nez v0, :cond_42

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "size:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    :goto_27
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_41

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    move-result-object v1

    if-eqz v1, :cond_3e

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->o:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_41
    return-void

    :cond_42
    const-string p1, "there is no ar"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a([Ljava/lang/String;)V
    .registers 3

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/c;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/j;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/dialog/a;->show()V

    const-string p1, "PPSArActivity"

    const-string v0, "handlePermissionsRefuse"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;ZLjava/lang/String;I)Z
    .registers 11

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    return v0

    :cond_f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_21

    new-array v2, v0, [Ljava/lang/Object;

    aput-object v1, v2, v3

    const-string v4, "PPSArActivity"

    const-string v5, "try to copy file:%s"

    invoke-static {v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    invoke-direct {p0, v1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_35

    if-nez p4, :cond_30

    const-string p2, "file:///android_asset/ar/sceneBackground.png"

    goto :goto_35

    :cond_30
    if-ne p4, v0, :cond_34

    const/4 p2, 0x0

    goto :goto_35

    :cond_34
    return v3

    :cond_35
    :goto_35
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    return v0
.end method

.method private a(Ljava/util/List;Ljava/lang/String;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_61

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_61

    :cond_e
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_25

    goto :goto_12

    :cond_25
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "xrinfo"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_59

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v4

    aput-object v2, v3, v1

    const-string v5, "PPSArActivity"

    const-string v6, "copy attachment:%s, to subdir:%s"

    invoke-static {v5, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_59
    invoke-direct {p0, v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    goto :goto_12

    :cond_61
    :goto_61
    return v1
.end method

.method private b(Z)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v1, "PPSArActivity"

    const/4 v2, 0x0

    if-nez v0, :cond_d

    const-string p1, "there is no adLandingPageData"

    :goto_9
    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_d
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-nez v0, :cond_16

    const-string p1, "there is no MetaData"

    goto :goto_9

    :cond_16
    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_25

    return-object v2

    :cond_25
    return-object p1

    :cond_26
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_37

    return-object v2

    :cond_37
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    return-object p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c(Z)V

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->r:Lcom/huawei/openalliance/ad/ppskit/ay;

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m()Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private c(Z)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    :cond_7
    const v0, 0x7f0a0ec9

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/remoteloader/XrKitFeatureFactory;->createXrKitFeature(Landroid/content/Context;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->p:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;

    const-string v0, "PPSArActivity"

    const-string v1, "create ar sceneView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->p:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-interface {v0, v1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;->createArSceneView(Landroid/content/Context;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->setOnArViewLitener(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/i;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->o:Ljava/util/List;

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->t:I

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f:Ljava/util/Map;

    move v7, p1

    invoke-virtual/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;Ljava/util/List;ILjava/util/Map;Z)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/openalliance/ad/ppskit/l;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->u:Lcom/huawei/openalliance/ad/ppskit/l;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Landroid/content/Intent;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m:Landroid/content/Intent;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    return-object p0
.end method

.method private j()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private k()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private l()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private m()Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f:Ljava/util/Map;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Z)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->r:Lcom/huawei/openalliance/ad/ppskit/ay;

    if-eqz v1, :cond_1c

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v3, :cond_1c

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v5, "arAdClick"

    invoke-interface {v1, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    :cond_1c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, 0x1

    return v0

    :cond_24
    return v2
.end method


# virtual methods
.method public a()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;I)V

    const v0, 0x7f0d0092

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a09a2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "PPSArActivity"

    if-eqz v0, :cond_15

    const-string p1, "onChangeDisplayModel: change to 3D"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "ar3dOpen"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Ljava/lang/String;)V

    return-void

    :cond_15
    const-string v0, "2"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    const-string p1, "onChangeDisplayModel: change to AR"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "arCameraOpen"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->h:[Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_33

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_33
    return-void

    :cond_34
    const-string p1, "onChangeDisplayModel: other"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSArActivity"

    return-object v0
.end method

.method public b_()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_f
    return-void
.end method

.method public c_()V
    .registers 7

    const-string v0, "PPSArActivity"

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    :try_start_8
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->Q(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1f

    const-string v1, "Xr kit IS NOT EXIST"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    const-string v1, "XrKitFeatureFactory IS NOT EXIST"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :cond_1f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m:Landroid/content/Intent;

    const-string v2, "arLinkedParams"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/util/Map;

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_4b

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4b

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f:Ljava/util/Map;

    :cond_4b
    :try_start_4b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_a6

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m:Landroid/content/Intent;

    const-string v3, "contentRecord"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    if-eqz v3, :cond_75

    const-string v3, "adcontent from intent:%s"

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v1, v4, v5

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_75

    :catchall_73
    const/4 v2, 0x0

    goto :goto_c1

    :cond_75
    :goto_75
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_a6

    const-class v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-array v4, v5, [Ljava/lang/Class;

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_a6

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_a6

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V
    :try_end_98
    .catchall {:try_start_4b .. :try_end_98} :catchall_73

    :try_start_98
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f:Ljava/util/Map;

    invoke-direct {p0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_a7

    :cond_a6
    const/4 v2, 0x0

    :goto_a7
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_ca

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m:Landroid/content/Intent;

    const-string v3, "content_id"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;

    invoke-direct {v3, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    :try_end_c0
    .catchall {:try_start_98 .. :try_end_c0} :catchall_c1

    goto :goto_ca

    :catchall_c1
    :goto_c1
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b()Ljava/lang/String;

    move-result-object v1

    const-string v3, "fail to get adLandingPageData"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_ca
    :goto_ca
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_d7

    const-string v1, "adLandingPageData is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void

    :cond_d7
    :try_start_d7
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_e3

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    goto :goto_e3

    :catchall_e1
    move-exception v0

    goto :goto_131

    :cond_e3
    :goto_e3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_106

    const/4 v1, 0x0

    :goto_ec
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_106

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0x12c

    if-ne v4, v3, :cond_103

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_103
    add-int/lit8 v1, v1, 0x1

    goto :goto_ec

    :cond_106
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Ljava/util/List;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->m:Landroid/content/Intent;

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->a(Landroid/content/Intent;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->r:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->s:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v4, "arLandingOpen"

    invoke-interface {v0, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    if-nez v2, :cond_14d

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Z)V

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c(Z)V
    :try_end_130
    .catchall {:try_start_d7 .. :try_end_130} :catchall_e1

    goto :goto_14d

    :goto_131
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onCreate ex: "

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :cond_14d
    :goto_14d
    return-void
.end method

.method public g()V
    .registers 3

    const-string v0, "PPSArActivity"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->j()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

.method public h()V
    .registers 1

    return-void
.end method

.method public i()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->l:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const-string v0, "PPSArActivity"

    const-string v1, "onBackPressed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->j()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_2d

    :cond_3
    const-string v0, "onConfigurationChanged"

    const-string v1, "PPSArActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz p1, :cond_1b

    const-string p1, "sceneView destroy"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    invoke-interface {p1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->destroy()V

    :cond_1b
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz p1, :cond_2d

    const-string p1, "sceneView resume"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    invoke-interface {p1}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->resume()V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_d

    const-string v0, "cardIndex"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->t:I

    :cond_d
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "cardIndex:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->t:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PPSArActivity"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_22
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c_()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    return-void

    :catchall_26
    move-exception p1

    const-string v1, "onCreate error:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onDestroy()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    const-string v0, "onDestroy"

    const-string v1, "PPSArActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz v0, :cond_18

    const-string v0, "sceneView destroy"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    invoke-interface {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->destroy()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->p:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;

    if-eqz v0, :cond_1f

    invoke-static {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/remoteloader/XrKitFeatureFactory;->releaseFeature(Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IXrKitFeature;)V

    :cond_1f
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    const/4 p1, 0x1

    return p1

    :cond_e
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onPause()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onPause()V

    const-string v0, "onPause"

    const-string v1, "PPSArActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz v0, :cond_18

    const-string v0, "sceneView pause"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    invoke-interface {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->pause()V

    :cond_18
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSArActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne v0, p1, :cond_59

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "onRequestPermissionsResult counts: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x3a

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length v2, p3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_37
    array-length v3, p3

    if-ge v1, v3, :cond_54

    aget v3, p3, v1

    if-nez v3, :cond_3f

    goto :goto_51

    :cond_3f
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x17

    if-lt v3, v4, :cond_4c

    aget-object v3, p2, v1

    invoke-virtual {p0, v3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v3

    goto :goto_4d

    :cond_4c
    const/4 v3, 0x0

    :goto_4d
    if-eqz v3, :cond_50

    goto :goto_51

    :cond_50
    const/4 v2, 0x1

    :goto_51
    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    :cond_54
    if-eqz v2, :cond_59

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a([Ljava/lang/String;)V

    :cond_59
    return-void
.end method

.method public onResume()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    const-string v0, "onResume"

    const-string v1, "PPSArActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    if-eqz v0, :cond_18

    const-string v0, "sceneView resume"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->q:Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    invoke-interface {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->resume()V

    :cond_18
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    if-eqz p1, :cond_10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSArView;->getmCurrentIndex()I

    move-result v0

    const-string v1, "cardIndex"

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_10
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass1.RunnableC01481 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSArActivity"

    const-string v1, "copy files success"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass1.RunnableC01481.RunnableC01491 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$1$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    if-eqz v0, :cond_20

    const-string v0, "PPSArActivity"

    const-string v1, "sceneView resume"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/featurelayer/sharedfeature/xrkit/sdk/IArSceneView;->resume()V

    :cond_20
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSArActivity"

    const-string v1, "copy files error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/openalliance/ad/ppskit/l;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/l;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Landroid/content/Intent;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$3;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$4)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$5)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v2, "pps"

    const-string v3, "xrinfo"

    invoke-static {v0, v1, v2, v1, v3}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_2f

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "PPSArActivity"

    const-string v3, "delete file:%s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$6)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "caller_package_name"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "slotid"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v1

    const-string v2, "apiReqConfig"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_30

    return-void

    :catchall_30
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSArActivity"

    const-string v2, "updateConfig error: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$7)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity$7;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;->e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSArActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->b(J)V

    return-void
.end method

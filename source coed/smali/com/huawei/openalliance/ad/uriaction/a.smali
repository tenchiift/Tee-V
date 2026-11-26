###### Class com.huawei.openalliance.ad.uriaction.a (com.huawei.openalliance.ad.uriaction.a)
.class public Lcom/huawei/openalliance/ad/uriaction/a;
.super Lcom/huawei/openalliance/ad/uriaction/q;


# static fields
.field private static final Code:Ljava/lang/String; = "AppAction"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/uriaction/q;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method private Code(Landroid/content/Intent;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/inter/b;->Code()Lcom/huawei/openalliance/ad/inter/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/b;->I()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "at is null ? "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppAction"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26

    return-void

    :cond_26
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/uriaction/a;->V(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string p1, "isHwPPSUri false."

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_36
    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_44

    const-string p1, "isHMSInstalled false."

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_44
    const-string v1, "accessToken"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-void
.end method

.method private Code(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_15

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "hwpps"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_15

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_15
    return-void
.end method

.method private static Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    if-nez p0, :cond_a

    const-string p0, "AppAction"

    const-string v0, "appInfo is empty."

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/a$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/uriaction/a$1;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/a$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/uriaction/a$2;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method private V(Ljava/lang/String;)Z
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    :try_start_8
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v2, "hwpps"

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_28

    const-string p1, "landingpage"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_26

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    return p1

    :catchall_26
    move-exception p1

    goto :goto_29

    :cond_28
    return v1

    :goto_29
    const-string v0, "AppAction"

    const-string v2, "isHwPPSUri exception."

    invoke-static {v2, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method private Z()V
    .registers 7

    const-string v0, "AppAction"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->d()Lcom/huawei/openalliance/ad/beans/metadata/ApkInfo;

    move-result-object v1

    if-eqz v1, :cond_21

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/ApkInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_21

    const/4 v1, 0x2

    goto :goto_22

    :catch_1f
    move-exception v1

    goto :goto_34

    :cond_21
    const/4 v1, 0x1

    :goto_22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v5, "intentFail"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3, v4, v5, v2, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    :try_end_33
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_33} :catch_46
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_33} :catch_1f

    return-void

    :goto_34
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "recordOpenFailEvent "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_42
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    :catch_46
    const-string v1, "recordOpenFailEvent IllegalStateException"

    goto :goto_42

    :goto_49
    return-void
.end method


# virtual methods
.method public Code()Z
    .registers 8

    const-string v0, "handle app action"

    const-string v1, "AppAction"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_12

    move-object v0, v2

    goto :goto_16

    :cond_12
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    :goto_16
    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->l()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-static {v4, v3, v0}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_5c

    iget-object v4, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    instance-of v4, v4, Landroid/app/Activity;

    if-nez v4, :cond_2f

    const/high16 v4, 0x10000000

    invoke-virtual {v0, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_2f
    invoke-direct {p0, v0, v3}, Lcom/huawei/openalliance/ad/uriaction/a;->Code(Landroid/content/Intent;Ljava/lang/String;)V

    sget-object v3, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/a;->Code(Landroid/content/Intent;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    invoke-virtual {v3, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v0, "app"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/uriaction/a;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/uriaction/q;->I:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/uriaction/q;->Z:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v4, "intentSuccess"

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v0, v3, v4, v6, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return v5

    :cond_5c
    const-string v0, "cannot find target activity"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_61
    .catch Landroid/content/ActivityNotFoundException; {:try_start_7 .. :try_end_61} :catch_68
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_61} :catch_62

    goto :goto_6b

    :catch_62
    const-string v0, "handle intent url fail"

    :goto_64
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6b

    :catch_68
    const-string v0, "activity not exist"

    goto :goto_64

    :goto_6b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/uriaction/a;->Z()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/uriaction/q;->V()Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.uriaction.a.AnonymousClass1 (com.huawei.openalliance.ad.uriaction.a$1)
.class final Lcom/huawei/openalliance/ad/uriaction/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/a$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/a$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

###### Class com.huawei.openalliance.ad.uriaction.a.AnonymousClass2 (com.huawei.openalliance.ad.uriaction.a$2)
.class final Lcom/huawei/openalliance/ad/uriaction/a$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/uriaction/a$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/uriaction/a$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_b
    return-void
.end method

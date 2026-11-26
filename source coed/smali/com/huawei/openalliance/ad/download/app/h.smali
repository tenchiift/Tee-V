###### Class com.huawei.openalliance.ad.download.app.h (com.huawei.openalliance.ad.download.app.h)
.class public Lcom/huawei/openalliance/ad/download/app/h;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AppLauncher"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    if-nez p1, :cond_a

    const-string p0, "AppLauncher"

    const-string p1, "appInfo is empty."

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance p0, Lcom/huawei/openalliance/ad/download/app/h$1;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/h$1;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    new-instance p0, Lcom/huawei/openalliance/ad/download/app/h$2;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/h$2;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;Z)Z
    .registers 15

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "AppLauncher"

    if-eqz p1, :cond_75

    if-nez p2, :cond_d

    goto :goto_75

    :cond_d
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->D()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v5, v6}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_58

    const-string v6, "handClick, openAppIntent fail"

    invoke-static {v4, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_28

    const/4 v6, 0x2

    goto :goto_29

    :cond_28
    const/4 v6, 0x1

    :goto_29
    const-string v8, "intentFail"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p1, p3, v8, v2, v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-static {p1, v5}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_52

    invoke-static {p1, p3, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;)V

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/download/app/h;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    if-eqz p5, :cond_51

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "app"

    move-object v0, p1

    move-object v1, p3

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;)V

    :cond_51
    return v7

    :cond_52
    const-string v0, "handClick, openAppMainPage fail"

    :goto_54
    invoke-static {v4, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_58
    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/download/app/h;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    const-string v3, "intentSuccess"

    const/4 v4, 0x0

    invoke-static {p1, p3, v3, v2, v4}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    if-eqz p5, :cond_74

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "app"

    move-object v0, p1

    move-object v1, p3

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILjava/lang/String;)V

    :cond_74
    return v7

    :cond_75
    :goto_75
    const-string v0, "parameters occur error"

    goto :goto_54
.end method

###### Class com.huawei.openalliance.ad.download.app.h.AnonymousClass1 (com.huawei.openalliance.ad.download.app.h$1)
.class final Lcom/huawei/openalliance/ad/download/app/h$1;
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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/h$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/h$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.h.AnonymousClass2 (com.huawei.openalliance.ad.download.app.h$2)
.class final Lcom/huawei/openalliance/ad/download/app/h$2;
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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/h$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/h$2;->Code:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_b
    return-void
.end method

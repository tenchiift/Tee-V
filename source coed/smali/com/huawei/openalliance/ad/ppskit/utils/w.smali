###### Class com.huawei.openalliance.ad.ppskit.utils.w (com.huawei.openalliance.ad.ppskit.utils.w)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/w;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "BrowserUtil"

.field private static final b:Ljava/lang/String; = "com.android.browser"

.field private static final c:Ljava/lang/String; = "com.android.chrome"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p0

    if-eqz p0, :cond_d

    const-string p0, "com.android.browser"

    return-object p0

    :cond_d
    const-string p0, "com.android.chrome"

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    const-string v0, "BrowserUtil"

    if-eqz p0, :cond_68

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_68

    :cond_b
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/cj;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cj;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cj;->a(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const-string v5, "preferred browser:%s"

    invoke-static {v0, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_37

    :goto_33
    invoke-virtual {v2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_42

    :cond_37
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/w;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cj;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_42

    goto :goto_33

    :cond_42
    :goto_42
    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_4b

    const/high16 p1, 0x10000000

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    :cond_4b
    :try_start_4b
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v2, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_53
    .catch Landroid/content/ActivityNotFoundException; {:try_start_4b .. :try_end_53} :catch_5a
    .catch Ljava/lang/Exception; {:try_start_4b .. :try_end_53} :catch_54

    return-void

    :catch_54
    const-string p0, "openUrlByBrowser Exception"

    :goto_56
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    :catch_5a
    const p1, 0x7f13039f

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    const-string p0, "openUrlByBrowser ActivityNotFoundException"

    goto :goto_56

    :goto_67
    return-void

    :cond_68
    :goto_68
    const-string p0, "context or url is null return."

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

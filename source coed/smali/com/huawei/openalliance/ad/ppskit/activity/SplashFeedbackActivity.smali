###### Class com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity (com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;


# static fields
.field private static final a:Ljava/lang/String; = "SplashFeedbackActivity"

.field private static final b:Ljava/lang/String; = "haid_h5_content_server"

.field private static final c:Ljava/lang/String; = "/cch5/pps-jssdk/h5-splashfeedback/index.html"


# instance fields
.field private d:Lcom/huawei/openalliance/ad/ppskit/yk;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;)Lcom/huawei/openalliance/ad/ppskit/yk;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->d:Lcom/huawei/openalliance/ad/ppskit/yk;

    return-object p0
.end method

.method public static synthetic a(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->b(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static b(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, ""

    return-object p0

    :cond_9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-static {v0, v2, v1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "?language="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&script="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&version="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 8

    const-string v0, "SplashFeedbackActivity"

    const-string v1, "initLayout"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0d01a9

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->c()Ljava/lang/String;

    move-result-object v2

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    const-string v5, ""

    const-string v6, ""

    const-string v3, "146"

    const-string v4, ""

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "splash_clickable_type"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bR(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->e:Ljava/lang/String;

    const v1, 0x7f0a13a2

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/yk;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->d:Lcom/huawei/openalliance/ad/ppskit/yk;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->e:Ljava/lang/String;

    invoke-direct {v3, p0, v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;-><init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V

    const-string v0, "_ISplashFeedbackJS"

    invoke-interface {v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/yk;->a(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;

    invoke-direct {v0, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "SplashFeedbackActivity"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "caller_package_name"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_16

    :catchall_b
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "get caller error:"

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_16
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1d

    return-object v0

    :cond_1d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ak;->a()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->a:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->a()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ServerConfig;->c()Ljava/lang/String;

    move-result-object v5

    const-string v6, "h5Server"

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ak;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    const-string v2, "haid_h5_content_server"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "SplashFeedbackActivity"

    if-eqz v2, :cond_42

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v2

    if-eqz v2, :cond_42

    const-string v0, "grs url return null or empty, use local defalut url."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, v1

    :cond_42
    const-string v1, "/cch5/pps-jssdk/h5-splashfeedback/index.html"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->a(Ljava/lang/String;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_6d

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v2, v4

    const-string v1, "url= %s"

    invoke-static {v3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;)Lcom/huawei/openalliance/ad/ppskit/yk;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/yk;->a(Ljava/lang/String;)V

    return-void

    :cond_6d
    const-string v0, "url is null"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$1;->b:Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity.a (com.huawei.openalliance.ad.ppskit.activity.SplashFeedbackActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->b:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public back()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "SplashFeedbackActivity"

    const-string v1, "back"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

    if-eqz v1, :cond_12

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    :cond_12
    return-void
.end method

.method public getSplashFeedbackBtnText()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->c:Ljava/lang/String;

    return-object v0
.end method

.method public isDarkMode()Z
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->s(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method public openLinkInBrowser(Ljava/lang/String;)Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public submit(Ljava/lang/String;I)V
    .registers 14
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const-string v0, "SplashFeedbackActivity"

    const-string v4, "submit:%s %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v5, v0}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->b:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {p2, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v7, "148"

    invoke-virtual/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-ne p2, v3, :cond_e5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    const-string v9, ""

    const-string v10, ""

    const-string v7, "147"

    const-string v8, ""

    invoke-virtual/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    invoke-interface {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_74

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    :cond_74
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->b:I

    if-eq p2, v3, :cond_93

    const/4 v0, 0x4

    if-ne p2, v0, :cond_7c

    goto :goto_93

    :cond_7c
    if-eq p2, v1, :cond_81

    const/4 v0, 0x3

    if-ne p2, v0, :cond_a2

    :cond_81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "twist"

    :goto_8f
    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a2

    :cond_93
    :goto_93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "swipe"

    goto :goto_8f

    :cond_a2
    :goto_a2
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->u(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_e5

    new-instance p2, Landroid/content/Intent;

    const-string v0, "com.huawei.hms.pps.action.PPS_SPLASH_INTERACT_CLOSE_CONFIG_CHANGED"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "splash_interact_close_expiretime"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_dc

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_e5

    :cond_dc
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->a:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->d:Ljava/lang/String;

    const-string v1, "splash_interact_close_config_receive"

    invoke-static {p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_e5
    :goto_e5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SplashFeedbackActivity$a;->back()V

    return-void
.end method

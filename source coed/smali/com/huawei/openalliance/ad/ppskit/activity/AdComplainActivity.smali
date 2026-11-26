###### Class com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity (com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;


# static fields
.field private static final a:Ljava/lang/String; = "AdComplainActivity"

.field private static b:Ljava/lang/String;


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/yk;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;)Lcom/huawei/openalliance/ad/ppskit/yk;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->c:Lcom/huawei/openalliance/ad/ppskit/yk;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->b:Ljava/lang/String;

    return-void
.end method

.method public static a_()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->b:Ljava/lang/String;

    return-object v0
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p1, ""

    return-object p1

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

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "-"

    invoke-static {p1, v0, v2, v1}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a()V
    .registers 7

    const-string v0, "AdComplainActivity"

    const-string v1, "initLayout"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0d01a9

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v1, "complainH5Title"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->d:Ljava/lang/String;

    if-nez v1, :cond_24

    const-string v1, ""

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->d:Ljava/lang/String;

    :cond_24
    const-string v1, "slotid"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "content_id"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "package_name"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "apiVer"

    const/4 v5, 0x2

    invoke-virtual {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v3, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/an;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->a(Ljava/lang/String;)V

    const v0, 0x7f0a13a2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/yk;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->c:Lcom/huawei/openalliance/ad/ppskit/yk;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->c:Lcom/huawei/openalliance/ad/ppskit/yk;

    const-string v2, "complainJSInterface"

    invoke-interface {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/yk;->a(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/t;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ak;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ak;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;

    invoke-direct {v1, p0, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->d:Ljava/lang/String;

    return-object v0
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-eq v0, v1, :cond_e

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BasePureWebActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :cond_e
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;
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

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->b:Ljava/lang/String;

    const-string v2, "complainH5Server"

    invoke-interface {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "AdComplainActivity"

    if-eqz v1, :cond_2d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string v0, "grs url return null or empty, use local defalut url."

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->a:Landroid/content/Context;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/oa;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_2d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_59

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    const-string v5, "fullUrl= %s"

    invoke-static {v3, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v4

    invoke-static {v3, v5, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;)Lcom/huawei/openalliance/ad/ppskit/yk;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/yk;->a(Ljava/lang/String;)V

    return-void

    :cond_59
    const-string v0, "url is empty"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;->c:Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity.a (com.huawei.openalliance.ad.ppskit.activity.AdComplainActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity$a;-><init>()V

    return-void
.end method


# virtual methods
.method public complainAddInfo()Ljava/lang/String;
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->a_()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AdComplainActivity"

    const-string v2, "add info: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/activity/AdComplainActivity;->a_()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

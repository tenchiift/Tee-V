###### Class com.huawei.hms.ads.gc (com.huawei.hms.ads.gc)
.class public Lcom/huawei/hms/ads/gc;
.super Lcom/huawei/hms/ads/gh;


# static fields
.field private static final C:I = 0x1

.field private static final I:Ljava/lang/String; = "AppInstalledNotification"


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private S:I

.field private Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/gh;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/hms/ads/gc;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_18

    iget-object p1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz p1, :cond_18

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method private Code(Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->F()Z

    move-result v0

    if-eqz v0, :cond_3f

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "type"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "appInfo"

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string p1, "downloadSource"

    iget v1, p0, Lcom/huawei/hms/ads/gc;->S:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "contentRecord"

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/gc;->Code()I

    move-result p1

    iget-object v1, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    const/high16 v2, 0xc000000

    invoke-static {v1, p1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1

    :cond_3f
    const/4 p1, 0x0

    return-object p1
.end method

.method private D()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->n()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    return v1

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method private F()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method private V(Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->F()Z

    move-result v0

    if-eqz v0, :cond_3a

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    const-class v2, Lcom/huawei/openalliance/ad/activity/PPSNotificationActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "type"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "appInfo"

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string p1, "downloadSource"

    iget v1, p0, Lcom/huawei/hms/ads/gc;->S:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "contentRecord"

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/gc;->Code()I

    move-result p1

    iget-object v1, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    const/high16 v2, 0xc000000

    invoke-static {v1, p1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1

    :cond_3a
    const/4 p1, 0x0

    return-object p1
.end method

.method private V(Landroid/app/Notification$Builder;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->F()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageItemInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2b

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    :cond_2b
    return-void
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    const-string v0, "AppInstalledNotification"

    return-object v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public Code()I
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->F()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0

    :cond_11
    const/4 v0, 0x1

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/gc;->S:I

    return-void
.end method

.method public Code(Landroid/app/Notification$Builder;)V
    .registers 3

    if-eqz p1, :cond_14

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->F()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/gc;->V(Landroid/app/Notification$Builder;)V

    const-string v0, "com.huawei.ads.notification.action.DELETE"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/gc;->Code(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    :cond_14
    return-void
.end method

.method public I()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/gc;->D()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2c

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/gj;->Code(Ljava/lang/String;)V

    invoke-super {p0}, Lcom/huawei/hms/ads/gh;->I()V

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->d(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/huawei/hms/ads/gh;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/gc;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/gg;->I(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public S()Landroid/app/PendingIntent;
    .registers 2

    const-string v0, "com.huawei.ads.notification.action.CLICK"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/gc;->V(Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/gc;->S:I

    return v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/gc;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, ""

    return-object v0
.end method

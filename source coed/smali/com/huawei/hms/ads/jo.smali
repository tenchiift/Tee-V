###### Class com.huawei.hms.ads.jo (com.huawei.hms.ads.jo)
.class public Lcom/huawei/hms/ads/jo;
.super Ljava/lang/Object;


# static fields
.field private static final B:I = 0x1

.field private static final C:I = 0x68e7fb4

.field private static final Code:Ljava/lang/String; = "HwCustomTabsHelper"

.field private static final D:Ljava/lang/String; = "com.huawei.browser.cct_page_can_go_back"

.field private static final F:Ljava/lang/String; = "com.huawei.browser.cct_only_show_title"

.field private static final I:Ljava/lang/String; = "com.android.browser"

.field private static final L:Ljava/lang/String; = "com.huawei.browser.cct_horizontal_menu_items"

.field private static final S:I = 0x68e97ec

.field private static final V:Ljava/lang/String; = "com.huawei.browser"

.field private static final Z:Ljava/lang/String; = "cct_extension_version"

.field private static final a:Ljava/lang/String; = "com.huawei.browser.cct_vertical_menu_items"

.field private static final b:Ljava/lang/String; = "com.huawei.browser.cct_auto_refresh"

.field private static final c:Ljava/lang/String; = "com.huawei.browser.cct_emui_style"

.field private static final d:Ljava/lang/String; = "com.huawei.browser.cct_enable_pps"

.field private static final e:Ljava/lang/String; = "com.huawei.browser.cct_show_open_in_browser_menu"

.field private static final f:Ljava/lang/String; = "com.huawei.browser.cct_copy_link"

.field private static final g:Ljava/lang/String; = "com.huawei.browser.cct_tranlate_disable"

.field private static final h:Lcom/huawei/hms/ads/jo;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/hms/ads/jo;

    invoke-direct {v0}, Lcom/huawei/hms/ads/jo;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/jo;->h:Lcom/huawei/hms/ads/jo;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static B(Landroid/content/Context;)Z
    .registers 6

    const-string v0, "isSupportAndroidCustomizedCustom: "

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    const v3, 0x68e97ec

    const-string v4, "com.android.browser"

    invoke-static {p0, v4, v3}, Lcom/huawei/hms/ads/jo;->Code(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result p0

    const-string v3, "HwCustomTabsHelper"

    if-nez p0, :cond_1d

    const-string p0, "isSupportAndroidCustomizedCustom current browser no support"

    invoke-static {v3, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_1d
    const/16 p0, 0x80

    :try_start_1f
    invoke-virtual {v1, v4, p0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-eqz p0, :cond_4a

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_30

    const-string v1, "cct_extension_version"

    invoke-virtual {p0, v1, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    goto :goto_31

    :cond_30
    const/4 p0, 0x0

    :goto_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1f .. :try_end_40} :catch_45

    const/4 v0, 0x1

    if-lt p0, v0, :cond_44

    return v0

    :cond_44
    return v2

    :catch_45
    const-string p0, "getApplicationInfo failed due to name not found"

    invoke-static {v3, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4a
    return v2
.end method

.method public static declared-synchronized Code()Lcom/huawei/hms/ads/jo;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/jo;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/jo;->h:Lcom/huawei/hms/ads/jo;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private Code(Landroid/app/Activity;Z)Ls/e;
    .registers 7

    new-instance v0, Ls/e$e;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/jo;->V()Ls/i;

    move-result-object v1

    invoke-direct {v0, v1}, Ls/e$e;-><init>(Ls/i;)V

    invoke-virtual {v0}, Ls/e$e;->a()Ls/e;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v2, Lcom/huawei/hms/ads/base/R$drawable;->hiad_hm_close_btn:I

    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v2, v0, Ls/e$e;->a:Landroid/content/Intent;

    const-string v3, "android.support.customtabs.extra.CLOSE_BUTTON_ICON"

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ls/e$e;->b(I)V

    iget-object v0, v1, Ls/e;->a:Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_only_show_title"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_page_can_go_back"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_auto_refresh"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_emui_style"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_show_open_in_browser_menu"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "com.huawei.browser.cct_enable_pps"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "com.huawei.browser.cct_copy_link"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "com.huawei.browser.cct_tranlate_disable"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    sget-object v2, Lcom/huawei/hms/ads/jp;->Z:Lcom/huawei/hms/ads/jp;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/jp;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "com.huawei.browser.cct_vertical_menu_items"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    const-string p2, "com.huawei.browser.cct_horizontal_menu_items"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    return-object v1
.end method

.method public static Code(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/huawei/hms/ads/jo;->I(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {p0}, Lcom/huawei/hms/ads/jo;->Z(Landroid/content/Context;)Z

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_11

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    return v0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0

    :catchall_11
    const-string p0, "HwCustomTabsHelper"

    const-string v1, "not support customTab"

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private static Code(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 7

    const-string v0, "HwCustomTabsHelper"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return v2

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    if-nez p0, :cond_11

    return v2

    :cond_11
    const/16 v1, 0x4000

    const/4 v3, 0x1

    :try_start_14
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1f

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_14 .. :try_end_1c} :catch_36
    .catchall {:try_start_14 .. :try_end_1c} :catchall_1d

    goto :goto_20

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    const/4 p0, 0x0

    :goto_20
    if-lt p0, p2, :cond_23

    return v3

    :cond_23
    return v2

    :goto_24
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "getTargetApkInfo ex: %s"

    invoke-static {v0, p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3b

    :catch_36
    const-string p0, "getTargetApkInfo failed due to name not found"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3b
    return v2
.end method

.method private static I(Landroid/content/Context;)Z
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v1, "com.huawei.browser"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Ls/d;->a(Landroid/content/Context;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v0

    const v3, 0x68e7fb4

    invoke-static {p0, v1, v3}, Lcom/huawei/hms/ads/jo;->Code(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    if-eqz p0, :cond_21

    return v2

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private static V(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_7

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_7
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_16

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/hms/ads/jo;->V(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0

    :cond_16
    const/4 p0, 0x0

    return-object p0
.end method

.method private static Z(Landroid/content/Context;)Z
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const-string v1, "com.android.browser"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Ls/d;->a(Landroid/content/Context;Ljava/util/List;Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/hms/ads/jo;->B(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    if-eqz p0, :cond_1e

    return v2

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public Code(Landroid/content/Context;Landroid/net/Uri;Z)V
    .registers 7

    const-string v0, "openCustomTab begin"

    const-string v1, "HwCustomTabsHelper"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/jo;->V(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jo;->I(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0, p1, p3}, Lcom/huawei/hms/ads/jo;->Code(Landroid/app/Activity;Z)Ls/e;

    move-result-object p3

    iget-object v2, p3, Ls/e;->a:Landroid/content/Intent;

    iget-object p3, p3, Ls/e;->a:Landroid/content/Intent;

    if-eqz v0, :cond_1c

    const-string v0, "com.huawei.browser"

    goto :goto_1e

    :cond_1c
    const-string v0, "com.android.browser"

    :goto_1e
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p3, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    if-eqz p3, :cond_2b

    :try_start_26
    sget-object p2, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {p3, p2}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    :cond_2b
    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_26 .. :try_end_2f} :catch_30

    return-void

    :catch_30
    const-string p1, "openCustomTab ActivityNotFoundException"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public V()Ls/i;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

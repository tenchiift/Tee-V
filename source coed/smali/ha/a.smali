###### Class ha.a (ha.a)
.class public final Lha/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Landroid/widget/Toolbar;

.field public final synthetic c:Lcom/huawei/opendevice/open/BaseSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/BaseSettingActivity;Landroid/view/View;Landroid/widget/Toolbar;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/a;->c:Lcom/huawei/opendevice/open/BaseSettingActivity;

    iput-object p2, p0, Lha/a;->a:Landroid/view/View;

    iput-object p3, p0, Lha/a;->b:Landroid/widget/Toolbar;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lha/a;->c:Lcom/huawei/opendevice/open/BaseSettingActivity;

    :try_start_2
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x10102eb

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :cond_24

    iget v1, v1, Landroid/util/TypedValue;->data:I

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v0

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    iget-object v1, p0, Lha/a;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lez v0, :cond_36

    iget-object v1, p0, Lha/a;->b:Landroid/widget/Toolbar;

    invoke-virtual {v1, v0}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_36
    .catchall {:try_start_2 .. :try_end_36} :catchall_37

    :cond_36
    return-void

    :catchall_37
    const-string v0, "BaseSettingActivity"

    const-string v1, "set toolBar min height error."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

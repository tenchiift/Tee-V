###### Class com.huawei.opendevice.open.BaseSettingActivity (com.huawei.opendevice.open.BaseSettingActivity)
.class public Lcom/huawei/opendevice/open/BaseSettingActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;


# instance fields
.field public X:Z

.field public Y:Z

.field public Z:Z

.field public a0:Z

.field public b0:Lcom/huawei/openalliance/ad/ppskit/td;

.field public c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Y:Z

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->a0:Z

    return-void
.end method


# virtual methods
.method public final Q()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    const-string v1, "com.huawei.uikit.phone.hwadvancedcardview.widget.HwAdvancedCardView"

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    :cond_c
    :try_start_c
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v2, Lga/b;->hwlistdrawable_round_rectangle_card_bg:I

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_17

    const/4 v0, 0x1

    return v0

    :catchall_17
    return v1
.end method

.method public final R()V
    .registers 4

    const-string v0, "BaseSettingActivity"

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1c

    const-string v2, "hideNavigationBar"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v2

    or-int/lit16 v2, v2, 0x1002

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_1d

    :cond_1c
    return-void

    :catchall_1d
    const-string v1, "hideNavigation error "

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a()V
    .registers 1

    return-void
.end method

.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 5

    const-string v0, "attachBaseContext"

    const-string v1, "BaseSettingActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-virtual {p1, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    const-string p1, "reset fontScale to 1.0"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    const-string v0, "BaseSettingActivity"

    return-object v0
.end method

.method public final finish()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    if-nez v0, :cond_e

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    :cond_e
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(I)V

    return-void
.end method

.method public final finishAndRemoveTask()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    if-nez v0, :cond_e

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    :cond_e
    iget-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(I)V

    return-void
.end method

.method public final g()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-nez v0, :cond_10

    :cond_a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_21

    :cond_10
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const v0, 0x7f140190

    goto :goto_1d

    :cond_1a
    const v0, 0x7f14018f

    :goto_1d
    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    return-void

    :cond_21
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->d(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_38

    const-string v0, "androidhwext:style/Theme.Emui.WithActionBar"

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_4d

    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    return-void

    :cond_38
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string v0, "androidhnext:style/Theme.Magic.WithActionBar"

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0, v1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_4d

    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    :cond_4d
    return-void

    :cond_4e
    const v0, 0x7f14018d

    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    return-void
.end method

.method public h()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final j()V
    .registers 5

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_6b

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d001d

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setElevation(F)V

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;)V

    :try_start_25
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/widget/Toolbar;

    if-eqz v2, :cond_45

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0600f3

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_45
    new-instance v0, Lha/a;

    invoke-direct {v0, p0, v1, v2}, Lha/a;-><init>(Lcom/huawei/opendevice/open/BaseSettingActivity;Landroid/view/View;Landroid/widget/Toolbar;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_4d
    .catchall {:try_start_25 .. :try_end_4d} :catchall_4e

    goto :goto_55

    :catchall_4e
    const-string v0, "BaseSettingActivity"

    const-string v1, "setCustomToolBar error."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_55
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->h()I

    move-result v0

    if-eqz v0, :cond_6b

    const v0, 0x7f0a0605

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->h()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public final l()Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_20

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-nez v0, :cond_20

    const/4 v0, 0x1

    return v0

    :cond_20
    const/4 v0, 0x0

    return v0
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 4

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    const/16 v1, 0x400

    if-ne p1, v0, :cond_12

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    return-void

    :cond_12
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    :cond_1c
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->c0:Lcom/huawei/openalliance/ad/ppskit/utils/ci;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ci;->a(I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "is oobe: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseSettingActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_40

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-nez v0, :cond_40

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_40
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x3

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Y:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_65

    new-instance p1, Ld7/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xs;->a(Lcom/huawei/openalliance/ad/ppskit/utils/be;)V

    :cond_65
    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-eqz p1, :cond_6c

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->R()V

    :cond_6c
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/td;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/td;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->b0:Lcom/huawei/openalliance/ad/ppskit/td;

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->i()Z

    move-result p1

    if-eqz p1, :cond_7c

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->j()V

    :cond_7c
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->l()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->a0:Z

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_e

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    :cond_e
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onResume()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "is oobe onResume: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BaseSettingActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->R()V

    :cond_1f
    return-void
.end method

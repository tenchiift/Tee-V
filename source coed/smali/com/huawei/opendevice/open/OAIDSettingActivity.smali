###### Class com.huawei.opendevice.open.OAIDSettingActivity (com.huawei.opendevice.open.OAIDSettingActivity)
.class public Lcom/huawei/opendevice/open/OAIDSettingActivity;
.super Lcom/huawei/opendevice/open/BaseSettingActivity;


# static fields
.field public static final synthetic t0:I


# instance fields
.field public d0:Landroid/widget/Switch;

.field public e0:Z

.field public f0:Lcom/huawei/openalliance/ad/ppskit/zs;

.field public g0:Landroid/widget/TextView;

.field public h0:Landroid/widget/TextView;

.field public i0:Landroid/view/View;

.field public j0:Landroid/widget/TextView;

.field public k0:Landroid/view/View;

.field public l0:Landroid/view/View;

.field public m0:Landroid/view/View;

.field public n0:Landroid/view/View;

.field public o0:Landroid/widget/TextView;

.field public p0:Z

.field public q0:Z

.field public r0:Z

.field public final s0:Lcom/huawei/opendevice/open/OAIDSettingActivity$a;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->e0:Z

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->g0:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->h0:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i0:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->j0:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->k0:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->l0:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->m0:Landroid/view/View;

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->p0:Z

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->r0:Z

    new-instance v0, Lcom/huawei/opendevice/open/OAIDSettingActivity$a;

    invoke-direct {v0, p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity$a;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->s0:Lcom/huawei/opendevice/open/OAIDSettingActivity$a;

    return-void
.end method

.method public static T(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "layoutInDisplayCutoutMode"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    return-void

    :catchall_1e
    const-string p0, "OAIDSettingActivity"

    const-string v0, "setLayoutMode error"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final S(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    if-eqz v0, :cond_2d

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->a0:Z

    if-nez v1, :cond_9

    goto :goto_2d

    :cond_9
    invoke-virtual {v0}, Landroid/widget/Switch;->getTrackDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_10

    goto :goto_2d

    :cond_10
    if-nez p1, :cond_29

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result p1

    if-eqz p1, :cond_1c

    const p1, 0x7f06011e

    goto :goto_1f

    :cond_1c
    const p1, 0x7f06011d

    :goto_1f
    invoke-virtual {p0, p1}, Landroid/app/Activity;->getColor(I)I

    move-result p1

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void

    :cond_29
    const p1, 0x7f060095

    goto :goto_1f

    :cond_2d
    :goto_2d
    return-void
.end method

.method public final U()V
    .registers 18

    move-object/from16 v0, p0

    const-string v1, "getResources NotFoundException"

    const-string v2, "HwChinese-medium"

    const-string v3, "%1$s"

    const-string v4, "OAIDSettingActivity"

    invoke-virtual {v0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v6

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v7

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v8

    if-eqz v8, :cond_1f

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->j()V

    :cond_1f
    const/4 v8, 0x1

    const v9, 0x7f1303bd

    const v10, 0x7f1303de

    const v11, 0x7f1303bc

    if-eqz v5, :cond_43

    invoke-virtual {v5, v8}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    iget-boolean v12, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->p0:Z

    if-nez v12, :cond_3f

    if-nez v7, :cond_35

    goto :goto_3f

    :cond_35
    if-eqz v6, :cond_3b

    invoke-virtual {v5, v11}, Landroid/app/ActionBar;->setTitle(I)V

    goto :goto_57

    :cond_3b
    invoke-virtual {v5, v10}, Landroid/app/ActionBar;->setTitle(I)V

    goto :goto_57

    :cond_3f
    :goto_3f
    invoke-virtual {v5, v9}, Landroid/app/ActionBar;->setTitle(I)V

    goto :goto_57

    :cond_43
    iget-boolean v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->p0:Z

    if-nez v5, :cond_54

    if-nez v7, :cond_4a

    goto :goto_54

    :cond_4a
    if-eqz v6, :cond_50

    invoke-virtual {v0, v11}, Landroid/app/Activity;->setTitle(I)V

    goto :goto_57

    :cond_50
    invoke-virtual {v0, v10}, Landroid/app/Activity;->setTitle(I)V

    goto :goto_57

    :cond_54
    :goto_54
    invoke-virtual {v0, v9}, Landroid/app/Activity;->setTitle(I)V

    :goto_57
    const v5, 0x7f0a0dcb

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    const v7, 0x7f0a0dc1

    invoke-virtual {v0, v7}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    if-eqz v6, :cond_71

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v6

    if-eqz v6, :cond_77

    :cond_71
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_81

    :cond_77
    const v6, 0x7f08030c

    :goto_7a
    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v7, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_90

    :cond_81
    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v6

    if-eqz v6, :cond_8c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->i()I

    move-result v6

    goto :goto_7a

    :cond_8c
    const v6, 0x7f0803a8

    goto :goto_7a

    :goto_90
    const v5, 0x7f0a0db3

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->o0:Landroid/widget/TextView;

    const v5, 0x7f1303b4

    invoke-virtual {v0, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_b5

    iget-object v6, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->o0:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_b5
    const v5, 0x7f0a0dbf

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Switch;

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    iget-boolean v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    if-eqz v5, :cond_ca

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_e0

    :cond_ca
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_e0

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0801f8

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_e0
    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/zs;

    new-instance v6, Lha/f;

    invoke-direct {v6, v0}, Lha/f;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    invoke-direct {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/zs;-><init>(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->f0:Lcom/huawei/openalliance/ad/ppskit/zs;

    iget-object v6, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v6, v5}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-boolean v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    const/4 v6, 0x0

    if-nez v5, :cond_fa

    iget-boolean v5, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-nez v5, :cond_100

    :cond_fa
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_106

    :cond_100
    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v5, v6}, Landroid/view/View;->setClickable(Z)V

    goto :goto_121

    :cond_106
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v5

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Lcom/huawei/openalliance/ad/ppskit/kl;->aX(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "1"

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iget-object v7, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v7, v5}, Landroid/widget/Switch;->setChecked(Z)V

    :goto_121
    const v5, 0x7f0a0dc0

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->g0:Landroid/widget/TextView;

    const v5, 0x7f0a0dbe

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->h0:Landroid/widget/TextView;

    const v5, 0x7f0a0dc7

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i0:Landroid/view/View;

    iget-object v7, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->s0:Lcom/huawei/opendevice/open/OAIDSettingActivity$a;

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v5, 0x7f0a0dc8

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->j0:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->g0:Landroid/widget/TextView;

    const v9, 0x7f1303ca

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(I)V

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->j0:Landroid/widget/TextView;

    const v9, 0x7f1303c5

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setText(I)V

    const v5, 0x7f0a0dc3

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->n0:Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-boolean v5, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-nez v5, :cond_1a6

    const v5, 0x7f0a0db9

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->k0:Landroid/view/View;

    const v5, 0x7f0a0dba

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->l0:Landroid/view/View;

    const v5, 0x7f0a0db8

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->m0:Landroid/view/View;

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i0:Landroid/view/View;

    const/16 v7, 0x8

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->n0:Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->k0:Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->l0:Landroid/view/View;

    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->m0:Landroid/view/View;

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_1a6
    const v7, 0x7f0600ec

    const/16 v9, 0x21

    :try_start_1ab
    iget-boolean v10, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v10, :cond_221

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v10

    if-eqz v10, :cond_1b9

    const v10, 0x7f0600ec

    goto :goto_1bc

    :cond_1b9
    const v10, 0x7f060095

    :goto_1bc
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    const v11, 0x7f1303be

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    const v13, 0x7f1303cb

    invoke-virtual {v0, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Landroid/text/SpannableString;

    new-array v15, v8, [Ljava/lang/Object;

    aput-object v13, v15, v6

    invoke-virtual {v0, v11, v15}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v14, v11}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    if-ltz v12, :cond_211

    new-instance v11, Lha/n;

    invoke-direct {v11, v0}, Lha/n;-><init>(Lcom/huawei/opendevice/open/BaseSettingActivity;)V

    const-class v15, Lcom/huawei/opendevice/open/AboutOaidActivity;

    iput-object v15, v11, Lha/n;->b:Ljava/lang/Class;

    new-instance v15, Landroid/text/style/TypefaceSpan;

    invoke-direct {v15, v2}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v16

    add-int v5, v12, v16

    invoke-virtual {v14, v15, v12, v5, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v12

    invoke-virtual {v14, v11, v12, v5, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v5, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v11, v12

    invoke-virtual {v14, v5, v12, v11, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_211
    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v5, Lha/p;

    invoke-direct {v5, v10, v10}, Lha/p;-><init>(II)V

    iget-object v10, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    goto :goto_231

    :cond_221
    iget-object v5, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->h0:Landroid/widget/TextView;

    const v10, 0x7f1303c7

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_22d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1ab .. :try_end_22d} :catch_22e

    goto :goto_231

    :catch_22e
    invoke-static {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_231
    const v5, 0x7f0a0dc6

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    :try_start_23d
    invoke-virtual {v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v10

    if-eqz v10, :cond_244

    goto :goto_247

    :cond_244
    const v7, 0x7f060095

    :goto_247
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    const v10, 0x7f1303b3

    invoke-virtual {v0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v11

    invoke-interface {v11}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v11

    if-eqz v11, :cond_27e

    const v11, 0x7f1303d7

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const-string v12, "privacy and isChina"

    invoke-static {v4, v12}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Landroid/text/SpannableString;

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v10, v8, v6

    invoke-virtual {v0, v11, v8}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v6}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_29b

    :cond_27e
    const v11, 0x7f1303d9

    invoke-virtual {v0, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const-string v12, "privacy and isOverSea"

    invoke-static {v4, v12}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v12, Landroid/text/SpannableString;

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v10, v8, v6

    invoke-virtual {v0, v11, v8}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v12, v6}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :goto_29b
    if-ltz v3, :cond_2c8

    new-instance v6, Lha/n;

    invoke-direct {v6, v0}, Lha/n;-><init>(Lcom/huawei/opendevice/open/BaseSettingActivity;)V

    const-class v8, Lcom/huawei/opendevice/open/SimplePrivacyActivity;

    iput-object v8, v6, Lha/n;->b:Ljava/lang/Class;

    new-instance v8, Landroid/text/style/TypefaceSpan;

    invoke-direct {v8, v2}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v12, v8, v3, v2, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v12, v6, v3, v2, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v3

    invoke-virtual {v12, v2, v3, v6, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_2c8
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lha/p;

    invoke-direct {v2, v7, v7}, Lha/p;-><init>(II)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
    :try_end_2d3
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_23d .. :try_end_2d3} :catch_2d4

    goto :goto_2d7

    :catch_2d4
    invoke-static {v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2d7
    const-string v1, "38"

    const-string v2, "open_oaid_setting"

    invoke-virtual {v0, v1, v2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final V()Z
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->r0:Z

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "is show ad info: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "OAIDSettingActivity"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final a()V
    .registers 5

    const-string v0, "initLayout"

    const-string v1, "OAIDSettingActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_25

    const v0, 0x7f0d0179

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->e()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "hosVersionName: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2b

    :cond_25
    const v0, 0x7f0d0178

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    :goto_2b
    const v0, 0x7f0a0bb0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    const-string v1, "OAIDSettingActivity"

    if-eqz v0, :cond_c

    const-string p1, "reportEvent is oobe, return"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v0, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    goto :goto_19

    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :goto_19
    const-string v2, "3.4.66.300"

    new-instance v3, Lcom/huawei/opendevice/open/OAIDSettingActivity$d;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object p1, v3, Lcom/huawei/opendevice/open/OAIDSettingActivity$d;->a:Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-string v5, "oaidSettingException"

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    :try_start_2b
    const-string v7, "content"

    invoke-virtual {v6, v7, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "exception_id"

    invoke-virtual {v6, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "sdk_version"

    invoke-virtual {v6, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "package_name"

    invoke-virtual {v6, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p1

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v5, p2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_4a
    .catch Lorg/json/JSONException; {:try_start_2b .. :try_end_4a} :catch_4b

    return-void

    :catch_4b
    const-string p1, "reportAnalysisEvent JSONException"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/lb;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;-><init>()V

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(I)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/String;)V

    invoke-virtual {v3, v5, p2}, Lcom/huawei/opendevice/open/OAIDSettingActivity$d;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    return-void
.end method

.method public final h()I
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->p0:Z

    if-nez v0, :cond_1f

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_1f

    :cond_b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_1b

    const v0, 0x7f1303de

    return v0

    :cond_1b
    const v0, 0x7f1303bc

    return v0

    :cond_1f
    :goto_1f
    const v0, 0x7f1303bd

    return v0
.end method

.method public final i()Z
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->Q()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->n()Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->g()V

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseSettingActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->a()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->r0:Z

    iget-boolean p1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->r0:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object v0, v2, p1

    const/4 v0, 0x2

    aput-object v1, v2, v0

    const-string v0, "OAIDSettingActivity"

    const-string v1, "onCreate, isInHms: %s, isInnerDevice: %s, isChina: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-nez v1, :cond_52

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    if-eqz v1, :cond_52

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_52

    const-string p1, "hwpps://oaid_setting"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;Ljava/lang/String;)Z

    :goto_4e
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->finish()V

    return-void

    :cond_52
    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-nez v1, :cond_5e

    iget-boolean v2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->r0:Z

    if-nez v2, :cond_5e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d(Landroid/content/Context;)Z

    goto :goto_4e

    :cond_5e
    if-eqz v1, :cond_7e

    :try_start_60
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "oaid_setting_from_hms"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->p0:Z

    const-string v2, "getIntent, from hms entrance: %s"

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v1, p1, v3

    invoke-static {v0, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_7e

    :catchall_7a
    move-exception p1

    goto :goto_90

    :catch_7c
    move-exception p1

    goto :goto_96

    :cond_7e
    :goto_7e
    invoke-static {p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->T(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    new-instance p1, Lha/j;

    invoke-direct {p1, p0}, Lha/j;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->b(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->U()V
    :try_end_8f
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_8f} :catch_7c
    .catchall {:try_start_60 .. :try_end_8f} :catchall_7a

    return-void

    :goto_90
    const-string v1, "onCreate ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_9b

    :goto_96
    const-string v1, "onCreate "

    invoke-static {p1, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_9b
    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_e

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    :cond_e
    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseSettingActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public final onResume()V
    .registers 6

    invoke-super {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->onResume()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/b;->a(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0801f8

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-boolean v2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->e0:Z

    :cond_23
    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    return-void

    :cond_2e
    iget-boolean v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->q0:Z

    if-eqz v0, :cond_58

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->C(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4e

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->e0:Z

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0801f9

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-boolean v1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->e0:Z

    :cond_4e
    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->f0:Lcom/huawei/openalliance/ad/ppskit/zs;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/zs;->a(Z)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v0, v2}, Landroid/view/View;->setClickable(Z)V

    :cond_58
    new-instance v0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;

    invoke-direct {v0, p0}, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDSettingActivity.a (com.huawei.opendevice.open.OAIDSettingActivity$a)
.class public final Lcom/huawei/opendevice/open/OAIDSettingActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$a;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    const-string v0, "OAIDSettingActivity"

    const-string v1, "onclick"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0dc7

    iget-object v2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$a;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    if-ne v0, v1, :cond_5c

    sget p1, Lcom/huawei/opendevice/open/OAIDSettingActivity;->t0:I

    const p1, 0x7f1303ba

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f1303b9

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1303b6

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lha/g;

    invoke-direct {v1, v2}, Lha/g;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1303b5

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/opendevice/open/OAIDSettingActivity$c;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    return-void

    :cond_5c
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a0dc3

    if-ne p1, v0, :cond_6f

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    invoke-direct {p1, v2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_6f
    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDSettingActivity.b (com.huawei.opendevice.open.OAIDSettingActivity$b)
.class public final Lcom/huawei/opendevice/open/OAIDSettingActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    iget-boolean v1, v0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v1, :cond_89

    sget v1, Lha/q;->a:I

    const-string v1, "OaidAccessUtil"

    const-string v2, "isLimitTrackingForShow "

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->l(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-static {v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->getInstance(Landroid/content/Context;)Lcom/huawei/opendevice/open/PpsOaidManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/opendevice/open/PpsOaidManager;->isLimitTrackingForShow()Z

    move-result v0

    goto/16 :goto_9f

    :cond_1c
    const/4 v3, 0x0

    :try_start_1d
    const-string v4, "/oaid_show_state"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v4

    if-nez v4, :cond_35

    const-string v0, "provider uri invalid."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    goto/16 :goto_9f

    :catchall_31
    move-exception v0

    goto :goto_83

    :catch_33
    move-exception v0

    goto :goto_67

    :cond_35
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_61

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_61

    const-string v0, "limit_track"

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_5d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_5d} :catch_79
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_5d} :catch_33
    .catchall {:try_start_1d .. :try_end_5d} :catchall_31

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    goto :goto_9f

    :cond_61
    if-eqz v3, :cond_81

    :goto_63
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    goto :goto_81

    :goto_67
    :try_start_67
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_81

    goto :goto_63

    :catch_79
    const-string v0, "isLimitTrackingForShow IllegalArgumentException"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7e
    .catchall {:try_start_67 .. :try_end_7e} :catchall_31

    if-eqz v3, :cond_81

    goto :goto_63

    :cond_81
    :goto_81
    const/4 v0, 0x0

    goto :goto_9f

    :goto_83
    if-eqz v3, :cond_88

    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    :cond_88
    throw v0

    :cond_89
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->aX(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    :goto_9f
    new-instance v1, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;

    invoke-direct {v1, p0, v0}, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;-><init>(Lcom/huawei/opendevice/open/OAIDSettingActivity$b;Z)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDSettingActivity.b.a (com.huawei.opendevice.open.OAIDSettingActivity$b$a)
.class public final Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lcom/huawei/opendevice/open/OAIDSettingActivity$b;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDSettingActivity$b;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;->b:Lcom/huawei/opendevice/open/OAIDSettingActivity$b;

    iput-boolean p2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;->a:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;->b:Lcom/huawei/opendevice/open/OAIDSettingActivity$b;

    iget-object v1, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    sget v2, Lcom/huawei/opendevice/open/OAIDSettingActivity;->t0:I

    iget-boolean v2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b$a;->a:Z

    invoke-virtual {v1, v2}, Lcom/huawei/opendevice/open/OAIDSettingActivity;->S(Z)V

    iget-object v1, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    iget-object v1, v1, Lcom/huawei/opendevice/open/OAIDSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDSettingActivity;

    iget-object v0, v0, Lcom/huawei/opendevice/open/OAIDSettingActivity;->f0:Lcom/huawei/openalliance/ad/ppskit/zs;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/zs;->a(Z)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDSettingActivity.c (com.huawei.opendevice.open.OAIDSettingActivity$c)
.class public final Lcom/huawei/opendevice/open/OAIDSettingActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDSettingActivity.d (com.huawei.opendevice.open.OAIDSettingActivity$d)
.class public final Lcom/huawei/opendevice/open/OAIDSettingActivity$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public a:Ljava/lang/String;


# virtual methods
.method public final a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_1c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Oaid setting event= "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/opendevice/open/OAIDSettingActivity$d;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "OAIDSettingActivity"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    return-void
.end method

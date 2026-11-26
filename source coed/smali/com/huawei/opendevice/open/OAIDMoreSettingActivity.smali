###### Class com.huawei.opendevice.open.OAIDMoreSettingActivity (com.huawei.opendevice.open.OAIDMoreSettingActivity)
.class public Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;
.super Lcom/huawei/opendevice/open/BaseSettingActivity;


# static fields
.field public static final synthetic k0:I


# instance fields
.field public d0:Landroid/widget/Switch;

.field public e0:Lcom/huawei/openalliance/ad/ppskit/zs;

.field public f0:Landroid/widget/TextView;

.field public g0:Landroid/widget/TextView;

.field public h0:Landroid/widget/TextView;

.field public i0:Landroid/view/View;

.field public final j0:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->d0:Landroid/widget/Switch;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->f0:Landroid/widget/TextView;

    new-instance v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;

    invoke-direct {v0, p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;-><init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->j0:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;

    return-void
.end method

.method public static T(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V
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
    const-string p0, "OAIDMoreSettingActivity"

    const-string v0, "setLayoutMode error"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final S(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 11

    const-string v0, "oaidMoreSettingException"

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    const-string v2, "OAIDMoreSettingActivity"

    if-eqz v1, :cond_e

    const-string p1, "reportEvent is oobe, return"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-static {p3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "3.4.66.300"

    new-instance v3, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$c;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object p2, v3, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$c;->a:Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_26
    const-string v6, "content"

    invoke-virtual {v5, v6, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p3, "exception_id"

    invoke-virtual {v5, p3, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "sdk_version"

    invoke-virtual {v5, p2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "package_name"

    invoke-virtual {v5, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p1

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v0, p2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_45
    .catch Lorg/json/JSONException; {:try_start_26 .. :try_end_45} :catch_46

    return-void

    :catch_46
    const-string p1, "reportAnalysisEvent JSONException"

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/lb;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;-><init>()V

    const/4 p3, -0x1

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(I)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/String;)V

    invoke-virtual {v3, v0, p2}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$c;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    return-void
.end method

.method public final U()V
    .registers 15

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const v2, 0x7f1303c3

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setTitle(I)V

    :cond_10
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->e()Z

    move-result v0

    const v2, 0x7f0a0dcc

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    if-eqz v0, :cond_25

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_25
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_32

    :cond_2b
    const v0, 0x7f08030c

    :goto_2e
    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_41

    :cond_32
    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->i()I

    move-result v0

    goto :goto_2e

    :cond_3d
    const v0, 0x7f0803a8

    goto :goto_2e

    :goto_41
    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Y:Z

    const-string v2, "OAIDMoreSettingActivity"

    const v3, 0x7f0a0dcd

    const v4, 0x7f0a0db4

    const v5, 0x7f0a0b87

    const/4 v6, 0x0

    const/16 v7, 0x8

    if-eqz v0, :cond_8e

    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a0b86

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->Q()Z

    move-result v0

    if-eqz v0, :cond_162

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->Z:Z

    if-eqz v0, :cond_162

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_162

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {p0, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v6, v8, v6, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_162

    :cond_8e
    const v0, 0x7f0a0dbb

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_9a

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_9a
    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_a3

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    :cond_a3
    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a0db6

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Switch;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->d0:Landroid/widget/Switch;

    invoke-static {p0}, Lha/q;->f(Landroid/content/Context;)Z

    move-result v0

    const-string v4, "52"

    invoke-virtual {p0, p0, v4, v0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->S(Landroid/content/Context;Ljava/lang/String;Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zs;

    new-instance v4, Lha/e;

    invoke-direct {v4, p0}, Lha/e;-><init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V

    invoke-direct {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/zs;-><init>(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->e0:Lcom/huawei/openalliance/ad/ppskit/zs;

    iget-object v4, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {v4, v0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->l()Z

    move-result v0

    if-eqz v0, :cond_e5

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->d0:Landroid/widget/Switch;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v8, 0x7f0801f9

    invoke-virtual {v4, v8}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_e5
    const v0, 0x7f0a0db5

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->f0:Landroid/widget/TextView;

    :try_start_f0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f0600ec

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    const-string v4, "%1$s"

    const v8, 0x7f1303c1

    invoke-virtual {p0, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const v9, 0x7f1303bb

    invoke-virtual {p0, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Landroid/text/SpannableString;

    new-array v11, v1, [Ljava/lang/Object;

    aput-object v9, v11, v6

    invoke-virtual {p0, v8, v11}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v8}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    if-ltz v4, :cond_14d

    new-instance v8, Lha/n;

    invoke-direct {v8, p0}, Lha/n;-><init>(Lcom/huawei/opendevice/open/BaseSettingActivity;)V

    const-class v11, Lcom/huawei/opendevice/open/OAIDStatisticPrivacyActivity;

    iput-object v11, v8, Lha/n;->b:Ljava/lang/Class;

    new-instance v11, Landroid/text/style/TypefaceSpan;

    const-string v12, "HwChinese-medium"

    invoke-direct {v11, v12}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v12, v4

    const/16 v13, 0x21

    invoke-virtual {v10, v11, v4, v12, v13}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v11, v4

    invoke-virtual {v10, v8, v4, v11, v13}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v8, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v4

    invoke-virtual {v10, v8, v4, v9, v13}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_14d
    iget-object v4, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->f0:Landroid/widget/TextView;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Lha/p;

    invoke-direct {v4, v0, v0}, Lha/p;-><init>(II)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->f0:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
    :try_end_15c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_f0 .. :try_end_15c} :catch_15d

    goto :goto_162

    :catch_15d
    const-string v0, "getResources NotFoundException"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_162
    :goto_162
    const v0, 0x7f0a0dc5

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->g0:Landroid/widget/TextView;

    const v0, 0x7f0a0dc9

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;I)I

    move-result v0

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    iget-object v8, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->g0:Landroid/widget/TextView;

    int-to-double v9, v0

    const-wide v11, 0x3fe5559b3d07c84bL    # 0.6667

    mul-double v11, v11, v9

    double-to-int v0, v11

    sub-int/2addr v0, v4

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    const-wide v11, 0x3fd554c985f06f69L    # 0.3333

    mul-double v9, v9, v11

    double-to-int v4, v9

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    iget-boolean v0, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-eqz v0, :cond_1ac

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    goto :goto_1b1

    :cond_1ac
    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    :goto_1b1
    :try_start_1b1
    invoke-static {p0}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1ba
    .catch Lha/r; {:try_start_1b1 .. :try_end_1ba} :catch_1bb

    goto :goto_1c0

    :catch_1bb
    const-string v0, "getOaid PpsOpenDeviceException"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1c0
    const v0, 0x7f0a0dc2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f1303c4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->i0:Landroid/view/View;

    iget-boolean v1, p0, Lcom/huawei/opendevice/open/BaseSettingActivity;->X:Z

    if-eqz v1, :cond_1ea

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1f4

    invoke-virtual {p0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1f4

    :cond_1ea
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->i0:Landroid/view/View;

    iget-object v1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->j0:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1f4
    :goto_1f4
    return-void
.end method

.method public final a()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->i()Z

    move-result v0

    if-eqz v0, :cond_20

    const v0, 0x7f0d017b

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->e()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "OAIDMoreSettingActivity"

    const-string v2, "hosVersionName: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_26

    :cond_20
    const v0, 0x7f0d017a

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    :goto_26
    const v0, 0x7f0a0bb0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f1303c3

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
    .registers 4

    const-string v0, "OAIDMoreSettingActivity"

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->g()V

    invoke-super {p0, p1}, Lcom/huawei/opendevice/open/BaseSettingActivity;->onCreate(Landroid/os/Bundle;)V

    :try_start_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    invoke-static {p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->T(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V

    invoke-virtual {p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->U()V

    new-instance p1, Lha/d;

    invoke-direct {p1, p0}, Lha/d;-><init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_19} :catch_1c
    .catchall {:try_start_8 .. :try_end_19} :catchall_1a

    return-void

    :catchall_1a
    move-exception p1

    goto :goto_1e

    :catch_1c
    move-exception p1

    goto :goto_24

    :goto_1e
    const-string v1, "onCreate ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_29

    :goto_24
    const-string v1, "onCreate "

    invoke-static {p1, v1, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :goto_29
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
    .registers 3

    invoke-super {p0}, Lcom/huawei/opendevice/open/BaseSettingActivity;->onResume()V

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->e0:Lcom/huawei/openalliance/ad/ppskit/zs;

    if-eqz v0, :cond_13

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/zs;->a(Z)V

    new-instance v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;

    invoke-direct {v0, p0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;-><init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_13
    :try_start_13
    invoke-static {p0}, Lha/q;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->h0:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1c
    .catch Lha/r; {:try_start_13 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    const-string v0, "OAIDMoreSettingActivity"

    const-string v1, "getOaid PpsOpenDeviceException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDMoreSettingActivity.a (com.huawei.opendevice.open.OAIDMoreSettingActivity$a)
.class public final Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a0dcd

    if-ne p1, v0, :cond_15

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/huawei/opendevice/open/PpsAdActivity;

    iget-object v1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$a;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    invoke-direct {p1, v1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V

    :cond_15
    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDMoreSettingActivity.b (com.huawei.opendevice.open.OAIDMoreSettingActivity$b)
.class public final Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    invoke-static {v0}, Lha/q;->f(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;

    invoke-direct {v1, p0, v0}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;-><init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;Z)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDMoreSettingActivity.b.a (com.huawei.opendevice.open.OAIDMoreSettingActivity$b$a)
.class public final Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;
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

.field public final synthetic b:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;->b:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;

    iput-boolean p2, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;->a:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;->b:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;

    iget-object v1, v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    iget-object v1, v1, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->d0:Landroid/widget/Switch;

    iget-boolean v2, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b$a;->a:Z

    invoke-virtual {v1, v2}, Landroid/widget/Switch;->setChecked(Z)V

    iget-object v0, v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$b;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    iget-object v0, v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->e0:Lcom/huawei/openalliance/ad/ppskit/zs;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/zs;->a(Z)V

    return-void
.end method

###### Class com.huawei.opendevice.open.OAIDMoreSettingActivity.c (com.huawei.opendevice.open.OAIDMoreSettingActivity$c)
.class public final Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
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

    if-eq p1, p2, :cond_14

    iget-object p1, p0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity$c;->a:Ljava/lang/String;

    const-string p2, "oaidMoreSettingException-event: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "OAIDMoreSettingActivity"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

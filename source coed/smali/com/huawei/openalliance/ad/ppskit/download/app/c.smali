###### Class com.huawei.openalliance.ad.ppskit.download.app.c (com.huawei.openalliance.ad.ppskit.download.app.c)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/c;
.super Landroid/app/AlertDialog;


# static fields
.field static final a:Ljava/lang/String; = "AppAllowInstallDialog"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

.field private c:Z

.field private d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private f:Landroid/content/Context;

.field private g:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private h:Landroid/os/Handler;

.field private i:Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    if-eqz p2, :cond_14

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    :cond_14
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-void
.end method

.method public static a(IIZ)I
    .registers 8

    const/4 v0, 0x3

    if-le p0, v0, :cond_5

    add-int/lit8 p0, p0, -0x3

    :cond_5
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    const/4 v2, 0x0

    :goto_c
    const/4 v3, 0x2

    if-nez p2, :cond_11

    const/4 v4, 0x2

    goto :goto_12

    :cond_11
    const/4 v4, 0x0

    :goto_12
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v1

    aput-object p2, v3, v0

    const-string p1, "AppAllowInstallDialog"

    const-string p2, "pure mode is %s, install permission is %s"

    invoke-static {p1, p2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    or-int p1, v2, v4

    and-int/2addr p0, p1

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private a()V
    .registers 4

    const v0, 0x7f0a099d

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f13020d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a0999

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a099a

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a099c

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioGroup;

    const v1, 0x7f0a099b

    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c:Z

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;

    invoke-direct {v2, p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Landroid/widget/RadioGroup;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0a0998

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->K()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_77

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->K()Ljava/lang/String;

    move-result-object v1

    goto :goto_84

    :cond_77
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f13020c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_84
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Landroid/content/Context;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->h:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->i:Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->i:Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Z)V

    return-void
.end method

.method private a(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    xor-int/lit8 p1, p1, 0x1

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;Z)V

    :cond_15
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/aw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-object p0
.end method

.method private b()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v1, ""

    if-nez v0, :cond_7

    return-object v1

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->A(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->H()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_22

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->H()Ljava/lang/String;

    move-result-object v2

    goto :goto_42

    :cond_22
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->G()I

    move-result v2

    if-lez v2, :cond_38

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f130211

    :goto_33
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_42

    :cond_38
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f130212

    goto :goto_33

    :goto_42
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->I()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_55

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->I()Ljava/lang/String;

    move-result-object v3

    goto :goto_75

    :cond_55
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->G()I

    move-result v3

    if-lez v3, :cond_6b

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f130213

    :goto_66
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_75

    :cond_6b
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f130214

    goto :goto_66

    :goto_75
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->J()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_88

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->J()Ljava/lang/String;

    move-result-object v4

    goto :goto_a8

    :cond_88
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->G()I

    move-result v4

    if-lez v4, :cond_9e

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f13020f

    :goto_99
    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_a8

    :cond_9e
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f130210

    goto :goto_99

    :goto_a8
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->K(Landroid/content/Context;)I

    move-result v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/di;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    invoke-static {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(IIZ)I

    move-result v0

    const/4 v5, 0x1

    if-eq v0, v5, :cond_ca

    const/4 v3, 0x2

    if-eq v0, v3, :cond_c9

    const/4 v2, 0x3

    if-eq v0, v2, :cond_c8

    return-object v1

    :cond_c8
    return-object v4

    :cond_c9
    return-object v2

    :cond_ca
    return-object v3
.end method

.method private b(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->i:Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;

    if-eqz v0, :cond_a

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->i:Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;

    :cond_a
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c:Z

    return p1
.end method

.method private c()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bP(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    return-object p0
.end method

.method private d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;->b()V

    :cond_7
    return-void
.end method

.method private e()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->h:Landroid/os/Handler;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e()V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Landroid/content/Context;)V

    const-string v0, "AppAllowInstallDialog"

    const-string v1, "dialog is dismissed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_3e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    instance-of v0, v0, Landroid/app/Activity;

    if-nez v0, :cond_1e

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1b

    const/16 v0, 0x7f6

    :goto_17
    invoke-virtual {p1, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_1e

    :cond_1b
    const/16 v0, 0x7d3

    goto :goto_17

    :cond_1e
    :goto_1e
    const v0, 0x7f0600a6

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/16 v0, 0x50

    invoke-virtual {p1, v0}, Landroid/view/Window;->setGravity(I)V

    :cond_31
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setCancelable(Z)V

    const p1, 0x7f0d00a7

    invoke-virtual {p0, p1}, Landroid/app/Dialog;->setContentView(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a()V

    :cond_3e
    return-void
.end method

.method public show()V
    .registers 5

    const-string v0, "show appAllowInstallDialog"

    const-string v1, "AppAllowInstallDialog"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c()Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "don\'t remind again!"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    if-eqz v0, :cond_82

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d()V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Landroid/content/Context;)V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_82

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_82

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_82

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->G()I

    move-result v0

    if-nez v0, :cond_68

    const-string v0, "show toast popUp!"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->f:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v2, "149"

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d()V

    return-void

    :cond_68
    :try_start_68
    const-string v0, "show dialog popUp!"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/AlertDialog;->show()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v3, "150"

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_79} :catch_7a

    return-void

    :catch_7a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d()V

    const-string v0, "error occurs while showing dialog"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_82
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.c$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    const-string v1, "151"

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->dismiss()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.c$2)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/RadioGroup;

.field final synthetic b:Landroid/widget/CheckBox;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/download/app/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Landroid/widget/RadioGroup;Landroid/widget/CheckBox;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->a:Landroid/widget/RadioGroup;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->b:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->a:Landroid/widget/RadioGroup;

    invoke-virtual {p1}, Landroid/widget/RadioGroup;->clearCheck()V

    goto :goto_14

    :cond_f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->b:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :goto_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$2;->c:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z

    move-result v1

    xor-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.download.app.c$3)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    move-result-object p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    const-string v1, "152"

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->d(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;->a()V

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$3;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->dismiss()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.download.app.c$4)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/aw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    const-string v2, "155"

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->c(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/c;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$4;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->dismiss()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.a (com.huawei.openalliance.ad.ppskit.download.app.c$a)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "reason"

.field private static final c:Ljava/lang/String; = "homekey"

.field private static final d:Ljava/lang/String; = "recentapps"


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    const-string p1, "AppAllowInstallDialog"

    :try_start_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4e

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    const-string v0, "reason"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "systemReason:%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4e

    const-string v0, "homekey"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    const-string p2, "closedialog SYSTEM_HOME_KEY"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_38
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/c$a;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/c;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/c;->e(Lcom/huawei/openalliance/ad/ppskit/download/app/c;)V

    return-void

    :catchall_3e
    move-exception p2

    goto :goto_4f

    :cond_40
    const-string v0, "recentapps"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4e

    const-string p2, "closedialog SYSTEM_RECENT_APPS"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4d
    .catchall {:try_start_2 .. :try_end_4d} :catchall_3e

    goto :goto_38

    :cond_4e
    return-void

    :goto_4f
    const-string v0, "onReceive ex: "

    invoke-static {v0, p1, p2}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.c.b (com.huawei.openalliance.ad.ppskit.download.app.c$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/download/app/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

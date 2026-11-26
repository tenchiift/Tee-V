###### Class com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity (com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;


# static fields
.field private static B:Lcom/huawei/openalliance/ad/ppskit/k; = null

.field private static final w:Ljava/lang/String; = "ComplianceActivity"

.field private static final z:I = 0x2


# instance fields
.field private final A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field private C:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Z)V
    .registers 13

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/an;->a()Z

    move-result v0

    const-string v1, "ComplianceActivity"

    if-eqz v0, :cond_e

    const-string p0, "repeat click too fast"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    if-eqz p2, :cond_c3

    if-nez p1, :cond_14

    goto/16 :goto_c3

    :cond_14
    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    :try_start_17
    new-array v4, v3, [I

    invoke-virtual {p1, v4}, Landroid/view/View;->getLocationInWindow([I)V

    const-string v5, "startFeedbackActivity, anchorView.getLocationInWindow [x,y]= %d, %d"

    aget v6, v4, v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aget v7, v4, v0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v6, v8, v2

    aput-object v7, v8, v0

    invoke-static {v1, v5, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v3, v3, [I

    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v5

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;

    invoke-direct {v6, p1, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity$b;-><init>(Landroid/view/View;Landroid/content/Context;[I)V

    invoke-virtual {v5, v6}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    filled-new-array {v3, p1}, [I

    move-result-object p1

    new-instance v3, Landroid/content/Intent;

    const-class v5, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-direct {v3, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "anchor_location"

    invoke-virtual {v3, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-string v4, "anchor_size"

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const/high16 p1, 0x10000

    invoke-virtual {v3, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    instance-of p1, p0, Landroid/app/Activity;

    if-nez p1, :cond_72

    const/high16 p1, 0x10000000

    invoke-virtual {v3, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_72

    :catchall_70
    move-exception p0

    goto :goto_b2

    :cond_72
    :goto_72
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ab()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_80

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aa()Ljava/lang/String;

    move-result-object p1

    :cond_80
    const-string v4, "why_this_ad_url"

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "compliance"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->az()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "show_why_this_Ad"

    invoke-virtual {v3, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "dsa_url"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aC()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v3, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "dsa_switch"

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->aD()Z

    move-result p2

    invoke-virtual {v3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v3, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-static {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_b1
    .catchall {:try_start_17 .. :try_end_b1} :catchall_70

    return-void

    :goto_b2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/Object;

    aput-object p0, p1, v2

    const-string p0, "start Activity error: %s"

    invoke-static {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_c3
    :goto_c3
    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/k;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->B:Lcom/huawei/openalliance/ad/ppskit/k;

    return-void
.end method

.method public static i()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->B:Lcom/huawei/openalliance/ad/ppskit/k;

    return-void
.end method

.method private j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    if-nez v1, :cond_d

    goto :goto_29

    :cond_d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V

    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method public d()I
    .registers 2

    const v0, 0x7f0d00b2

    return v0
.end method

.method public d_()V
    .registers 2

    const v0, 0x7f0a0579

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a0bfe

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->t:Landroid/view/View;

    const v0, 0x7f0a057b

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->u:Landroid/view/View;

    const v0, 0x7f0a1241

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a123f

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p:Landroid/widget/ImageView;

    const v0, 0x7f0a0313

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a0311

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q:Landroid/widget/ImageView;

    return-void
.end method

.method public e()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->h()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->a([I[I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->C:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setShowWhyThisAd(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setAdContentData(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    return-void
.end method

.method public e_()Z
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v1, "why_this_ad_url"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "compliance"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_30

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v5, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdvertiserInfo;

    aput-object v5, v3, v4

    const-class v5, Ljava/util/List;

    invoke-static {v2, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->j(Ljava/util/List;)V

    :cond_30
    const-string v2, "dsa_url"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "dsa_switch"

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    const-string v5, "show_why_this_Ad"

    invoke-virtual {v0, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->C:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->h(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->H(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->A:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->z(Ljava/lang/String;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->e_()Z

    move-result v0

    return v0
.end method

.method public finish()V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->B:Lcom/huawei/openalliance/ad/ppskit/k;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/k;->b()V

    :cond_7
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->j()V

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->B:Lcom/huawei/openalliance/ad/ppskit/k;

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/k;->a()V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yt;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yt;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->finish()V

    return-void
.end method

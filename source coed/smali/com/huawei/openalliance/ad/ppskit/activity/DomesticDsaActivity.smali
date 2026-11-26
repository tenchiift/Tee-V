###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;


# static fields
.field private static final A:F = 6.0f

.field public static final w:Ljava/lang/String; = "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

.field private static final z:Ljava/lang/String; = "DomesticDsaActivity"


# instance fields
.field private B:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;-><init>()V

    return-void
.end method

.method private i()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    if-eqz v1, :cond_21

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/dsa/DomesticDsaView;->setDsaJumpListener(Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;)V

    :cond_21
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
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setViewClickListener(Lcom/huawei/openalliance/ad/ppskit/yt;)V

    :cond_29
    :goto_29
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "DomesticDsaActivity"

    if-nez v0, :cond_46

    if-nez p2, :cond_b

    goto :goto_46

    :cond_b
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "onMessageNotify msgName:%s"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "FeedbackEventReceiver action = %s"

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p2, "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_37

    const-string p2, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_37

    :cond_34
    return-void

    :catchall_35
    move-exception p1

    goto :goto_40

    :cond_37
    :goto_37
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V
    :try_end_3f
    .catchall {:try_start_16 .. :try_end_3f} :catchall_35

    return-void

    :goto_40
    const-string p2, "error: "

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_46
    :goto_46
    const-string p1, "msgName or msgData is empty!"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()I
    .registers 2

    const v0, 0x7f0d0094

    return v0
.end method

.method public d_()V
    .registers 2

    const v0, 0x7f0a06ba

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->s:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a0bfe

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->t:Landroid/view/View;

    const v0, 0x7f0a06bb

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->u:Landroid/view/View;

    const v0, 0x7f0a1244

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->m:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a1242

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->p:Landroid/widget/ImageView;

    const v0, 0x7f0a0316

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->n:Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;

    const v0, 0x7f0a0314

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->q:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->i()V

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->B:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSBaseDialogContentView;->setAdContentData(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    return-void
.end method

.method public e_()Z
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v1, "content_data"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-static {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->B:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->e_()Z

    move-result v0

    return v0
.end method

.method public finish()V
    .registers 3

    const-string v0, "DomesticDsaActivity"

    const-string v1, "finish"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->finish()V

    return-void
.end method

.method public g()V
    .registers 9

    const/high16 v0, 0x42100000    # 36.0f

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->f:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->g:I

    sub-int/2addr v2, v1

    sub-int/2addr v2, v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v5, v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x2

    new-array v7, v6, [Ljava/lang/Object;

    aput-object v3, v7, v4

    const/4 v3, 0x1

    aput-object v5, v7, v3

    const-string v3, "DomesticDsaActivity"

    const-string v5, "mAnchorViewLoc: %s, mAnchorViewSize: %s"

    invoke-static {v3, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->j:[I

    aget v3, v3, v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->k:[I

    aget v4, v5, v4

    add-int/2addr v3, v4

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v3, v4

    div-int/2addr v0, v6

    sub-int/2addr v3, v0

    if-ge v3, v1, :cond_41

    goto :goto_42

    :cond_41
    move v1, v3

    :goto_42
    if-le v1, v2, :cond_45

    goto :goto_46

    :cond_45
    move v2, v1

    :goto_46
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    neg-int v1, v2

    int-to-float v1, v1

    :goto_50
    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    return-void

    :cond_54
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->r:Landroid/widget/ImageView;

    int-to-float v1, v2

    goto :goto_50
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    const-string v0, "DomesticDsaActivity"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/BaseDialogActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->j()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yt;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity$4)
.class Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yt;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.a (com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/dsa/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/DomesticDsaActivity;->finish()V

    return-void
.end method

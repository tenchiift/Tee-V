###### Class com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity (com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;


# static fields
.field private static final a:Ljava/lang/String; = "LandingDetailActivity"

.field private static final b:I = 0x0

.field private static final c:I = 0x18

.field private static final d:F = 0.72f

.field private static final e:F = 0.74f

.field private static final f:F = 1.0f

.field private static final g:F = 0.84f


# instance fields
.field private h:Landroid/widget/RelativeLayout;

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

.field private j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

.field private k:Landroid/widget/ImageView;

.field private l:Lcom/huawei/openalliance/ad/ppskit/aj;

.field private m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private n:Ljava/lang/String;

.field private o:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    return-void
.end method

.method private a(FFZ)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->h:Landroid/widget/RelativeLayout;

    if-nez v0, :cond_5

    goto :goto_d

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    if-nez v0, :cond_e

    :goto_d
    return-void

    :cond_e
    if-eqz p3, :cond_15

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->c(Landroid/content/Context;)I

    move-result p3

    goto :goto_1e

    :cond_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->c(Landroid/content/Context;)I

    move-result p3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;)I

    move-result v1

    add-int/2addr p3, v1

    :goto_1e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->b(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int p1, v1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    int-to-float p1, p3

    mul-float p1, p1, p2

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->h:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;)V
    .registers 3

    const/high16 v0, 0x10000

    :try_start_2
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_e

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_e
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string p0, "LandingDetailActivity"

    const-string v0, "start landing detail Activity error: %s"

    invoke-static {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "LandingDetailActivity"

    const-string v1, "start landing detail activity start."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v1, "content_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "show_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "unique_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->X()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "slotid"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "request_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "apiVer"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "caller_package_name"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "templateId"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;)V

    return-void
.end method

.method private g()V
    .registers 6

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->q(Landroid/content/Context;)I

    move-result v0

    const v1, 0x7f0a015d

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    invoke-virtual {v1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {v1}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr v3, v0

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LandingDetailActivity"

    const-string v2, "setBottomPandding err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private h()V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_cb

    const-string v0, "landing detail activity init intent."

    const-string v1, "LandingDetailActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string v2, "content_id"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "templateId"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "slotid"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v2, "apiVer"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v9

    const-string v2, "show_id"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "caller_package_name"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "request_id"

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_47

    :goto_45
    move-object v5, v3

    goto :goto_4c

    :cond_47
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v3

    goto :goto_45

    :goto_4c
    const-string v3, "unique_id"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->hasExtra(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5a

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->n:Ljava/lang/String;

    :cond_5a
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_73

    const-string v0, "record is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->finish()V

    return-void

    :cond_73
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v3, "updateShowId: %s"

    invoke-static {v1, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    const-wide/32 v0, -0x1b207

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;J)J

    move-result-wide v2

    iget-object v5, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aR()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v9, v5, v7

    if-nez v9, :cond_a5

    cmp-long v5, v0, v2

    if-eqz v5, :cond_a5

    iget-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(J)V

    :cond_a5
    iget-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->n:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_bf

    iget-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_bf

    iget-object v1, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->n:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    iget-object v1, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_bf
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_cc

    iget-object v0, v4, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v10}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    return-void

    :cond_cb
    move-object v4, p0

    :cond_cc
    return-void
.end method

.method private i()V
    .registers 3

    const v0, 0x7f0a0b34

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    const v0, 0x7f0a0b36

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->h:Landroid/widget/RelativeLayout;

    const v0, 0x7f0a0b37

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const v0, 0x7f0a0b35

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->k:Landroid/widget/ImageView;

    const v0, 0x7f0a015b

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_4f

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setContentRecord(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    :cond_4f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->k:Landroid/widget/ImageView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->g()V

    return-void
.end method

.method private j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setAdLandingPageData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebDetailPresenter()Lcom/huawei/openalliance/ad/ppskit/sv;

    move-result-object v0

    if-eqz v0, :cond_13

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;)V

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/String;)V

    return-void
.end method

.method private k()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_c

    const-string v0, "LandingDetailActivity"

    const-string v1, "appDownloadButton is null."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->l:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/d;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/d;-><init>(Landroid/content/Context;)V

    :goto_1f
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    goto :goto_2b

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/c;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/c;-><init>(Landroid/content/Context;)V

    goto :goto_1f

    :goto_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setFixedWidth(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->l()V

    return-void
.end method

.method private l()V
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    const v2, 0x3f3d70a4    # 0.74f

    const v3, 0x3f3851ec    # 0.72f

    if-eqz v0, :cond_1c

    invoke-direct {p0, v3, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->a(FFZ)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070126

    :goto_17
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_44

    :cond_1c
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v0, 0x1

    invoke-direct {p0, v3, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->a(FFZ)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070120

    goto :goto_17

    :cond_34
    const/high16 v0, 0x3f800000    # 1.0f

    const v2, 0x3f570a3d    # 0.84f

    invoke-direct {p0, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->a(FFZ)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07011d

    goto :goto_17

    :goto_44
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v1, :cond_52

    if-lez v0, :cond_52

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setMinWidth(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setMaxWidth(I)V

    :cond_52
    return-void
.end method

.method private m()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_c

    const-string v0, "LandingDetailActivity"

    const-string v1, "configJsInterface content record is null."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const-string v2, "HwPPSAppDetail"

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private p()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const-string v1, "LandingDetailActivity"

    if-nez v0, :cond_c

    const-string v0, "set force dark ppsWebView is null."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v0, :cond_2a

    const-string v0, "set force dark webView is null."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVisibility(I)V

    const v0, 0x7f0a0b38

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2a
    const/4 v1, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v4, v1}, Landroid/webkit/WebView;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f060112

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    const/4 v5, 0x2

    if-eqz v1, :cond_76

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    new-array v2, v2, [F

    aput v1, v2, v3

    aput v1, v2, v4

    aput v1, v2, v5

    const/4 v6, 0x3

    aput v1, v2, v6

    const/4 v1, 0x4

    const/4 v6, 0x0

    aput v6, v2, v1

    const/4 v1, 0x5

    aput v6, v2, v1

    const/4 v1, 0x6

    aput v6, v2, v1

    const/4 v1, 0x7

    aput v6, v2, v1

    move-object v1, v0

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;->setRadiusArray([F)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;->setSupportWebViewRadius(Z)V

    :cond_76
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_97

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v2, v1, :cond_94

    invoke-virtual {v0, v5}, Landroid/webkit/WebSettings;->setForceDark(I)V

    return-void

    :cond_94
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setForceDark(I)V

    :cond_97
    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "LandingDetailActivity"

    const-string v1, "initLayout start."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    const v0, 0x7f0d00c1

    :goto_10
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    goto :goto_28

    :cond_14
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_24

    const v0, 0x7f0d00bf

    goto :goto_10

    :cond_24
    const v0, 0x7f0d009a

    goto :goto_10

    :goto_28
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->h()V

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b_()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_f
    return-void
.end method

.method public c_()V
    .registers 3

    const-string v0, "onCreate()"

    const-string v1, "LandingDetailActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_35

    :cond_22
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->k()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->R(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->p()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j()V

    return-void

    :cond_35
    :goto_35
    const-string v0, "landing detail activity contentRecord is null."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->finish()V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_1b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v2, :cond_1b

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v3, :cond_1b

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    goto :goto_1b

    :catchall_19
    move-exception v1

    goto :goto_31

    :cond_1b
    :goto_1b
    if-ne v0, v1, :cond_45

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v1, :cond_45

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    const/4 v3, 0x0

    invoke-static {v1, p1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/y;->a(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v1, :cond_45

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_19

    goto :goto_45

    :goto_31
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "LandingDetailActivity"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_45
    :goto_45
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-void
.end method

.method public finish()V
    .registers 4

    const-string v0, "LandingDetailActivity"

    const-string v1, "landing detail activity is finish."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0600a6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_19
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const-string p1, "LandingDetailActivity"

    const-string v0, "onConfigurationChanged."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->l()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "LandingDetailActivity"

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    :try_start_5
    const-string p1, "onCreate start."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->h()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->c_()V
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_11

    return-void

    :catchall_11
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "onCreate ex: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->m:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->j:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k()V

    :cond_d
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "LandingDetailActivity"

    const-string v1, "onNewIntent"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:I

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->f:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->d:Ljava/lang/String;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->f:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->d:Ljava/lang/String;

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->e:I

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$1;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->finish()V

    return-void
.end method

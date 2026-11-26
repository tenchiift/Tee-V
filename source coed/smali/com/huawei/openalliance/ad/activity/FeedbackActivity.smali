###### Class com.huawei.openalliance.ad.activity.FeedbackActivity (com.huawei.openalliance.ad.activity.FeedbackActivity)
.class public Lcom/huawei/openalliance/ad/activity/FeedbackActivity;
.super Lcom/huawei/openalliance/ad/activity/a;

# interfaces
.implements Lcom/huawei/openalliance/ad/compliance/a;


# static fields
.field private static n:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/hms/ads/AdFeedbackListener;",
            ">;"
        }
    .end annotation
.end field

.field private static o:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/hms/ads/AdFeedbackListener;",
            ">;"
        }
    .end annotation
.end field

.field private static p:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private static q:Ljava/security/SecureRandom;


# instance fields
.field private r:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->n:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->q:Ljava/security/SecureRandom;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/a;-><init>()V

    return-void
.end method

.method private static Code(I)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->n:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private Code(ILjava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$string;->hiad_feedback_reduce_such_content:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x1

    invoke-static {p0, v0, p2, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/List;I)V

    if-ne v1, p1, :cond_19

    const-string p1, "2"

    goto :goto_1b

    :cond_19
    const-string p1, "4"

    :goto_1b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p0, p2, p1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->n:Ljava/util/Map;

    iget p2, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/AdFeedbackListener;

    sget-object p2, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    iget v0, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/hms/ads/AdFeedbackListener;

    if-eqz p1, :cond_40

    const/4 v0, 0x1

    goto :goto_41

    :cond_40
    const/4 v0, 0x0

    :goto_41
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    if-eqz p2, :cond_49

    const/4 v3, 0x1

    goto :goto_4a

    :cond_49
    const/4 v3, 0x0

    :goto_4a
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v0, v4, v2

    aput-object v3, v4, v1

    const-string v0, "FeedbackActivity"

    const-string v1, "neg, innerListener: %s, listener: %s"

    invoke-static {v0, v1, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_5f

    nop

    :cond_5f
    if-eqz p2, :cond_62

    nop

    :cond_62
    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/feedback/a;)V
    .registers 13

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/p;->Code()Z

    move-result v0

    const-string v1, "FeedbackActivity"

    if-eqz v0, :cond_11

    const-string p0, "fast click"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-static {}, Lcom/huawei/hms/ads/dh;->Code()Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-nez v0, :cond_1d

    const-string p0, "nativeAd is null"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/feedback/a;->V()Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/feedback/a;->I()Lcom/huawei/hms/ads/AdFeedbackListener;

    move-result-object v3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-eqz v0, :cond_ed

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/feedback/a;->Code()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_ed

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aB()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/p;->Code(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_ed

    if-nez v2, :cond_3f

    goto/16 :goto_ed

    :cond_3f
    sget-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->q:Ljava/security/SecureRandom;

    const v4, 0x7fffffff

    invoke-virtual {v0, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    sget-object v4, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->n:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v4, 0x0

    :try_start_5c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/feedback/a;->Code()Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x2

    new-array v6, v5, [I

    new-instance v7, Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v7, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->p:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1, v6}, Landroid/view/View;->getLocationInWindow([I)V

    const-string v7, "startFeedbackActivity, anchorView.getLocationInWindow [x,y]= %d, %d"

    aget v8, v6, v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aget v9, v6, v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v5, [Ljava/lang/Object;

    aput-object v8, v10, v4

    aput-object v9, v10, v2

    invoke-static {v1, v7, v10}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v5, v5, [I

    invoke-virtual {p1, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v8

    filled-new-array {v7, v8}, [I

    move-result-object v7

    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v8

    new-instance v9, Lcom/huawei/openalliance/ad/activity/a$a;

    invoke-direct {v9, p1, p0, v5}, Lcom/huawei/openalliance/ad/activity/a$a;-><init>(Landroid/view/View;Landroid/content/Context;[I)V

    invoke-virtual {v8, v9}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    new-instance p1, Landroid/content/Intent;

    const-class v5, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;

    invoke-direct {p1, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "anchor_location"

    invoke-virtual {p1, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-string v5, "anchor_size"

    invoke-virtual {p1, v5, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const/high16 v5, 0x10000

    invoke-virtual {p1, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v5, "instanceId"

    invoke-virtual {p1, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    instance-of v5, p0, Landroid/app/Activity;

    if-nez v5, :cond_cc

    const/high16 v5, 0x10000000

    invoke-virtual {p1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_cc

    :catchall_ca
    move-exception p0

    goto :goto_d5

    :cond_cc
    :goto_cc
    sget-object v5, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {p1, v5}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_d4
    .catchall {:try_start_5c .. :try_end_d4} :catchall_ca

    return-void

    :goto_d5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v2, [Ljava/lang/Object;

    aput-object p0, p1, v4

    const-string p0, "startFeedbackActivity error: %s"

    invoke-static {v1, p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(I)V

    return-void

    :cond_ed
    :goto_ed
    const-string p0, "startFeedbackActivity fail: invalid parameter."

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    return-void
.end method

.method private static Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-interface {p0}, Lcom/huawei/hms/ads/AdFeedbackListener;->onAdFeedbackShowFailed()V

    :cond_5
    return-void
.end method

.method private Code(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$string;->hiad_feedback_had_feedback:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x2

    invoke-static {p0, v0, p1, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/List;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v0, "1"

    invoke-static {p0, p1, v0}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->n:Ljava/util/Map;

    iget v0, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/AdFeedbackListener;

    sget-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    iget v3, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/AdFeedbackListener;

    const/4 v3, 0x1

    if-eqz p1, :cond_3c

    const/4 v4, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v4, 0x0

    :goto_3d
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v0, :cond_45

    const/4 v5, 0x1

    goto :goto_46

    :cond_45
    const/4 v5, 0x0

    :goto_46
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v4, v1, v2

    aput-object v5, v1, v3

    const-string v2, "FeedbackActivity"

    const-string v3, "pos, innerListener: %s, listener: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_5a

    nop

    :cond_5a
    if-eqz v0, :cond_5d

    nop

    :cond_5d
    return-void
.end method

.method private S()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->i:Landroid/widget/RelativeLayout;

    new-instance v1, Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;-><init>(Lcom/huawei/openalliance/ad/activity/FeedbackActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public B()Z
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    invoke-static {}, Lcom/huawei/hms/ads/dh;->Code()Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v1

    const-string v2, "instanceId"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    if-nez v1, :cond_19

    return v3

    :cond_19
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/a;->B()Z

    move-result v0

    return v0
.end method

.method public Code()V
    .registers 2

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_activity_root:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->i:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->margin_view:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->j:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->feedback_anchor_view:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->k:Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->top_feedback_view:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->c:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->top_feedback_iv:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->f:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->bottom_feedback_view:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/feedback/FeedbackView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->d:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    sget v0, Lcom/huawei/hms/ads/nativead/R$id;->bottom_feedback_iv:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/activity/c;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->g:Landroid/widget/ImageView;

    return-void
.end method

.method public Code(ILcom/huawei/openalliance/ad/inter/data/FeedbackInfo;)V
    .registers 8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "FeedbackActivity"

    const-string v4, "action type: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :try_start_11
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eq p1, v1, :cond_2d

    const/4 p2, 0x2

    if-eq p1, p2, :cond_29

    const/4 p2, 0x3

    if-eq p1, p2, :cond_2d

    const-string p1, "invalid feedback type"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_42

    :catchall_27
    move-exception p1

    goto :goto_31

    :cond_29
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Ljava/util/List;)V

    goto :goto_42

    :cond_2d
    invoke-direct {p0, p1, v2}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(ILjava/util/List;)V
    :try_end_30
    .catchall {:try_start_11 .. :try_end_30} :catchall_27

    goto :goto_42

    :goto_31
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v3

    const-string p1, "itemClickAction error: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_42
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/a;->finish()V

    return-void
.end method

.method public I()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/a;->C()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/a;->L:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/a;->a:[I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->Code([I[I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setAdContentData(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/a;->e:Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setFeedbackListener(Lcom/huawei/openalliance/ad/compliance/a;)V

    return-void
.end method

.method public V()I
    .registers 2

    sget v0, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_activity_feedback:I

    return v0
.end method

.method public Z()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    iget v1, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/AdFeedbackListener;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    const-string v0, "FeedbackActivity"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/a;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->S()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v3, "0"

    invoke-static {p0, p1, v3}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    sget-object p1, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->p:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/app/Activity;Landroid/content/Context;)V

    const-string p1, "onCreate: %s, instance: %s"

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v4, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v2

    aput-object v4, v5, v1

    invoke-static {v0, p1, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_37

    return-void

    :catchall_37
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string p1, "onCreate error: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p1, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->o:Ljava/util/Map;

    iget v0, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/AdFeedbackListener;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/a;->finish()V

    return-void
.end method

.method public onDestroy()V
    .registers 5

    invoke-super {p0}, Lcom/huawei/openalliance/ad/activity/a;->onDestroy()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/huawei/hms/ads/dh;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "FeedbackActivity"

    const-string v1, "onDestroy %s, instance: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->r:I

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.FeedbackActivity.AnonymousClass1 (com.huawei.openalliance.ad.activity.FeedbackActivity$1)
.class Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/activity/FeedbackActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/FeedbackActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/FeedbackActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    :try_start_0
    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/FeedbackActivity;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/activity/a;->b:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v1, "3"

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    goto :goto_20

    :catchall_a
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "FeedbackActivity"

    const-string v1, "onClick error: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/FeedbackActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/FeedbackActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/activity/a;->finish()V

    return-void
.end method

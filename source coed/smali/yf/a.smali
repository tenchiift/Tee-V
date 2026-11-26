###### Class yf.a (yf.a)
.class public final Lyf/a;
.super Lwf/c;


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 7

    const-wide v0, 0x400000000L

    sget-object v2, Lxa/e;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xb00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :try_start_12
    new-instance v0, Lcom/huawei/hms/ads/banner/BannerView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/banner/BannerView;-><init>(Landroid/content/Context;)V

    sget-object v1, Lcom/huawei/hms/ads/BannerAdSize;->BANNER_SIZE_320_50:Lcom/huawei/hms/ads/BannerAdSize;

    nop

    const-wide v3, 0x1400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/banner/BannerView;->setAdId(Ljava/lang/String;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-wide v3, 0x1f00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    :try_end_3e
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_12 .. :try_end_3e} :catch_3e

    :catch_3e
    return-void
.end method

.method public final b(Landroid/content/Context;)V
    .registers 5

    const-wide/16 v0, 0x0

    sget-object v2, Lxa/e;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/HwAds;->init(Landroid/content/Context;)V

    return-void
.end method

.method public final c()V
    .registers 10

    iget-object v0, p0, Lwf/c;->a:Lwf/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    iget-object v0, v0, Lwf/b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_42

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_11
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_19

    const/4 v4, 0x1

    goto :goto_1a

    :cond_19
    const/4 v4, 0x0

    :goto_1a
    if-eqz v4, :cond_42

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3c

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    const-wide v6, 0x2600000000L

    sget-object v8, Lxa/e;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3a

    goto :goto_43

    :cond_3a
    move v3, v4

    goto :goto_11

    :cond_3c
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    :cond_42
    move-object v3, v1

    :goto_43
    instance-of v0, v3, Lcom/huawei/hms/ads/banner/BannerView;

    if-eqz v0, :cond_4a

    move-object v1, v3

    check-cast v1, Lcom/huawei/hms/ads/banner/BannerView;

    :cond_4a
    if-nez v1, :cond_54

    iget-object v0, p0, Lwf/c;->a:Lwf/b;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Lwf/b;->c()V

    :cond_53
    return-void

    :cond_54
    new-instance v0, Lyf/a$a;

    invoke-direct {v0, p0, v1}, Lyf/a$a;-><init>(Lyf/a;Lcom/huawei/hms/ads/banner/BannerView;)V

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/banner/BannerView;->setAdListener(Lcom/huawei/hms/ads/AdListener;)V

    new-instance v0, Lcom/huawei/hms/ads/AdParam$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AdParam$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/AdParam$Builder;->build()Lcom/huawei/hms/ads/AdParam;

    move-result-object v0

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    return-void
.end method

.method public final d()V
    .registers 6

    iget-object v0, p0, Lwf/c;->b:Lc4/a0;

    if-eqz v0, :cond_41

    iget-object v0, v0, Lc4/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-nez v0, :cond_11

    goto :goto_41

    :cond_11
    :try_start_11
    new-instance v1, Lcom/huawei/hms/ads/InterstitialAd;

    invoke-direct {v1, v0}, Lcom/huawei/hms/ads/InterstitialAd;-><init>(Landroid/content/Context;)V

    sget-object v2, Lxa/e;->a:[Ljava/lang/String;

    const-wide v3, 0x2d00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/InterstitialAd;->setAdId(Ljava/lang/String;)V

    new-instance v2, Lyf/a$b;

    invoke-direct {v2, p0, v1, v0}, Lyf/a$b;-><init>(Lyf/a;Lcom/huawei/hms/ads/InterstitialAd;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Lcom/huawei/hms/ads/InterstitialAd;->setAdListener(Lcom/huawei/hms/ads/AdListener;)V

    new-instance v0, Lcom/huawei/hms/ads/AdParam$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/AdParam$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/AdParam$Builder;->build()Lcom/huawei/hms/ads/AdParam;

    move-result-object v0

    invoke-static {}, Lcom/TryRoom;->DianePie()V
    :try_end_38
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_11 .. :try_end_38} :catch_39

    return-void

    :catch_39
    nop

    iget-object v0, p0, Lwf/c;->b:Lc4/a0;

    if-eqz v0, :cond_41

    invoke-virtual {v0}, Lc4/a0;->d()V

    :cond_41
    :goto_41
    return-void
.end method

###### Class yf.a.C0398a (yf.a$a)
.class public final Lyf/a$a;
.super Lcom/huawei/hms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lyf/a;

.field public final synthetic b:Lcom/huawei/hms/ads/banner/BannerView;


# direct methods
.method public constructor <init>(Lyf/a;Lcom/huawei/hms/ads/banner/BannerView;)V
    .registers 3

    iput-object p1, p0, Lyf/a$a;->a:Lyf/a;

    iput-object p2, p0, Lyf/a$a;->b:Lcom/huawei/hms/ads/banner/BannerView;

    invoke-direct {p0}, Lcom/huawei/hms/ads/AdListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAdFailed(I)V
    .registers 2

    iget-object p1, p0, Lyf/a$a;->a:Lyf/a;

    iget-object p1, p1, Lwf/c;->a:Lwf/b;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lwf/b;->c()V

    :cond_9
    return-void
.end method

.method public final onAdLoaded()V
    .registers 4

    iget-object v0, p0, Lyf/a$a;->a:Lyf/a;

    iget-object v1, v0, Lwf/c;->a:Lwf/b;

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Lwf/b;->a()Z

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1a

    iget-object v0, v0, Lwf/c;->a:Lwf/b;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lwf/b;->b()V

    :cond_14
    iget-object v0, p0, Lyf/a$a;->b:Lcom/huawei/hms/ads/banner/BannerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    return-void
.end method

###### Class yf.a.b (yf.a$b)
.class public final Lyf/a$b;
.super Lcom/huawei/hms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lyf/a;

.field public final synthetic b:Lcom/huawei/hms/ads/InterstitialAd;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Lyf/a;Lcom/huawei/hms/ads/InterstitialAd;Landroid/app/Activity;)V
    .registers 4

    iput-object p1, p0, Lyf/a$b;->a:Lyf/a;

    iput-object p2, p0, Lyf/a$b;->b:Lcom/huawei/hms/ads/InterstitialAd;

    iput-object p3, p0, Lyf/a$b;->c:Landroid/app/Activity;

    invoke-direct {p0}, Lcom/huawei/hms/ads/AdListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAdFailed(I)V
    .registers 2

    iget-object p1, p0, Lyf/a$b;->a:Lyf/a;

    iget-object p1, p1, Lwf/c;->b:Lc4/a0;

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lc4/a0;->d()V

    :cond_9
    return-void
.end method

.method public final onAdLoaded()V
    .registers 3

    iget-object v0, p0, Lyf/a$b;->a:Lyf/a;

    iget-object v0, v0, Lwf/c;->b:Lc4/a0;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lc4/a0;->c()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_14

    iget-object v0, p0, Lyf/a$b;->b:Lcom/huawei/hms/ads/InterstitialAd;

    iget-object v1, p0, Lyf/a$b;->c:Landroid/app/Activity;

    invoke-static {}, Lcom/TryRoom;->DianePie()V

    :cond_14
    return-void
.end method

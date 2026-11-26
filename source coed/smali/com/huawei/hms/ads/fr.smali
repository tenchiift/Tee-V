###### Class com.huawei.hms.ads.fr (com.huawei.hms.ads.fr)
.class public Lcom/huawei/hms/ads/fr;
.super Lcom/huawei/hms/ads/fo;


# instance fields
.field f:Z

.field private final h:I

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Z


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ka;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;-><init>(Lcom/huawei/hms/ads/ka;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/fr;->h:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fr;->i:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fr;->j:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fr;->f:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fr;->k:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fr;->l:Z

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fr;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/fr;->q()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/fr;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/fr;->p()V

    return-void
.end method

.method private p()V
    .registers 6

    const-string v0, "doOnShowSloganEnd"

    const-string v1, "RealtimeAdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fr;->j:Z

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->k:Z

    if-eqz v0, :cond_1c

    const-string v0, "Ad fails to display or loading timeout, ad dismiss"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x1f3

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void

    :cond_1c
    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->f:Z

    if-nez v0, :cond_5e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "doOnShowSloganEnd Ad has been loaded, but not shown yet"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->l:Z

    if-eqz v0, :cond_4c

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-eqz v0, :cond_4c

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/hms/ads/fr$3;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/fr$3;-><init>(Lcom/huawei/hms/ads/fr;)V

    const-class v3, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v4, "getNormalSplashAd"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void

    :cond_4c
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_5e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "show splash"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fr;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_5e
    return-void
.end method

.method private q()V
    .registers 5

    const-string v0, "doOnReachMinSloganShowTime"

    const-string v1, "RealtimeAdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fr;->i:Z

    iget-boolean v2, p0, Lcom/huawei/hms/ads/fr;->f:Z

    if-nez v2, :cond_16

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v2, :cond_16

    invoke-virtual {p0, v2}, Lcom/huawei/hms/ads/fr;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :cond_16
    iget-boolean v2, p0, Lcom/huawei/hms/ads/fr;->k:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const-string v2, "doOnReachMinSloganShowTime adFailToDisplay: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->k:Z

    if-eqz v0, :cond_37

    const-string v0, "ad fail to load when reach min slogan show time"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x1f3

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    :cond_37
    return-void
.end method


# virtual methods
.method public I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 8

    const-string v0, "on content loaded"

    const-string v1, "RealtimeAdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez p1, :cond_14

    const/16 p1, 0x1ee

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->m()V

    return-void

    :cond_14
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object p1

    const/16 v0, 0x1f1

    if-nez p1, :cond_23

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->m()V

    return-void

    :cond_23
    invoke-interface {p1}, Lcom/huawei/hms/ads/ka;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v2, Lcom/huawei/hms/ads/dd;

    invoke-direct {v2, p1}, Lcom/huawei/hms/ads/dd;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/huawei/hms/ads/dd;->Code()Z

    move-result p1

    const/16 v3, 0x1f0

    if-eqz p1, :cond_3b

    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->m()V

    return-void

    :cond_3b
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result p1

    const/16 v4, 0xc

    const/4 v5, 0x1

    if-ne p1, v4, :cond_9e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->Z()I

    move-result p1

    if-ne p1, v5, :cond_95

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->I()Lcom/huawei/openalliance/ad/inter/listeners/b;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz p1, :cond_95

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "on linked loaded, sloganShowEnd:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->j:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fr;->j:Z

    if-nez p1, :cond_95

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->I()Lcom/huawei/openalliance/ad/inter/listeners/b;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/listeners/m;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0}, Lcom/huawei/hms/ads/ji;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/inter/data/l;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->o()Ljava/lang/String;

    move-result-object v1

    const-string v2, "on content loaded, linkedAd loaded. "

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/inter/listeners/m;->Code(Lcom/huawei/openalliance/ad/inter/data/l;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-boolean v5, p0, Lcom/huawei/hms/ads/fr;->l:Z

    const/16 p1, 0xc8

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->B(I)V

    return-void

    :cond_95
    new-instance p1, Lcom/huawei/hms/ads/fr$4;

    invoke-direct {p1, p0}, Lcom/huawei/hms/ads/fr$4;-><init>(Lcom/huawei/hms/ads/fr;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_9e
    iget-boolean p1, p0, Lcom/huawei/hms/ads/fr;->i:Z

    if-nez p1, :cond_ad

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fr;->j:Z

    if-eqz p1, :cond_a7

    goto :goto_ad

    :cond_a7
    const-string p1, "slogan hasn\'t reach min show time or end, show ad later"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_ad
    :goto_ad
    invoke-virtual {v2}, Lcom/huawei/hms/ads/dd;->Code()Z

    move-result p1

    if-eqz p1, :cond_ba

    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fr;->m()V

    return-void

    :cond_ba
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p1

    iput-boolean v5, p0, Lcom/huawei/hms/ads/fr;->f:Z

    if-nez p1, :cond_c7

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->V(I)V

    :cond_c7
    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public l()V
    .registers 3

    const-string v0, "RealtimeAdMediator"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v0

    if-nez v0, :cond_15

    const/4 v0, -0x4

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void

    :cond_15
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->c()V

    new-instance v1, Lcom/huawei/hms/ads/fr$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/fr$1;-><init>(Lcom/huawei/hms/ads/fr;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    new-instance v1, Lcom/huawei/hms/ads/fr$2;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/fr$2;-><init>(Lcom/huawei/hms/ads/fr;)V

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/hms/ads/ko;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->e()V

    return-void
.end method

.method public m()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->i:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/hms/ads/fr;->j:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v1, "RealtimeAdMediator"

    const-string v3, "onAdFailToDisplay - reachMinSloganShowTime: %s sloganShowEnd: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fr;->k:Z

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->i:Z

    if-nez v0, :cond_28

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fr;->j:Z

    if-eqz v0, :cond_27

    goto :goto_28

    :cond_27
    return-void

    :cond_28
    :goto_28
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

.method public o()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RealtimeAdMediator"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/hms/ads/fr;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass1 (com.huawei.hms.ads.fr$1)
.class Lcom/huawei/hms/ads/fr$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$1;->Code:Lcom/huawei/hms/ads/fr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$1;->Code:Lcom/huawei/hms/ads/fr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->D()V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass2 (com.huawei.hms.ads.fr$2)
.class Lcom/huawei/hms/ads/fr$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ko;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$2;->Code:Lcom/huawei/hms/ads/fr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/fr$2$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fr$2$1;-><init>(Lcom/huawei/hms/ads/fr$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public V()V
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/fr$2$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fr$2$2;-><init>(Lcom/huawei/hms/ads/fr$2;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.fr$2$1)
.class Lcom/huawei/hms/ads/fr$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$2$1;->Code:Lcom/huawei/hms/ads/fr$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$2$1;->Code:Lcom/huawei/hms/ads/fr$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$2;->Code:Lcom/huawei/hms/ads/fr;

    invoke-static {v0}, Lcom/huawei/hms/ads/fr;->Code(Lcom/huawei/hms/ads/fr;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass2.RunnableC01182 (com.huawei.hms.ads.fr$2$2)
.class Lcom/huawei/hms/ads/fr$2$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$2$2;->Code:Lcom/huawei/hms/ads/fr$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$2$2;->Code:Lcom/huawei/hms/ads/fr$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$2;->Code:Lcom/huawei/hms/ads/fr;

    invoke-static {v0}, Lcom/huawei/hms/ads/fr;->V(Lcom/huawei/hms/ads/fr;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass3 (com.huawei.hms.ads.fr$3)
.class Lcom/huawei/hms/ads/fr$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            ">;)V"
        }
    .end annotation

    new-instance p1, Lcom/huawei/hms/ads/fr$3$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/fr$3$1;-><init>(Lcom/huawei/hms/ads/fr$3;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass3.AnonymousClass1 (com.huawei.hms.ads.fr$3$1)
.class Lcom/huawei/hms/ads/fr$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

.field final synthetic V:Lcom/huawei/hms/ads/fr$3;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr$3;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iput-object p2, p0, Lcom/huawei/hms/ads/fr$3$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    iget-object v1, p0, Lcom/huawei/hms/ads/fr$3$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object v1, v0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fr;->o()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_32

    const-string v1, "linked loaded, display normal when slogan ends"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fr;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    const/16 v1, 0x4b2

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->Z(I)V

    return-void

    :cond_32
    const-string v1, "linked loaded, do not call play"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    const/4 v1, -0x6

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$3$1;->V:Lcom/huawei/hms/ads/fr$3;

    iget-object v0, v0, Lcom/huawei/hms/ads/fr$3;->Code:Lcom/huawei/hms/ads/fr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

###### Class com.huawei.hms.ads.fr.AnonymousClass4 (com.huawei.hms.ads.fr$4)
.class Lcom/huawei/hms/ads/fr$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fr;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fr$4;->Code:Lcom/huawei/hms/ads/fr;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$4;->Code:Lcom/huawei/hms/ads/fr;

    const/16 v1, 0x4b0

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fr$4;->Code:Lcom/huawei/hms/ads/fr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fr;->m()V

    return-void
.end method

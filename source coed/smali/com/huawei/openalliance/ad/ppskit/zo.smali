###### Class com.huawei.openalliance.ad.ppskit.zo (com.huawei.openalliance.ad.ppskit.zo)
.class public Lcom/huawei/openalliance/ad/ppskit/zo;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/constant/dw;


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zo;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/zo;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/zo;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zo$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/zo$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/zo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/zo$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/zo$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/zo;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.zo.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.zo$1)
.class Lcom/huawei/openalliance/ad/ppskit/zo$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/zo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/zo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zo$1;->a:Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zo$1;->a:Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/zo;->a(Lcom/huawei/openalliance/ad/ppskit/zo;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.zo.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.zo$2)
.class Lcom/huawei/openalliance/ad/ppskit/zo$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/zo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/zo;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zo$2;->b:Lcom/huawei/openalliance/ad/ppskit/zo;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/zo$2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/zo$2;->a:I

    const/16 v1, 0x64

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zo$2;->b:Lcom/huawei/openalliance/ad/ppskit/zo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/zo;->a(Lcom/huawei/openalliance/ad/ppskit/zo;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->d(Z)V

    :cond_10
    return-void
.end method

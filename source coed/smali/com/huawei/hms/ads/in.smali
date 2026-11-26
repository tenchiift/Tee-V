###### Class com.huawei.hms.ads.in (com.huawei.hms.ads.in)
.class public Lcom/huawei/hms/ads/in;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/ja;


# instance fields
.field private B:Lcom/huawei/hms/ads/ko;

.field private I:Lcom/huawei/hms/ads/ec;

.field private Z:Lcom/huawei/hms/ads/io;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/kj;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/in;->I:Lcom/huawei/hms/ads/ec;

    return-void
.end method

.method private Code(Z)V
    .registers 4

    if-eqz p1, :cond_10

    new-instance p1, Lcom/huawei/hms/ads/ic;

    iget-object v0, p0, Lcom/huawei/hms/ads/in;->I:Lcom/huawei/hms/ads/ec;

    iget-object v1, p0, Lcom/huawei/hms/ads/in;->B:Lcom/huawei/hms/ads/ko;

    invoke-direct {p1, v0, v1}, Lcom/huawei/hms/ads/ic;-><init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/in;->Z:Lcom/huawei/hms/ads/io;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/io;->Code()V

    :cond_10
    return-void
.end method


# virtual methods
.method public Code(IZ)V
    .registers 5

    const-string v0, "SloganPresenter"

    const-string v1, "show image"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-lez p1, :cond_23

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kj;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/kj;->Code(I)V

    if-eqz p2, :cond_22

    new-instance p1, Lcom/huawei/hms/ads/id;

    iget-object p2, p0, Lcom/huawei/hms/ads/in;->I:Lcom/huawei/hms/ads/ec;

    iget-object v0, p0, Lcom/huawei/hms/ads/in;->B:Lcom/huawei/hms/ads/ko;

    invoke-direct {p1, p2, v0}, Lcom/huawei/hms/ads/id;-><init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/in;->Z:Lcom/huawei/hms/ads/io;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/io;->V()V

    :cond_22
    return-void

    :cond_23
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/in;->Code(Z)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ko;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/in;->B:Lcom/huawei/hms/ads/ko;

    return-void
.end method

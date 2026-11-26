###### Class com.huawei.openalliance.ad.ppskit.ly (com.huawei.openalliance.ad.ppskit.ly)
.class public Lcom/huawei/openalliance/ad/ppskit/ly;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HiAdKitLog"

.field private static final b:Ljava/lang/String; = "HiAdKit."

.field private static final c:I = 0xf

.field private static d:Lcom/huawei/openalliance/ad/ppskit/mc;


# instance fields
.field private e:I

.field private f:Ljava/lang/String;

.field private g:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/md;->a()Lcom/huawei/openalliance/ad/ppskit/mc;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ly;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->e:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->g:Z

    return-void
.end method

.method private c(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/me;
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/me;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->f:Ljava/lang/String;

    invoke-direct {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/me;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/me;->a(Ljava/lang/Object;)Lcom/huawei/openalliance/ad/ppskit/me;

    return-object v0
.end method


# virtual methods
.method public a(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->e:I

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->f:Ljava/lang/String;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/ly;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    const-string p3, "HiAdKitLog"

    invoke-interface {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/mc;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->g:Z

    return-void
.end method

.method public a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    if-eqz p4, :cond_5

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    :cond_5
    return-void
.end method

.method public a(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    if-eqz p3, :cond_5

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    :cond_5
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x4

    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ly;->c(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/me;

    move-result-object p2

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ly;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    invoke-interface {v1, p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    return-void
.end method

.method public a(I)Z
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->g:Z

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ly;->e:I

    if-lt p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public b(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "HiAdKit."

    invoke-static {v0, p2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ly;->c(ILjava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/me;

    move-result-object p3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ly;->d:Lcom/huawei/openalliance/ad/ppskit/mc;

    invoke-interface {v0, p3, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/mc;->a(Lcom/huawei/openalliance/ad/ppskit/me;ILjava/lang/String;)V

    :cond_15
    return-void
.end method

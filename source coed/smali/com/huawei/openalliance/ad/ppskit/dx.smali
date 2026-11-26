###### Class com.huawei.openalliance.ad.ppskit.dx (com.huawei.openalliance.ad.ppskit.dx)
.class public Lcom/huawei/openalliance/ad/ppskit/dx;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportSettingConfirmResult"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reportSettingConfirmResult"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/dx$1;

    invoke-direct {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/dx$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/dx;Landroid/content/Context;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.dx.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.dx$1)
.class Lcom/huawei/openalliance/ad/ppskit/dx$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/dx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/dx;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dx$1;->b:Lcom/huawei/openalliance/ad/ppskit/dx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/dx$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/td;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/dx$1;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/td;-><init>(Landroid/content/Context;)V

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vc;->b()V

    return-void
.end method

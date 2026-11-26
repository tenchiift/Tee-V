###### Class com.huawei.openalliance.ad.ppskit.utils.bc (com.huawei.openalliance.ad.ppskit.utils.bc)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bc;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "com.huawei.openalliance.ad.ppskit.utils.bc"

.field private static final b:I = 0x1

.field private static final c:I = 0x2


# instance fields
.field private final d:Landroid/content/Context;

.field private final e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->d:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->d:Landroid/content/Context;

    return-object p0
.end method

.method private a()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a:Ljava/lang/String;

    const-string v1, "load privacyUrl start."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->M()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_1f

    :cond_16
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_1f
    :goto_1f
    const-string v1, "load privacy url is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-object p0
.end method

.method private b()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a:Ljava/lang/String;

    const-string v1, "load permissionUrl start."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->N()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_1f

    :cond_16
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_1f
    :goto_1f
    const-string v1, "load permission url is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public showPageDetail(I)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "show page details type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1a

    return-void

    :cond_1a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->b()V

    return-void

    :cond_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bc.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bc$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->b(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->M()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bc.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.bc$2)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->a(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bc$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bc;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bc;->b(Lcom/huawei/openalliance/ad/ppskit/utils/bc;)Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->N()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iu (com.huawei.openalliance.ad.ppskit.iu)
.class public Lcom/huawei/openalliance/ad/ppskit/iu;
.super Lcom/huawei/openalliance/ad/ppskit/it;


# static fields
.field private static final a:Ljava/lang/String; = "ConfirmDownloadAlertStrategy"

.field private static final b:Ljava/lang/String; = "115"

.field private static final c:Ljava/lang/String; = "116"

.field private static final d:Ljava/lang/String; = "117"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showConfirmDownloadAlert, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConfirmDownloadAlertStrategy"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "115"

    invoke-direct {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/iu$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/iu$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iu;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/f;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/iu;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/iu$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/iu$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iu;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, p2, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 5

    if-eqz p1, :cond_9

    if-nez p2, :cond_5

    goto :goto_9

    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_9
    :goto_9
    const-string p2, "ConfirmDownloadAlertStrategy"

    const-string p3, "appInfo or contentRecord is empty"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iu.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iu$1)
.class Lcom/huawei/openalliance/ad/ppskit/iu$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ai$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/iu;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iu;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->c:Lcom/huawei/openalliance/ad/ppskit/iu;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->c:Lcom/huawei/openalliance/ad/ppskit/iu;

    const-string v1, "116"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Lcom/huawei/openalliance/ad/ppskit/iu;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->c:Lcom/huawei/openalliance/ad/ppskit/iu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->c:Lcom/huawei/openalliance/ad/ppskit/iu;

    const-string v1, "117"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Lcom/huawei/openalliance/ad/ppskit/iu;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->c:Lcom/huawei/openalliance/ad/ppskit/iu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iu$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iu.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iu$2)
.class Lcom/huawei/openalliance/ad/ppskit/iu$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iu;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iu;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iu$2;->a:Lcom/huawei/openalliance/ad/ppskit/iu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_e

    const-string p1, "ConfirmDownloadAlertStrategy"

    const-string p2, "confirm reminder reject"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

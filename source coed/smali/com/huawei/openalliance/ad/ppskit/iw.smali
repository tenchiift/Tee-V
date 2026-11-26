###### Class com.huawei.openalliance.ad.ppskit.iw (com.huawei.openalliance.ad.ppskit.iw)
.class public Lcom/huawei/openalliance/ad/ppskit/iw;
.super Lcom/huawei/openalliance/ad/ppskit/it;


# static fields
.field public static final a:Ljava/lang/String; = "30"

.field public static final b:Ljava/lang/String; = "31"

.field private static final c:Ljava/lang/String; = "TrafficReminder"

.field private static final d:I = 0x96


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->k()I

    move-result v0

    if-gtz v0, :cond_8

    const/16 v0, 0x96

    :cond_8
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v1

    int-to-long v2, v0

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iw$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/iw$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iw;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/f;->b(Landroid/content/Context;JLcom/huawei/openalliance/ad/ppskit/utils/ai$d;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 8

    if-eqz p1, :cond_1f

    if-nez p2, :cond_5

    goto :goto_1f

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->k()I

    move-result p3

    int-to-long p3, p3

    const-wide/32 v0, 0x100000

    mul-long p3, p3, v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

    move-result-wide v0

    cmp-long v2, v0, p3

    if-gtz v2, :cond_1b

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void

    :cond_1b
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/iw;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_1f
    :goto_1f
    const-string p2, "TrafficReminder"

    const-string p3, "appInfo or contentRecord is empty"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iw.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iw$1)
.class Lcom/huawei/openalliance/ad/ppskit/iw$1;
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

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/iw;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iw;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->c:Lcom/huawei/openalliance/ad/ppskit/iw;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->c:Lcom/huawei/openalliance/ad/ppskit/iw;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/iw$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/iw$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iw$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "30"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->c:Lcom/huawei/openalliance/ad/ppskit/iw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public b()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->c:Lcom/huawei/openalliance/ad/ppskit/iw;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/iw$1$2;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/iw$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iw$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "31"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->c:Lcom/huawei/openalliance/ad/ppskit/iw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iw.AnonymousClass1.C01541 (com.huawei.openalliance.ad.ppskit.iw$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/iw$1$1;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iw$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iw$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/iw$1;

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

    const-string p1, "TrafficReminder"

    const-string p2, " traffic reminder accept"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iw.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iw$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/iw$1$2;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iw$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iw$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iw$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/iw$1;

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

    const-string p1, "TrafficReminder"

    const-string p2, " traffic reminder reject"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

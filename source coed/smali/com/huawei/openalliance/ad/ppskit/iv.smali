###### Class com.huawei.openalliance.ad.ppskit.iv (com.huawei.openalliance.ad.ppskit.iv)
.class public Lcom/huawei/openalliance/ad/ppskit/iv;
.super Lcom/huawei/openalliance/ad/ppskit/it;


# static fields
.field public static final a:Ljava/lang/String; = "15"

.field public static final b:Ljava/lang/String; = "16"

.field private static final c:Ljava/lang/String; = "AlertReminder"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showNonWifiAlert, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AlertReminder"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/iv$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/iv$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iv;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-static {v0, p3, p4, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/f;->a(Landroid/content/Context;JLcom/huawei/openalliance/ad/ppskit/utils/ai$d;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 5

    if-eqz p1, :cond_9

    if-nez p2, :cond_5

    goto :goto_9

    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/iv;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    return-void

    :cond_9
    :goto_9
    const-string p2, "AlertReminder"

    const-string p3, "appInfo or contentRecord is empty"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iv.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.iv$1)
.class Lcom/huawei/openalliance/ad/ppskit/iv$1;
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

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/iv;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iv;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->c:Lcom/huawei/openalliance/ad/ppskit/iv;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->c:Lcom/huawei/openalliance/ad/ppskit/iv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/iv$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/iv$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/iv$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "15"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->c:Lcom/huawei/openalliance/ad/ppskit/iv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public b()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->c:Lcom/huawei/openalliance/ad/ppskit/iv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/it;->a()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/iv$1$2;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/iv$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/iv$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "16"

    invoke-static {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->c:Lcom/huawei/openalliance/ad/ppskit/iv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iv.AnonymousClass1.C01531 (com.huawei.openalliance.ad.ppskit.iv$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/iv$1$1;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iv$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iv$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/iv$1;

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

    const-string p1, "AlertReminder"

    const-string p2, " traffic reminder accept"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.iv.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.iv$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/iv$1$2;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/iv$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/iv$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/iv$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/iv$1;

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

    const-string p1, "AlertReminder"

    const-string p2, " traffic reminder reject"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    return-void
.end method

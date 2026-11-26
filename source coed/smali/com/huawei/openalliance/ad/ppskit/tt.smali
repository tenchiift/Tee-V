###### Class com.huawei.openalliance.ad.ppskit.tt (com.huawei.openalliance.ad.ppskit.tt)
.class public Lcom/huawei/openalliance/ad/ppskit/tt;
.super Ljava/lang/Object;


# static fields
.field private static final d:Ljava/lang/String; = "tt"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private c:Lcom/huawei/openalliance/ad/ppskit/tt$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tt$a;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tt;->c:Lcom/huawei/openalliance/ad/ppskit/tt$a;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tt;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/tt;->a:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic a()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/tt;->d:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tt;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Ljava/util/List;)V

    return-void
.end method

.method private a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tt;->c:Lcom/huawei/openalliance/ad/ppskit/tt$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tt$a;->a(Ljava/util/List;)V

    :cond_7
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;
    .registers 5

    if-nez p1, :cond_5

    const-string p1, ""

    return-object p1

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->y()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPermissions()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cl;->a()Lcom/huawei/openalliance/ad/ppskit/utils/cl;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_25

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cl;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_25
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_32

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->b(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Ljava/util/List;)V

    return-void

    :cond_32
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tt$1;

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/tt$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tt;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/utils/cl;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_3b
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tt.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tt$1)
.class Lcom/huawei/openalliance/ad/ppskit/tt$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cl;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tt;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tt;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/utils/cl;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->d:Lcom/huawei/openalliance/ad/ppskit/tt;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cl;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_2c

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->d:Lcom/huawei/openalliance/ad/ppskit/tt;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Lcom/huawei/openalliance/ad/ppskit/tt;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tt$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "queryAppPermissions"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void

    :cond_2c
    :goto_2c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/tt;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "empty request parameters"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tt.AnonymousClass1.C01641 (com.huawei.openalliance.ad.ppskit.tt$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/tt$1$1;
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
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/tt$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tt$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 6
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

    const/16 v0, 0xc8

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_4a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-array p2, v2, [Ljava/lang/Class;

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;

    aput-object v0, p2, v1

    const-class v0, Ljava/util/List;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_2b

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/tt$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/util/List;)V

    :cond_2b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/tt$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPermissions()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-nez p2, :cond_42

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/tt$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cl;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/tt$1;->c:Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cl;->a(Ljava/lang/String;Ljava/util/List;)V

    :cond_42
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/tt$1;->d:Lcom/huawei/openalliance/ad/ppskit/tt;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Lcom/huawei/openalliance/ad/ppskit/tt;Ljava/util/List;)V

    return-void

    :cond_4a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/tt;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "request permissions, retCode: %s"

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tt$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/tt$1;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/tt$1;->d:Lcom/huawei/openalliance/ad/ppskit/tt;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Lcom/huawei/openalliance/ad/ppskit/tt;Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tt.a (com.huawei.openalliance.ad.ppskit.tt$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/tt$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;",
            ">;)V"
        }
    .end annotation
.end method

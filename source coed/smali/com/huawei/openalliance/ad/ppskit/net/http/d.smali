###### Class com.huawei.openalliance.ad.ppskit.net.http.d (com.huawei.openalliance.ad.ppskit.net.http.d)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/d;
.super Ljava/lang/Object;


# static fields
.field private static final k:Ljava/lang/String; = "HttpCall"


# instance fields
.field final a:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

.field final b:I

.field final c:I

.field final d:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

.field final e:Lcom/huawei/openalliance/ad/ppskit/ow;

.field final f:Lcom/huawei/openalliance/ad/ppskit/ow;

.field final g:Z

.field final h:Landroid/content/Context;

.field final i:Z

.field final j:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b:I

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->d:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c:I

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->e:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    if-eqz v0, :cond_14

    goto :goto_1c

    :cond_14
    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a:Landroid/content/Context;

    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/net/http/HttpCallerFactory;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    move-result-object v0

    :goto_1c
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->d:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->f:Lcom/huawei/openalliance/ad/ppskit/ow;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->e:Lcom/huawei/openalliance/ad/ppskit/ow;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->g:Lcom/huawei/openalliance/ad/ppskit/ow;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->f:Lcom/huawei/openalliance/ad/ppskit/ow;

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->g:Z

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a:Landroid/content/Context;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->h:Landroid/content/Context;

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->i:Z

    iget-boolean p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->k:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->j:Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/ou;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/ou;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->c(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    move-result-object p0

    return-object p0
.end method

.method private b(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/ou;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/huawei/openalliance/ad/ppskit/ou;"
        }
    .end annotation

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/ou;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/ou;

    return-object p1
.end method

.method private c(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/c;"
        }
    .end annotation

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/on;

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/on;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Lcom/huawei/openalliance/ad/ppskit/on;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/on;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;-><init>()V

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/on;->a()[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v1, :cond_2f

    aget-object v4, p1, v3

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x2

    if-lt v5, v6, :cond_2c

    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/net/http/c;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_2f
    return-object v0
.end method

.method public a(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/lang/Class;->isInterface()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Service must be interface."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "service class cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.net.http.d.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.net.http.d$1)
.class Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Class;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->a:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    if-ne p1, v0, :cond_d

    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->h:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->o(Landroid/content/Context;)Z

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "oobe: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HttpCall"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_b1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->a:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/ou;

    move-result-object v7

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->a:Ljava/lang/Class;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/net/http/c;

    move-result-object v6

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/net/http/a$a;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/a$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Ljava/lang/reflect/Method;[Ljava/lang/Object;Lcom/huawei/openalliance/ad/ppskit/net/http/c;Lcom/huawei/openalliance/ad/ppskit/ou;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/a;

    move-result-object p1

    iget-object p2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->d:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    if-eqz p2, :cond_a9

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->a:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_a9

    iget-object p2, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->d:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->b:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_a9

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    :try_start_62
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$1;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    iget-object v0, p3, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->d:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    invoke-interface {v0, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/g;->b(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object p2
    :try_end_6a
    .catch Ljava/net/UnknownHostException; {:try_start_62 .. :try_end_6a} :catch_70
    .catch Ljava/lang/IllegalStateException; {:try_start_62 .. :try_end_6a} :catch_6e
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_6a} :catch_6b

    goto :goto_82

    :catch_6b
    move-exception v0

    :goto_6c
    move-object p1, v0

    goto :goto_73

    :catch_6e
    move-exception v0

    goto :goto_6c

    :catch_70
    move-exception v0

    move-object p1, v0

    goto :goto_77

    :goto_73
    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Throwable;)V

    goto :goto_82

    :goto_77
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b(Ljava/lang/String;)V

    :goto_82
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x1

    new-array v0, p3, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    const-string p1, "response http code: %d"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_a8

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->d()Ljava/lang/String;

    move-result-object p1

    new-array p3, p3, [Ljava/lang/Object;

    aput-object p1, p3, v2

    const-string p1, "response exception: %s"

    invoke-static {v1, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a8
    return-object p2

    :cond_a9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "server urls not ready"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b1
    const-string p1, "cannot connect network in oobe"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

###### Class com.huawei.openalliance.ad.ppskit.net.http.d.a (com.huawei.openalliance.ad.ppskit.net.http.d$a)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:Landroid/content/Context;

.field b:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

.field c:I

.field d:I

.field e:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

.field f:Lcom/huawei/openalliance/ad/ppskit/ow;

.field g:Lcom/huawei/openalliance/ad/ppskit/ow;

.field h:I

.field i:Z

.field j:Z

.field k:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->d:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->j:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c:I

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/g;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->e:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->f:Lcom/huawei/openalliance/ad/ppskit/ow;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 3

    if-eqz p1, :cond_12

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    return-object p0

    :cond_12
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "baseUrl is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->i:Z

    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->b:Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    return-object v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->c:I

    return v0
.end method

.method public b(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->d:I

    return-object p0
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ow;)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->g:Lcom/huawei/openalliance/ad/ppskit/ow;

    return-object p0
.end method

.method public b(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->j:Z

    return-object p0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->d:I

    return v0
.end method

.method public c(I)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h:I

    return-object p0
.end method

.method public c(Z)Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->k:Z

    return-object p0
.end method

.method public d()Lcom/huawei/openalliance/ad/ppskit/ow;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->f:Lcom/huawei/openalliance/ad/ppskit/ow;

    return-object v0
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/ow;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->g:Lcom/huawei/openalliance/ad/ppskit/ow;

    return-object v0
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/net/http/g;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->e:Lcom/huawei/openalliance/ad/ppskit/net/http/g;

    return-object v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;->h:I

    return v0
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/net/http/d;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/d;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/d;-><init>(Lcom/huawei/openalliance/ad/ppskit/net/http/d$a;)V

    return-object v0
.end method

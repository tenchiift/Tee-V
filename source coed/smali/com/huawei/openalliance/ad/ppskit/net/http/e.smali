###### Class com.huawei.openalliance.ad.ppskit.net.http.e (com.huawei.openalliance.ad.ppskit.net.http.e)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/e;
.super Ljava/lang/Object;


# instance fields
.field final a:Ljava/lang/String;

.field final b:Ljava/lang/String;

.field final c:I

.field final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final f:Ljava/lang/String;

.field final g:Z

.field final h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->a:Ljava/lang/String;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->b:Ljava/lang/String;

    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->c:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c:I

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->d:Ljava/util/List;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->d:Ljava/util/List;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->e:Ljava/util/List;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->f:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->f:Ljava/lang/String;

    iget-boolean v0, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->g:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->g:Z

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->h:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->g:Z

    return v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->h:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c:I

    if-lez v1, :cond_22

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_22
    const/16 v1, 0x2f

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->d:Ljava/util/List;

    const/4 v3, 0x0

    if-eqz v2, :cond_44

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x0

    :goto_31
    if-ge v4, v2, :cond_44

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->d:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_31

    :cond_44
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/StringBuilder;C)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->e:Ljava/util/List;

    if-eqz v1, :cond_6e

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_6e

    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_56
    const/16 v2, 0x26

    if-ge v3, v1, :cond_6b

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->e:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_56

    :cond_6b
    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/StringBuilder;C)V

    :cond_6e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->f:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_80

    const/16 v1, 0x23

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_80
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Landroid/net/Uri;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.net.http.e.a (com.huawei.openalliance.ad.ppskit.net.http.e$a)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final i:Ljava/lang/String; = "HttpUrl.Builder"


# instance fields
.field a:Ljava/lang/String;

.field b:Ljava/lang/String;

.field c:I

.field final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field f:Ljava/lang/String;

.field g:Z

.field h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->d:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->g:Z

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/net/http/e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->d:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    if-nez p1, :cond_14

    return-void

    :cond_14
    iget-boolean v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->g:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->g:Z

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->h:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->h:Ljava/lang/String;

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->a:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a:Ljava/lang/String;

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->b:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->b:Ljava/lang/String;

    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->c:I

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->d:Ljava/util/List;

    if-eqz v1, :cond_2f

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2f
    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->e:Ljava/util/List;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->d:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->g:Z

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p0

    :cond_7
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->h:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->b:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->c:I

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->d:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2a
    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedQuery()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_48

    const-string v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_3c
    if-ge v2, v1, :cond_48

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    aget-object v4, v0, v2

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_48
    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedFragment()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->f:Ljava/lang/String;

    return-object p0
.end method

.method public a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;"
        }
    .end annotation

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->e:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_7
    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;-><init>(Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;)V

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ul (com.huawei.openalliance.ad.ppskit.ul)
.class public Lcom/huawei/openalliance/ad/ppskit/ul;
.super Ljava/lang/Object;


# instance fields
.field private final a:I

.field private final b:I

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/Integer;

.field private final e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

.field private final f:Ljava/lang/String;

.field private g:Ljava/lang/Long;

.field private final h:Ljava/lang/Boolean;

.field private final i:I

.field private final j:I

.field private final k:I

.field private l:I

.field private m:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ul$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->l:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->m:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->a:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->b:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->c(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->c:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->d(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->d:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->e(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->f(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->f:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->g(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->g:Ljava/lang/Long;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->h(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->h:Ljava/lang/Boolean;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->i(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->i:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->j(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->j:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->k(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->k:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->l(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->l:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->m(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->m:Z

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->g:Ljava/lang/Long;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->m:Z

    return-void
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->m:Z

    return v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->a:I

    return v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->b:I

    return v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->c:Ljava/lang/String;

    return-object v0
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->d:Ljava/lang/Integer;

    return-object v0
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->f:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->g:Ljava/lang/Long;

    return-object v0
.end method

.method public i()Ljava/lang/Boolean;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->h:Ljava/lang/Boolean;

    return-object v0
.end method

.method public j()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->i:I

    return v0
.end method

.method public k()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->j:I

    return v0
.end method

.method public l()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->k:I

    return v0
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul;->l:I

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ul.a (com.huawei.openalliance.ad.ppskit.ul$a)
.class public Lcom/huawei/openalliance/ad/ppskit/ul$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/Integer;

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/Long;

.field private h:Ljava/lang/Boolean;

.field private i:I

.field private j:I

.field private k:I

.field private l:I

.field private m:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->f:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->g:Ljava/lang/Long;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->h:Ljava/lang/Boolean;

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->i:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->j:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->k:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->l:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->m:Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a:I

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b:I

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->f:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Long;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->g:Ljava/lang/Long;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Ljava/lang/Boolean;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->h:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->i:I

    return p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->j:I

    return p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->k:I

    return p0
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/ul$a;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->l:I

    return p0
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/ul$a;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->m:Z

    return p0
.end method


# virtual methods
.method public a(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a:I

    return-object p0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object p0
.end method

.method public a(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->h:Ljava/lang/Boolean;

    return-object p0
.end method

.method public a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method public a(Ljava/lang/Long;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->g:Ljava/lang/Long;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method public a(Z)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->m:Z

    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/ul;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ul;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ul;-><init>(Lcom/huawei/openalliance/ad/ppskit/ul$a;)V

    return-object v0
.end method

.method public b(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b:I

    return-object p0
.end method

.method public b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->f:Ljava/lang/String;

    return-object p0
.end method

.method public c(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->i:I

    return-object p0
.end method

.method public d(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->j:I

    return-object p0
.end method

.method public e(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->k:I

    return-object p0
.end method

.method public f(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ul$a;->l:I

    return-object p0
.end method

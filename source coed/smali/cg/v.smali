###### Class cg.v (cg.v)
.class public final Lcg/v;
.super Lcg/r;


# instance fields
.field public final b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;)V
    .registers 3

    sget-object v0, Lcg/r$a;->e:Lcg/r$a;

    invoke-direct {p0, v0}, Lcg/r;-><init>(Lcg/r$a;)V

    iput-object p1, p0, Lcg/v;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Loe/a;)V
    .registers 11

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Loe/i;->k(B)V

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Loe/i;->k(B)V

    iget-object v0, p0, Lcg/v;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Loe/i;->h(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v1, :cond_4f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcg/v$a;

    iget-object v5, v4, Lcg/v$a;->a:Ljava/lang/String;

    invoke-virtual {p1, v5}, Loe/i;->u(Ljava/lang/String;)V

    iget-byte v5, v4, Lcg/v$a;->b:B

    invoke-virtual {p1, v5}, Loe/i;->k(B)V

    iget-wide v5, v4, Lcg/v$a;->c:J

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    long-to-int v6, v5

    invoke-virtual {p1, v6}, Loe/i;->m(I)V

    iget v5, v4, Lcg/v$a;->d:I

    int-to-short v5, v5

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-short v5, v5

    invoke-virtual {p1, v5}, Loe/i;->s(S)V

    iget v5, v4, Lcg/v$a;->e:I

    invoke-virtual {p1, v5}, Loe/i;->m(I)V

    iget-object v4, v4, Lcg/v$a;->f:Lfg/c;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1, v4, v5}, Lfg/d;->b(Loe/i;Lfg/c;Ljava/lang/StringBuilder;)V

    goto :goto_17

    :cond_4f
    return-void
.end method

###### Class cg.v.a (cg.v$a)
.class public final Lcg/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:B

.field public final c:J

.field public final d:I

.field public final e:I

.field public final f:Lfg/c;


# direct methods
.method public constructor <init>(Ljava/lang/String;BJIILfg/c;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/v$a;->a:Ljava/lang/String;

    iput-byte p2, p0, Lcg/v$a;->b:B

    iput-wide p3, p0, Lcg/v$a;->c:J

    iput p5, p0, Lcg/v$a;->d:I

    iput p6, p0, Lcg/v$a;->e:I

    iput-object p7, p0, Lcg/v$a;->f:Lfg/c;

    return-void
.end method

###### Class z2.v (z2.v)
.class public final Lz2/v;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f;


# instance fields
.field public final a:Lz2/r;

.field public final b:Lh3/l;

.field public final c:Z


# direct methods
.method public constructor <init>(Lz2/r;Lh3/l;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2/v;->a:Lz2/r;

    iput-object p2, p0, Lz2/v;->b:Lh3/l;

    iput-boolean p3, p0, Lz2/v;->c:Z

    return-void
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lz2/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Ldh/g;

    const/16 v1, 0x10

    invoke-direct {v0, p0, v1}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    check-cast p1, Lic/c;

    invoke-static {v0, p1}, Lh3/k;->e(Lpc/a;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class z2.v.a (z2.v$a)
.class public final Lz2/v$a;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Z


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lz2/v$a;->a:Z

    return-void
.end method


# virtual methods
.method public final a(Lc3/m;Lh3/l;)Lz2/f;
    .registers 15

    iget-object v0, p1, Lc3/m;->b:Ljava/lang/String;

    iget-object p1, p1, Lc3/m;->a:Lz2/r;

    const-string v1, "image/svg+xml"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_57

    invoke-virtual {p1}, Lz2/r;->h()Lvd/g;

    move-result-object v1

    sget-object v0, Lz2/u;->b:Lvd/h;

    const-wide/16 v2, 0x0

    invoke-interface {v1, v2, v3, v0}, Lvd/g;->M(JLvd/h;)Z

    move-result v0

    if-eqz v0, :cond_55

    sget-object v0, Lz2/u;->a:Lvd/h;

    iget-object v4, v0, Lvd/h;->a:[B

    array-length v5, v4

    if-lez v5, :cond_4d

    const/4 v5, 0x0

    aget-byte v5, v4, v5

    array-length v4, v4

    int-to-long v6, v4

    const-wide/16 v8, 0x400

    sub-long/2addr v8, v6

    move-wide v3, v2

    :goto_2a
    const-wide/16 v10, -0x1

    cmp-long v2, v3, v8

    if-gez v2, :cond_47

    move v2, v5

    move-wide v5, v8

    invoke-interface/range {v1 .. v6}, Lvd/g;->indexOf(BJJ)J

    move-result-wide v3

    cmp-long v7, v3, v10

    if-eqz v7, :cond_48

    invoke-interface {v1, v3, v4, v0}, Lvd/g;->M(JLvd/h;)Z

    move-result v7

    if-eqz v7, :cond_41

    goto :goto_48

    :cond_41
    const-wide/16 v7, 0x1

    add-long/2addr v3, v7

    move-wide v8, v5

    move v5, v2

    goto :goto_2a

    :cond_47
    move-wide v3, v10

    :cond_48
    :goto_48
    cmp-long v0, v3, v10

    if-eqz v0, :cond_55

    goto :goto_57

    :cond_4d
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "bytes is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_55
    const/4 p1, 0x0

    return-object p1

    :cond_57
    :goto_57
    new-instance v0, Lz2/v;

    iget-boolean v1, p0, Lz2/v$a;->a:Z

    invoke-direct {v0, p1, p2, v1}, Lz2/v;-><init>(Lz2/r;Lh3/l;Z)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_3

    goto :goto_f

    :cond_3
    instance-of v0, p1, Lz2/v$a;

    if-eqz v0, :cond_11

    check-cast p1, Lz2/v$a;

    iget-boolean p1, p1, Lz2/v$a;->a:Z

    iget-boolean v0, p0, Lz2/v$a;->a:Z

    if-ne v0, p1, :cond_11

    :goto_f
    const/4 p1, 0x1

    return p1

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-boolean v0, p0, Lz2/v$a;->a:Z

    if-eqz v0, :cond_7

    const/16 v0, 0x4cf

    return v0

    :cond_7
    const/16 v0, 0x4d5

    return v0
.end method

###### Class z2.o (z2.o)
.class public final Lz2/o;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f;


# instance fields
.field public final a:Lz2/r;

.field public final b:Lh3/l;


# direct methods
.method public constructor <init>(Lz2/r;Lh3/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2/o;->a:Lz2/r;

    iput-object p2, p0, Lz2/o;->b:Lh3/l;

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

    new-instance v0, Lah/u3;

    const/16 v1, 0xf

    invoke-direct {v0, p0, v1}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    check-cast p1, Lic/c;

    invoke-static {v0, p1}, Lh3/k;->e(Lpc/a;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class z2.o.a (z2.o$a)
.class public final Lz2/o$a;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final a(Lc3/m;Lh3/l;)Lz2/f;
    .registers 7

    iget-object v0, p1, Lc3/m;->a:Lz2/r;

    invoke-virtual {v0}, Lz2/r;->h()Lvd/g;

    move-result-object v0

    sget-object v1, Lz2/n;->b:Lvd/h;

    const-wide/16 v2, 0x0

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v1

    if-nez v1, :cond_1b

    sget-object v1, Lz2/n;->a:Lvd/h;

    invoke-interface {v0, v2, v3, v1}, Lvd/g;->M(JLvd/h;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    return-object p1

    :cond_1b
    :goto_1b
    new-instance v0, Lz2/o;

    iget-object p1, p1, Lc3/m;->a:Lz2/r;

    invoke-direct {v0, p1, p2}, Lz2/o;-><init>(Lz2/r;Lh3/l;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Lz2/o$a;

    return p1
.end method

.method public final hashCode()I
    .registers 2

    const-class v0, Lz2/o$a;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

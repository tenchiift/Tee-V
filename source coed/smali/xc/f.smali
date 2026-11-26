###### Class xc.f (xc.f)
.class public final Lxc/f;
.super Ljava/lang/Object;

# interfaces
.implements Lxc/e;


# instance fields
.field public final a:Ljava/util/regex/Matcher;

.field public final b:Ljava/lang/CharSequence;

.field public c:Lxc/f$a;


# direct methods
.method public constructor <init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxc/f;->a:Ljava/util/regex/Matcher;

    iput-object p2, p0, Lxc/f;->b:Ljava/lang/CharSequence;

    new-instance p1, Lxc/f$b;

    invoke-direct {p1, p0}, Lxc/f$b;-><init>(Lxc/f;)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lxc/f;->c:Lxc/f$a;

    if-nez v0, :cond_b

    new-instance v0, Lxc/f$a;

    invoke-direct {v0, p0}, Lxc/f$a;-><init>(Lxc/f;)V

    iput-object v0, p0, Lxc/f;->c:Lxc/f$a;

    :cond_b
    iget-object v0, p0, Lxc/f;->c:Lxc/f$a;

    return-object v0
.end method

.method public final b()Luc/f;
    .registers 3

    iget-object v0, p0, Lxc/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-static {v1, v0}, Luc/j;->w(II)Luc/f;

    move-result-object v0

    return-object v0
.end method

###### Class xc.f.a (xc.f$a)
.class public final Lxc/f$a;
.super Ldc/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldc/d<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lxc/f;


# direct methods
.method public constructor <init>(Lxc/f;)V
    .registers 2

    iput-object p1, p0, Lxc/f$a;->a:Lxc/f;

    invoke-direct {p0}, Ldc/d;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge contains(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    check-cast p1, Ljava/lang/String;

    invoke-super {p0, p1}, Ldc/b;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lxc/f$a;->a:Lxc/f;

    iget-object v0, v0, Lxc/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_c

    const-string p1, ""

    :cond_c
    return-object p1
.end method

.method public final getSize()I
    .registers 2

    iget-object v0, p0, Lxc/f$a;->a:Lxc/f;

    iget-object v0, v0, Lxc/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final bridge indexOf(Ljava/lang/Object;)I
    .registers 3

    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    check-cast p1, Ljava/lang/String;

    invoke-super {p0, p1}, Ldc/d;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final bridge lastIndexOf(Ljava/lang/Object;)I
    .registers 3

    instance-of v0, p1, Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    check-cast p1, Ljava/lang/String;

    invoke-super {p0, p1}, Ldc/d;->lastIndexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

###### Class xc.f.b (xc.f$b)
.class public final Lxc/f$b;
.super Ldc/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldc/b<",
        "Lxc/d;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lxc/f;


# direct methods
.method public constructor <init>(Lxc/f;)V
    .registers 2

    iput-object p1, p0, Lxc/f$b;->a:Lxc/f;

    invoke-direct {p0}, Ldc/b;-><init>()V

    return-void
.end method


# virtual methods
.method public final bridge contains(Ljava/lang/Object;)Z
    .registers 3

    if-nez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_6

    :cond_4
    instance-of v0, p1, Lxc/d;

    :goto_6
    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lxc/d;

    invoke-super {p0, p1}, Ldc/b;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final getSize()I
    .registers 2

    iget-object v0, p0, Lxc/f$b;->a:Lxc/f;

    iget-object v0, v0, Lxc/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final isEmpty()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lxc/d;",
            ">;"
        }
    .end annotation

    new-instance v0, Luc/f;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Luc/d;-><init>(III)V

    new-instance v1, Ldc/r;

    invoke-direct {v1, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v0, Llh/s;

    const/4 v2, 0x3

    invoke-direct {v0, p0, v2}, Llh/s;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lwc/t;

    invoke-direct {v2, v1, v0}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    new-instance v0, Lwc/t$a;

    invoke-direct {v0, v2}, Lwc/t$a;-><init>(Lwc/t;)V

    return-object v0
.end method

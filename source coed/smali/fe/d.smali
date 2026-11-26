###### Class fe.d (fe.d)
.class public abstract Lfe/d;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/lang/String;
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lfe/d;

    if-eqz v0, :cond_16

    check-cast p1, Lfe/d;

    invoke-virtual {p1}, Lfe/d;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lfe/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    invoke-virtual {p0}, Lfe/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lfe/d;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.a (fe.d$a)
.class public final Lfe/d$a;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/Exception;

.field public final d:Lle/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lae/b$a;Lle/u;Ljava/lang/Exception;)V
    .registers 4

    invoke-direct {p0}, Lfe/d;-><init>()V

    iget-byte p1, p1, Lae/b$a;->a:B

    iput p1, p0, Lfe/d$a;->a:I

    const-string p1, "DS"

    iput-object p1, p0, Lfe/d$a;->b:Ljava/lang/String;

    iput-object p2, p0, Lfe/d$a;->d:Lle/u;

    iput-object p3, p0, Lfe/d$a;->c:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lfe/d$a;->d:Lle/u;

    iget-object v0, v0, Lle/u;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfe/d$a;->c:Ljava/lang/Exception;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lfe/d$a;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " algorithm "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lfe/d$a;->a:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " threw exception while verifying "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-static {v2, v0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.b (fe.d$b)
.class public final Lfe/d$b;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lle/u$b;

.field public final c:Lle/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(BLle/u$b;Lle/u;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B",
            "Lle/u$b;",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lfe/d;-><init>()V

    and-int/lit16 p1, p1, 0xff

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lfe/d$b;->a:Ljava/lang/String;

    iput-object p2, p0, Lfe/d$b;->b:Lle/u$b;

    iput-object p3, p0, Lfe/d$b;->c:Lle/u;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lfe/d$b;->b:Lle/u$b;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfe/d$b;->c:Lle/u;

    iget-object v1, v1, Lle/u;->a:Lde/a;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " algorithm "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lfe/d$b;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " required to verify "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is unknown or not supported by platform"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.c (fe.d$c)
.class public final Lfe/d$c;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Lle/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lle/u<",
            "Lle/f;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lle/u;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lle/u<",
            "Lle/f;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$c;->a:Lle/u;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lfe/d$c;->a:Lle/u;

    iget-object v0, v0, Lle/u;->a:Lde/a;

    iget-object v0, v0, Lde/a;->a:Ljava/lang/String;

    const-string v1, "Zone "

    const-string v2, " is in list of known SEPs, but DNSKEY from response mismatches!"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.C0227d (fe.d$d)
.class public final Lfe/d$d;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# instance fields
.field public final a:Lce/b;

.field public final b:Lle/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lce/b;Lle/u;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lce/b;",
            "Lle/u<",
            "+",
            "Lle/h;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$d;->a:Lce/b;

    iput-object p2, p0, Lfe/d$d;->b:Lle/u;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lfe/d$d;->b:Lle/u;

    iget-object v0, v0, Lle/u;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lfe/d$d;->a:Lce/b;

    iget-object v2, v1, Lce/b;->b:Lle/u$b;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lce/b;->a:Lde/a;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, " does nat match question for "

    const-string v4, " at "

    const-string v5, "NSEC "

    invoke-static {v5, v0, v3, v2, v4}, La0/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.e (fe.d$e)
.class public final Lfe/d$e;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# instance fields
.field public final a:Lce/b;

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lle/s;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lce/b;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$e;->a:Lce/b;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lfe/d$e;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lfe/d$e;->a:Lce/b;

    iget-object v1, v0, Lce/b;->b:Lle/u$b;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lce/b;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "No currently active signatures were attached to answer on question for "

    const-string v3, " at "

    invoke-static {v2, v1, v3, v0}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.f (fe.d$f)
.class public final Lfe/d$f;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    const-string v0, "No secure entry point was found for the root zone (\"Did you forget to configure a root SEP?\")"

    return-object v0
.end method

###### Class fe.d.g (fe.d$g)
.class public final Lfe/d$g;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public final a:Lde/a;


# direct methods
.method public constructor <init>(Lde/a;)V
    .registers 2

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$g;->a:Lde/a;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lfe/d$g;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "No secure entry point was found for zone "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.h (fe.d$h)
.class public final Lfe/d$h;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public final a:Lce/b;


# direct methods
.method public constructor <init>(Lce/b;)V
    .registers 2

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$h;->a:Lce/b;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lfe/d$h;->a:Lce/b;

    iget-object v1, v0, Lce/b;->b:Lle/u$b;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lce/b;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "No signatures were attached to answer on question for "

    const-string v3, " at "

    invoke-static {v2, v1, v3, v0}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class fe.d.i (fe.d$i)
.class public final Lfe/d$i;
.super Lfe/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "i"
.end annotation


# instance fields
.field public final a:Lde/a;


# direct methods
.method public constructor <init>(Lde/a;)V
    .registers 2

    invoke-direct {p0}, Lfe/d;-><init>()V

    iput-object p1, p0, Lfe/d$i;->a:Lde/a;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lfe/d$i;->a:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "No trust anchor was found for zone "

    const-string v2, ". Try enabling DLV"

    invoke-static {v1, v0, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

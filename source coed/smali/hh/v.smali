###### Class hh.v (hh.v)
.class public final Lhh/v;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lng/e;


# direct methods
.method public constructor <init>(Lng/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/v;->a:Lng/e;

    return-void
.end method

###### Class hh.v.a (hh.v$a)
.class public final Lhh/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/String;

.field public final d:Lcc/n;


# direct methods
.method public constructor <init>(Lhh/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lhh/v$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lhh/v$a;->b:Ljava/lang/Object;

    iput-object p4, p0, Lhh/v$a;->c:Ljava/lang/String;

    new-instance p2, Lah/z0;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p0, p1}, Lah/z0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance p1, Lcc/n;

    invoke-direct {p1, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p1, p0, Lhh/v$a;->d:Lcc/n;

    return-void
.end method


# virtual methods
.method public final a()D
    .registers 3

    iget-object v0, p0, Lhh/v$a;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

###### Class hh.v.b (hh.v$b)
.class public final Lhh/v$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/v$b;->a:Ljava/lang/String;

    iput-object p2, p0, Lhh/v$b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    const-class v1, Lhh/v$b;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const/4 p1, 0x0

    return p1

    :cond_16
    check-cast p1, Lhh/v$b;

    iget-object p1, p1, Lhh/v$b;->b:Ljava/lang/String;

    iget-object v0, p0, Lhh/v$b;->b:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lhh/v$b;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

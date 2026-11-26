###### Class q9.j0 (q9.j0)
.class public final Lq9/j0;
.super Lq9/k0;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final a:Lq9/j0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lq9/j0;

    invoke-direct {v0}, Lq9/k0;-><init>()V

    sput-object v0, Lq9/j0;->a:Lq9/j0;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/lang/Comparable;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final k()Lq9/k0;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S::",
            "Ljava/lang/Comparable;",
            ">()",
            "Lq9/k0<",
            "TS;>;"
        }
    .end annotation

    sget-object v0, Lq9/o0;->a:Lq9/o0;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Ordering.natural()"

    return-object v0
.end method

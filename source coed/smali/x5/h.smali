###### Class x5.h (x5.h)
.class public final synthetic Lx5/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lx5/i$f;


# direct methods
.method public synthetic constructor <init>(Lx5/i$f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx5/h;->a:Lx5/i$f;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Lx5/h;->a:Lx5/i$f;

    invoke-interface {v0, p2}, Lx5/i$f;->a(Ljava/lang/Object;)I

    move-result p2

    invoke-interface {v0, p1}, Lx5/i$f;->a(Ljava/lang/Object;)I

    move-result p1

    sub-int/2addr p2, p1

    return p2
.end method

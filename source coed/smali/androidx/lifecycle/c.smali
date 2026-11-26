###### Class androidx.lifecycle.c (androidx.lifecycle.c)
.class public final Landroidx/lifecycle/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# instance fields
.field public final a:[Landroidx/lifecycle/g;


# direct methods
.method public constructor <init>([Landroidx/lifecycle/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/lifecycle/c;->a:[Landroidx/lifecycle/g;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 6

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object p1, p0, Landroidx/lifecycle/c;->a:[Landroidx/lifecycle/g;

    array-length p2, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_a
    if-ge v1, p2, :cond_14

    aget-object v2, p1, v1

    invoke-interface {v2}, Landroidx/lifecycle/g;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_14
    array-length p2, p1

    :goto_15
    if-ge v0, p2, :cond_1f

    aget-object v1, p1, v0

    invoke-interface {v1}, Landroidx/lifecycle/g;->a()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_1f
    return-void
.end method

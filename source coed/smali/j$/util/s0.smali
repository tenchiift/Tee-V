###### Class j$.util.s0 (j$.util.s0)
.class public final Lj$/util/s0;
.super Lj$/util/r1;


# instance fields
.field public final synthetic f:Ljava/util/SortedSet;


# direct methods
.method public constructor <init>(Ljava/util/SortedSet;Ljava/util/Collection;)V
    .registers 3

    iput-object p1, p0, Lj$/util/s0;->f:Ljava/util/SortedSet;

    const/16 p1, 0x15

    invoke-direct {p0, p1, p2}, Lj$/util/r1;-><init>(ILjava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public final getComparator()Ljava/util/Comparator;
    .registers 2

    iget-object v0, p0, Lj$/util/s0;->f:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/SortedSet;->comparator()Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

###### Class fe.c (fe.c)
.class public final Lfe/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lee/c;

.field public final b:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lfe/d;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lee/c;Ljava/util/HashSet;Ljava/util/HashSet;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfe/c;->a:Lee/c;

    invoke-static {p2}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    invoke-static {p3}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Lfe/c;->b:Ljava/util/Set;

    return-void
.end method

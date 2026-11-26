###### Class wc.p (wc.p)
.class public final Lwc/p;
.super Ljava/lang/Object;

# interfaces
.implements Lwc/h;


# instance fields
.field public final synthetic a:Ldc/r;

.field public final synthetic b:Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;


# direct methods
.method public constructor <init>(Ldc/r;Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwc/p;->a:Ldc/r;

    iput-object p2, p0, Lwc/p;->b:Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lwc/p;->a:Ldc/r;

    invoke-static {v0}, Lwc/q;->G(Lwc/h;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lwc/p;->b:Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;

    invoke-static {v0, v1}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

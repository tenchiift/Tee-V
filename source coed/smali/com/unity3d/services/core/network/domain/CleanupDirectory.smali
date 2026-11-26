###### Class com.unity3d.services.core.network.domain.CleanupDirectory (com.unity3d.services.core.network.domain.CleanupDirectory)
.class public final Lcom/unity3d/services/core/network/domain/CleanupDirectory;
.super Ljava/lang/Object;


# instance fields
.field private final logger:Lcom/unity3d/ads/core/log/Logger;


# direct methods
.method public constructor <init>(Lcom/unity3d/ads/core/log/Logger;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/services/core/network/domain/CleanupDirectory;->logger:Lcom/unity3d/ads/core/log/Logger;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/io/File;IJ)V
    .registers 17

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_fa

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_fa

    :cond_e
    new-instance v0, Lnc/b;

    sget-object v1, Lnc/c;->a:Lnc/c;

    invoke-direct {v0, p1, v1}, Lnc/b;-><init>(Ljava/io/File;Lnc/c;)V

    sget-object p1, Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$cachedFiles$1;->INSTANCE:Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$cachedFiles$1;

    invoke-static {v0, p1}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object p1

    new-instance v0, Lwc/f$a;

    invoke-direct {v0, p1}, Lwc/f$a;-><init>(Lwc/f;)V

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_23
    invoke-virtual {v0}, Lwc/f$a;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_35

    invoke-virtual {v0}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v3, v5

    goto :goto_23

    :cond_35
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Lwc/f$a;

    invoke-direct {v8, p1}, Lwc/f$a;-><init>(Lwc/f;)V

    :goto_48
    invoke-virtual {v8}, Lwc/f$a;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_66

    invoke-virtual {v8}, Lwc/f$a;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v9, p1

    check-cast v9, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    add-long/2addr v9, p3

    cmp-long v11, v9, v5

    if-gez v11, :cond_62

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_48

    :cond_62
    invoke-virtual {v7, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_48

    :cond_66
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_6c
    if-ge v6, p1, :cond_7c

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v1, v8

    goto :goto_6c

    :cond_7c
    sub-long/2addr v3, v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_81
    if-ge v5, p1, :cond_8f

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v5, v5, 0x1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_81

    :cond_8f
    const/high16 p1, 0x100000

    mul-int p2, p2, p1

    int-to-long p1, p2

    cmp-long v0, v3, p1

    if-lez v0, :cond_f9

    new-instance v0, Ldc/r;

    invoke-direct {v0, v7}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v1, Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;

    invoke-direct {v1}, Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;-><init>()V

    new-instance v2, Lwc/p;

    invoke-direct {v2, v0, v1}, Lwc/p;-><init>(Ldc/r;Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;)V

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Lcc/j;

    sget-object v3, Ldc/u;->a:Ldc/u;

    invoke-direct {v1, v0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$additionalFiles$2;->INSTANCE:Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$additionalFiles$2;

    new-instance v3, Lwc/o;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v2, v0, v4}, Lwc/o;-><init>(Lcc/j;Lwc/p;Lpc/p;Lgc/d;)V

    invoke-static {v3}, Lag/w;->i(Lpc/p;)Lwc/i;

    move-result-object v0

    :cond_be
    invoke-virtual {v0}, Lwc/i;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d8

    invoke-virtual {v0}, Lwc/i;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcc/j;

    iget-object v2, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    cmp-long v5, v2, p1

    if-gtz v5, :cond_be

    move-object v4, v1

    :cond_d8
    check-cast v4, Lcc/j;

    if-eqz v4, :cond_e3

    iget-object p1, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_e3

    move-object v7, p1

    :cond_e3
    check-cast v7, Ljava/lang/Iterable;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_f9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    goto :goto_e9

    :cond_f9
    return-void

    :cond_fa
    :goto_fa
    iget-object p2, p0, Lcom/unity3d/services/core/network/domain/CleanupDirectory;->logger:Lcom/unity3d/ads/core/log/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Directory does not exist or is not a directory: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", nothing to clean up."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/unity3d/ads/core/log/Logger;->debug(Ljava/lang/String;)V

    return-void
.end method

###### Class com.unity3d.services.core.network.domain.CleanupDirectory$invoke$$inlined$sortedBy$1 (com.unity3d.services.core.network.domain.CleanupDirectory$invoke$$inlined$sortedBy$1)
.class public final Lcom/unity3d/services/core/network/domain/CleanupDirectory$invoke$$inlined$sortedBy$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

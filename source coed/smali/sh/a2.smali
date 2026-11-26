###### Class sh.a2 (sh.a2)
.class public final Lsh/a2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcc/o<",
            "Ljava/lang/String;",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Lcc/o;

    new-instance v1, Lcc/j;

    const v2, 0x7f0a0e81

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0d018e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lah/r1;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, Lah/r1;-><init>(I)V

    const-string v3, "list"

    invoke-direct {v0, v3, v1, v2}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, Lcc/o;

    new-instance v2, Lcc/j;

    const v3, 0x7f0a0e7f

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v4, 0x7f0d018c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lfh/e;

    const/16 v6, 0xd

    invoke-direct {v5, v6}, Lfh/e;-><init>(I)V

    const-string v7, "edget2"

    invoke-direct {v1, v7, v2, v5}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lcc/o;

    new-instance v5, Lcc/j;

    const v7, 0x7f0a0e7e

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const v8, 0x7f0d018b

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lah/w;

    const/16 v10, 0x12

    invoke-direct {v9, v10}, Lah/w;-><init>(I)V

    const-string v10, "edget"

    invoke-direct {v2, v10, v5, v9}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lcc/o;

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v10, Lag/d0;

    invoke-direct {v10, v6}, Lag/d0;-><init>(I)V

    const-string v11, "grid"

    invoke-direct {v5, v11, v9, v10}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v9, Lcc/o;

    new-instance v10, Lcc/j;

    invoke-direct {v10, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lag/e0;

    const/16 v8, 0x10

    invoke-direct {v7, v8}, Lag/e0;-><init>(I)V

    const-string v8, "edgeb"

    invoke-direct {v9, v8, v10, v7}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v7, Lcc/o;

    new-instance v8, Lcc/j;

    invoke-direct {v8, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lah/z;

    const/16 v4, 0xe

    invoke-direct {v3, v4}, Lah/z;-><init>(I)V

    const-string v4, "edgeb2"

    invoke-direct {v7, v4, v8, v3}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Lcc/o;

    new-instance v4, Lcc/j;

    const v8, 0x7f0a0e80

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const v10, 0x7f0d018d

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {v4, v8, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v8, Lah/q2;

    invoke-direct {v8, v6}, Lah/q2;-><init>(I)V

    const-string v6, "edgeb3"

    invoke-direct {v3, v6, v4, v8}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x7

    new-array v4, v4, [Lcc/o;

    const/4 v6, 0x0

    aput-object v0, v4, v6

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v5, v4, v0

    const/4 v0, 0x4

    aput-object v9, v4, v0

    const/4 v0, 0x5

    aput-object v7, v4, v0

    const/4 v0, 0x6

    aput-object v3, v4, v0

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lsh/a2;->a:Ljava/util/List;

    return-void
.end method

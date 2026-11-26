###### Class ng.j (ng.j)
.class public final enum Lng/j;
.super Ljava/lang/Enum;


# static fields
.field public static final c:Lcc/n;

.field public static final enum d:Lng/j;

.field public static final enum e:Lng/j;

.field public static final enum f:Lng/j;

.field public static final enum g:Lng/j;

.field public static final enum h:Lng/j;

.field public static final enum i:Lng/j;

.field public static final enum j:Lng/j;

.field public static final enum k:Lng/j;

.field public static final enum l:Lng/j;

.field public static final enum m:Lng/j;

.field public static final enum n:Lng/j;

.field public static final enum o:Lng/j;

.field public static final synthetic p:[Lng/j;


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .registers 26

    new-instance v0, Lng/j;

    const-string v1, "DeferredGroup"

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lng/j;->d:Lng/j;

    new-instance v1, Lng/j;

    const-string v4, "SymlinkGroup"

    const/4 v5, 0x1

    const/4 v6, 0x2

    invoke-direct {v1, v4, v5, v6}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lng/j;->e:Lng/j;

    new-instance v4, Lng/j;

    const-string v7, "Group"

    invoke-direct {v4, v7, v6, v3}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v4, Lng/j;->f:Lng/j;

    new-instance v7, Lng/j;

    const-string v8, "Show"

    invoke-direct {v7, v8, v3, v3}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v7, Lng/j;->g:Lng/j;

    new-instance v8, Lng/j;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "Suggest"

    const/4 v11, 0x4

    invoke-direct {v8, v10, v11, v5, v9}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    sput-object v8, Lng/j;->h:Lng/j;

    new-instance v9, Lng/j;

    const/4 v10, 0x5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const-string v13, "All"

    invoke-direct {v9, v13, v10, v5, v12}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    sput-object v9, Lng/j;->i:Lng/j;

    new-instance v12, Lng/j;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "Favorite"

    const/4 v15, 0x6

    invoke-direct {v12, v14, v15, v5, v13}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    sput-object v12, Lng/j;->j:Lng/j;

    new-instance v13, Lng/j;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v16, 0x0

    const-string v2, "RecentlyAdded"

    const/16 v17, 0x5

    const/4 v10, 0x7

    invoke-direct {v13, v2, v10, v5, v14}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    sput-object v13, Lng/j;->k:Lng/j;

    new-instance v2, Lng/j;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v18, 0x7

    const-string v10, "Discover"

    const/16 v19, 0x4

    const/16 v11, 0x8

    invoke-direct {v2, v10, v11, v5, v14}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    sput-object v2, Lng/j;->l:Lng/j;

    new-instance v10, Lng/j;

    const-string v14, "DiscoverTopRating"

    const/16 v20, 0x1

    const/16 v5, 0x9

    invoke-direct {v10, v14, v5, v6}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v10, Lng/j;->m:Lng/j;

    new-instance v14, Lng/j;

    const/16 v21, 0x9

    const-string v5, "DiscoverRandom"

    const/16 v22, 0x8

    const/16 v11, 0xa

    invoke-direct {v14, v5, v11, v6}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v14, Lng/j;->n:Lng/j;

    new-instance v5, Lng/j;

    const/16 v23, 0x2

    const-string v6, "SearchGroup"

    const/16 v24, 0xa

    const/16 v11, 0xb

    invoke-direct {v5, v6, v11, v3}, Lng/j;-><init>(Ljava/lang/String;II)V

    sput-object v5, Lng/j;->o:Lng/j;

    const/16 v6, 0xc

    const/16 v25, 0x3

    new-array v3, v6, [Lng/j;

    aput-object v0, v3, v16

    aput-object v1, v3, v20

    aput-object v4, v3, v23

    aput-object v7, v3, v25

    aput-object v8, v3, v19

    aput-object v9, v3, v17

    aput-object v12, v3, v15

    aput-object v13, v3, v18

    aput-object v2, v3, v22

    aput-object v10, v3, v21

    aput-object v14, v3, v24

    aput-object v5, v3, v11

    sput-object v3, Lng/j;->p:[Lng/j;

    new-instance v0, Lah/w;

    invoke-direct {v0, v6}, Lah/w;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lng/j;->c:Lcc/n;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;II)V
    .registers 5

    const/4 v0, 0x1

    and-int/2addr p3, v0

    if-eqz p3, :cond_5

    const/4 v0, 0x0

    :cond_5
    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lng/j;-><init>(Ljava/lang/String;IZLjava/lang/Integer;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjava/lang/Integer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/Integer;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-boolean p3, p0, Lng/j;->a:Z

    iput-object p4, p0, Lng/j;->b:Ljava/lang/Integer;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lng/j;
    .registers 2

    const-class v0, Lng/j;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lng/j;

    return-object p0
.end method

.method public static values()[Lng/j;
    .registers 1

    sget-object v0, Lng/j;->p:[Lng/j;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lng/j;

    return-object v0
.end method

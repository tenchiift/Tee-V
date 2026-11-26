###### Class z2.d (z2.d)
.class public final enum Lz2/d;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lz2/d;

.field public static final enum b:Lz2/d;

.field public static final enum c:Lz2/d;

.field public static final enum d:Lz2/d;

.field public static final synthetic e:[Lz2/d;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lz2/d;

    const-string v1, "MEMORY_CACHE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lz2/d;->a:Lz2/d;

    new-instance v1, Lz2/d;

    const-string v3, "MEMORY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz2/d;->b:Lz2/d;

    new-instance v3, Lz2/d;

    const-string v5, "DISK"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lz2/d;->c:Lz2/d;

    new-instance v5, Lz2/d;

    const-string v7, "NETWORK"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lz2/d;->d:Lz2/d;

    const/4 v7, 0x4

    new-array v7, v7, [Lz2/d;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lz2/d;->e:[Lz2/d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lz2/d;
    .registers 2

    const-class v0, Lz2/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz2/d;

    return-object p0
.end method

.method public static values()[Lz2/d;
    .registers 1

    sget-object v0, Lz2/d;->e:[Lz2/d;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz2/d;

    return-object v0
.end method

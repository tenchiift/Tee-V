###### Class z2.i (z2.i)
.class public final enum Lz2/i;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lz2/i;

.field public static final synthetic b:[Lz2/i;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lz2/i;

    const-string v1, "IGNORE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lz2/i;

    const-string v3, "RESPECT_PERFORMANCE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lz2/i;->a:Lz2/i;

    new-instance v3, Lz2/i;

    const-string v5, "RESPECT_ALL"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v5, 0x3

    new-array v5, v5, [Lz2/i;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lz2/i;->b:[Lz2/i;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lz2/i;
    .registers 2

    const-class v0, Lz2/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lz2/i;

    return-object p0
.end method

.method public static values()[Lz2/i;
    .registers 1

    sget-object v0, Lz2/i;->b:[Lz2/i;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lz2/i;

    return-object v0
.end method

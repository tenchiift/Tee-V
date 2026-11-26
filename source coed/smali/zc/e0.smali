###### Class zc.e0 (zc.e0)
.class public final enum Lzc/e0;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lzc/e0;

.field public static final enum b:Lzc/e0;

.field public static final enum c:Lzc/e0;

.field public static final enum d:Lzc/e0;

.field public static final synthetic e:[Lzc/e0;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lzc/e0;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lzc/e0;->a:Lzc/e0;

    new-instance v1, Lzc/e0;

    const-string v3, "LAZY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lzc/e0;->b:Lzc/e0;

    new-instance v3, Lzc/e0;

    const-string v5, "ATOMIC"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lzc/e0;->c:Lzc/e0;

    new-instance v5, Lzc/e0;

    const-string v7, "UNDISPATCHED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lzc/e0;->d:Lzc/e0;

    const/4 v7, 0x4

    new-array v7, v7, [Lzc/e0;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lzc/e0;->e:[Lzc/e0;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lzc/e0;
    .registers 2

    const-class v0, Lzc/e0;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lzc/e0;

    return-object p0
.end method

.method public static values()[Lzc/e0;
    .registers 1

    sget-object v0, Lzc/e0;->e:[Lzc/e0;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lzc/e0;

    return-object v0
.end method

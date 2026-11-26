###### Class zb.g (zb.g)
.class public final enum Lzb/g;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lzb/g;

.field public static final enum b:Lzb/g;

.field public static final enum c:Lzb/g;

.field public static final enum d:Lzb/g;

.field public static final enum e:Lzb/g;

.field public static final synthetic f:[Lzb/g;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Lzb/g;

    const-string v1, "POSITION_PROBE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lzb/g;->a:Lzb/g;

    new-instance v1, Lzb/g;

    const-string v3, "POSITION_ADJUST"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lzb/g;->b:Lzb/g;

    new-instance v3, Lzb/g;

    const-string v5, "TIMING_PATTERN"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lzb/g;->c:Lzb/g;

    new-instance v5, Lzb/g;

    const-string v7, "DEFAULT"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lzb/g;->d:Lzb/g;

    new-instance v7, Lzb/g;

    const-string v9, "MARGIN"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lzb/g;->e:Lzb/g;

    const/4 v9, 0x5

    new-array v9, v9, [Lzb/g;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lzb/g;->f:[Lzb/g;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lzb/g;
    .registers 2

    const-class v0, Lzb/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lzb/g;

    return-object p0
.end method

.method public static values()[Lzb/g;
    .registers 1

    sget-object v0, Lzb/g;->f:[Lzb/g;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lzb/g;

    return-object v0
.end method

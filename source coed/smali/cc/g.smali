###### Class cc.g (cc.g)
.class public final enum Lcc/g;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lcc/g;

.field public static final synthetic b:[Lcc/g;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcc/g;

    const-string v1, "SYNCHRONIZED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lcc/g;

    const-string v3, "PUBLICATION"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lcc/g;

    const-string v5, "NONE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcc/g;->a:Lcc/g;

    const/4 v5, 0x3

    new-array v5, v5, [Lcc/g;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcc/g;->b:[Lcc/g;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcc/g;
    .registers 2

    const-class v0, Lcc/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcc/g;

    return-object p0
.end method

.method public static values()[Lcc/g;
    .registers 1

    sget-object v0, Lcc/g;->b:[Lcc/g;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcc/g;

    return-object v0
.end method

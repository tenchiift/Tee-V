###### Class p3.c (p3.c)
.class public final enum Lp3/c;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lp3/c;

.field public static final enum b:Lp3/c;

.field public static final enum c:Lp3/c;

.field public static final synthetic d:[Lp3/c;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lp3/c;

    const-string v1, "DEFAULT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lp3/c;->a:Lp3/c;

    new-instance v1, Lp3/c;

    const-string v3, "VERY_LOW"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lp3/c;->b:Lp3/c;

    new-instance v3, Lp3/c;

    const-string v5, "HIGHEST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lp3/c;->c:Lp3/c;

    const/4 v5, 0x3

    new-array v5, v5, [Lp3/c;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lp3/c;->d:[Lp3/c;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lp3/c;
    .registers 2

    const-class v0, Lp3/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lp3/c;

    return-object p0
.end method

.method public static values()[Lp3/c;
    .registers 1

    sget-object v0, Lp3/c;->d:[Lp3/c;

    invoke-virtual {v0}, [Lp3/c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lp3/c;

    return-object v0
.end method

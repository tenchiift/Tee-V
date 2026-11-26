###### Class bd.a (bd.a)
.class public final enum Lbd/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lbd/a;

.field public static final enum b:Lbd/a;

.field public static final enum c:Lbd/a;

.field public static final synthetic d:[Lbd/a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lbd/a;

    const-string v1, "SUSPEND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lbd/a;->a:Lbd/a;

    new-instance v1, Lbd/a;

    const-string v3, "DROP_OLDEST"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lbd/a;->b:Lbd/a;

    new-instance v3, Lbd/a;

    const-string v5, "DROP_LATEST"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lbd/a;->c:Lbd/a;

    const/4 v5, 0x3

    new-array v5, v5, [Lbd/a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lbd/a;->d:[Lbd/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lbd/a;
    .registers 2

    const-class v0, Lbd/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lbd/a;

    return-object p0
.end method

.method public static values()[Lbd/a;
    .registers 1

    sget-object v0, Lbd/a;->d:[Lbd/a;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lbd/a;

    return-object v0
.end method

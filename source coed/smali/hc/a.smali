###### Class hc.a (hc.a)
.class public final enum Lhc/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lhc/a;

.field public static final enum b:Lhc/a;

.field public static final enum c:Lhc/a;

.field public static final synthetic d:[Lhc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lhc/a;

    const-string v1, "COROUTINE_SUSPENDED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lhc/a;->a:Lhc/a;

    new-instance v1, Lhc/a;

    const-string v3, "UNDECIDED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lhc/a;->b:Lhc/a;

    new-instance v3, Lhc/a;

    const-string v5, "RESUMED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lhc/a;->c:Lhc/a;

    const/4 v5, 0x3

    new-array v5, v5, [Lhc/a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lhc/a;->d:[Lhc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lhc/a;
    .registers 2

    const-class v0, Lhc/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lhc/a;

    return-object p0
.end method

.method public static values()[Lhc/a;
    .registers 1

    sget-object v0, Lhc/a;->d:[Lhc/a;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lhc/a;

    return-object v0
.end method

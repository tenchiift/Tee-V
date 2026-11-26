###### Class k3.a (k3.a)
.class public final enum Lk3/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lk3/a;

.field public static final enum b:Lk3/a;

.field public static final synthetic c:[Lk3/a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lk3/a;

    const-string v1, "UNCHANGED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk3/a;->a:Lk3/a;

    new-instance v1, Lk3/a;

    const-string v3, "TRANSLUCENT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lk3/a;

    const-string v5, "OPAQUE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lk3/a;->b:Lk3/a;

    const/4 v5, 0x3

    new-array v5, v5, [Lk3/a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lk3/a;->c:[Lk3/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk3/a;
    .registers 2

    const-class v0, Lk3/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk3/a;

    return-object p0
.end method

.method public static values()[Lk3/a;
    .registers 1

    sget-object v0, Lk3/a;->c:[Lk3/a;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk3/a;

    return-object v0
.end method

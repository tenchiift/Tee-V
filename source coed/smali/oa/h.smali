###### Class oa.h (oa.h)
.class public final enum Loa/h;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Loa/h;

.field public static final enum b:Loa/h;

.field public static final synthetic c:[Loa/h;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Loa/h;

    const-string v1, "NOT_DETECTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Loa/h;->a:Loa/h;

    new-instance v1, Loa/h;

    const-string v3, "UNKNOWN"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Loa/h;->b:Loa/h;

    const/4 v3, 0x2

    new-array v3, v3, [Loa/h;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Loa/h;->c:[Loa/h;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Loa/h;
    .registers 2

    const-class v0, Loa/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loa/h;

    return-object p0
.end method

.method public static values()[Loa/h;
    .registers 1

    sget-object v0, Loa/h;->c:[Loa/h;

    invoke-virtual {v0}, [Loa/h;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loa/h;

    return-object v0
.end method

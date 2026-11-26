###### Class k2.o (k2.o)
.class public final enum Lk2/o;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lk2/o;

.field public static final enum b:Lk2/o;

.field public static final synthetic c:[Lk2/o;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lk2/o;

    const-string v1, "RUN_AS_NON_EXPEDITED_WORK_REQUEST"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk2/o;->a:Lk2/o;

    new-instance v1, Lk2/o;

    const-string v3, "DROP_WORK_REQUEST"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lk2/o;->b:Lk2/o;

    const/4 v3, 0x2

    new-array v3, v3, [Lk2/o;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lk2/o;->c:[Lk2/o;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk2/o;
    .registers 2

    const-class v0, Lk2/o;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk2/o;

    return-object p0
.end method

.method public static values()[Lk2/o;
    .registers 1

    sget-object v0, Lk2/o;->c:[Lk2/o;

    invoke-virtual {v0}, [Lk2/o;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk2/o;

    return-object v0
.end method

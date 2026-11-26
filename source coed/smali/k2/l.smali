###### Class k2.l (k2.l)
.class public final enum Lk2/l;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lk2/l;

.field public static final enum b:Lk2/l;

.field public static final enum c:Lk2/l;

.field public static final enum d:Lk2/l;

.field public static final enum e:Lk2/l;

.field public static final enum f:Lk2/l;

.field public static final synthetic g:[Lk2/l;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    new-instance v0, Lk2/l;

    const-string v1, "NOT_REQUIRED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk2/l;->a:Lk2/l;

    new-instance v1, Lk2/l;

    const-string v3, "CONNECTED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lk2/l;->b:Lk2/l;

    new-instance v3, Lk2/l;

    const-string v5, "UNMETERED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lk2/l;->c:Lk2/l;

    new-instance v5, Lk2/l;

    const-string v7, "NOT_ROAMING"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lk2/l;->d:Lk2/l;

    new-instance v7, Lk2/l;

    const-string v9, "METERED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lk2/l;->e:Lk2/l;

    new-instance v9, Lk2/l;

    const-string v11, "TEMPORARILY_UNMETERED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lk2/l;->f:Lk2/l;

    const/4 v11, 0x6

    new-array v11, v11, [Lk2/l;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lk2/l;->g:[Lk2/l;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk2/l;
    .registers 2

    const-class v0, Lk2/l;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk2/l;

    return-object p0
.end method

.method public static values()[Lk2/l;
    .registers 1

    sget-object v0, Lk2/l;->g:[Lk2/l;

    invoke-virtual {v0}, [Lk2/l;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk2/l;

    return-object v0
.end method

###### Class k2.p (k2.p)
.class public final enum Lk2/p;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lk2/p;

.field public static final enum b:Lk2/p;

.field public static final enum c:Lk2/p;

.field public static final enum d:Lk2/p;

.field public static final enum e:Lk2/p;

.field public static final enum f:Lk2/p;

.field public static final synthetic g:[Lk2/p;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    new-instance v0, Lk2/p;

    const-string v1, "ENQUEUED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk2/p;->a:Lk2/p;

    new-instance v1, Lk2/p;

    const-string v3, "RUNNING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lk2/p;->b:Lk2/p;

    new-instance v3, Lk2/p;

    const-string v5, "SUCCEEDED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lk2/p;->c:Lk2/p;

    new-instance v5, Lk2/p;

    const-string v7, "FAILED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lk2/p;->d:Lk2/p;

    new-instance v7, Lk2/p;

    const-string v9, "BLOCKED"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lk2/p;->e:Lk2/p;

    new-instance v9, Lk2/p;

    const-string v11, "CANCELLED"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lk2/p;->f:Lk2/p;

    const/4 v11, 0x6

    new-array v11, v11, [Lk2/p;

    aput-object v0, v11, v2

    aput-object v1, v11, v4

    aput-object v3, v11, v6

    aput-object v5, v11, v8

    aput-object v7, v11, v10

    aput-object v9, v11, v12

    sput-object v11, Lk2/p;->g:[Lk2/p;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk2/p;
    .registers 2

    const-class v0, Lk2/p;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk2/p;

    return-object p0
.end method

.method public static values()[Lk2/p;
    .registers 1

    sget-object v0, Lk2/p;->g:[Lk2/p;

    invoke-virtual {v0}, [Lk2/p;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk2/p;

    return-object v0
.end method


# virtual methods
.method public final k()Z
    .registers 2

    sget-object v0, Lk2/p;->c:Lk2/p;

    if-eq p0, v0, :cond_f

    sget-object v0, Lk2/p;->d:Lk2/p;

    if-eq p0, v0, :cond_f

    sget-object v0, Lk2/p;->f:Lk2/p;

    if-ne p0, v0, :cond_d

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    return v0

    :cond_f
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

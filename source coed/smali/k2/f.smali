###### Class k2.f (k2.f)
.class public final enum Lk2/f;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lk2/f;

.field public static final enum b:Lk2/f;

.field public static final enum c:Lk2/f;

.field public static final synthetic d:[Lk2/f;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lk2/f;

    const-string v1, "REPLACE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lk2/f;

    const-string v3, "KEEP"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lk2/f;->a:Lk2/f;

    new-instance v3, Lk2/f;

    const-string v5, "APPEND"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lk2/f;->b:Lk2/f;

    new-instance v5, Lk2/f;

    const-string v7, "APPEND_OR_REPLACE"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lk2/f;->c:Lk2/f;

    const/4 v7, 0x4

    new-array v7, v7, [Lk2/f;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lk2/f;->d:[Lk2/f;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk2/f;
    .registers 2

    const-class v0, Lk2/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk2/f;

    return-object p0
.end method

.method public static values()[Lk2/f;
    .registers 1

    sget-object v0, Lk2/f;->d:[Lk2/f;

    invoke-virtual {v0}, [Lk2/f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk2/f;

    return-object v0
.end method

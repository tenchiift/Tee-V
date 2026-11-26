###### Class og.n (og.n)
.class public final enum Log/n;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Log/n;

.field public static final synthetic b:[Log/n;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Log/n;

    const-string v1, "Input"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Log/n;->a:Log/n;

    new-instance v1, Log/n;

    const-string v3, "OneOf"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x2

    new-array v3, v3, [Log/n;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Log/n;->b:[Log/n;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Log/n;
    .registers 2

    const-class v0, Log/n;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Log/n;

    return-object p0
.end method

.method public static values()[Log/n;
    .registers 1

    sget-object v0, Log/n;->b:[Log/n;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Log/n;

    return-object v0
.end method

###### Class za.a (za.a)
.class public final enum Lza/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Lza/a;

.field public static final enum b:Lza/a;

.field public static final synthetic c:[Lza/a;

.field public static final synthetic d:Ljc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lza/a;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lza/a;->a:Lza/a;

    new-instance v1, Lza/a;

    const-string v3, "MAX"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lza/a;

    const-string v5, "MIN_MAX"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lza/a;->b:Lza/a;

    const/4 v5, 0x3

    new-array v5, v5, [Lza/a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lza/a;->c:[Lza/a;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v5}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lza/a;->d:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lza/a;
    .registers 2

    const-class v0, Lza/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lza/a;

    return-object p0
.end method

.method public static values()[Lza/a;
    .registers 1

    sget-object v0, Lza/a;->c:[Lza/a;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lza/a;

    return-object v0
.end method

###### Class oa.i (oa.i)
.class public final enum Loa/i;
.super Ljava/lang/Enum;


# static fields
.field public static final enum b:Loa/i;

.field public static final enum c:Loa/i;

.field public static final enum d:Loa/i;

.field public static final synthetic e:[Loa/i;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Loa/i;

    const-string v1, "native"

    const-string v2, "NATIVE"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Loa/i;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Loa/i;->b:Loa/i;

    new-instance v1, Loa/i;

    const-string v2, "javascript"

    const-string v4, "JAVASCRIPT"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Loa/i;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v1, Loa/i;->c:Loa/i;

    new-instance v2, Loa/i;

    const-string v4, "none"

    const-string v6, "NONE"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Loa/i;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Loa/i;->d:Loa/i;

    const/4 v4, 0x3

    new-array v4, v4, [Loa/i;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    sput-object v4, Loa/i;->e:[Loa/i;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Loa/i;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Loa/i;
    .registers 2

    const-class v0, Loa/i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loa/i;

    return-object p0
.end method

.method public static values()[Loa/i;
    .registers 1

    sget-object v0, Loa/i;->e:[Loa/i;

    invoke-virtual {v0}, [Loa/i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loa/i;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Loa/i;->a:Ljava/lang/String;

    return-object v0
.end method

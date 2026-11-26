###### Class oa.e (oa.e)
.class public final enum Loa/e;
.super Ljava/lang/Enum;


# static fields
.field public static final enum b:Loa/e;

.field public static final enum c:Loa/e;

.field public static final synthetic d:[Loa/e;


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Loa/e;

    const-string v1, "html"

    const-string v2, "HTML"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Loa/e;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Loa/e;->b:Loa/e;

    new-instance v1, Loa/e;

    const-string v2, "native"

    const-string v4, "NATIVE"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Loa/e;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    new-instance v2, Loa/e;

    const-string v4, "javascript"

    const-string v6, "JAVASCRIPT"

    const/4 v7, 0x2

    invoke-direct {v2, v6, v7, v4}, Loa/e;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v2, Loa/e;->c:Loa/e;

    const/4 v4, 0x3

    new-array v4, v4, [Loa/e;

    aput-object v0, v4, v3

    aput-object v1, v4, v5

    aput-object v2, v4, v7

    sput-object v4, Loa/e;->d:[Loa/e;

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

    iput-object p3, p0, Loa/e;->a:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Loa/e;
    .registers 2

    const-class v0, Loa/e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Loa/e;

    return-object p0
.end method

.method public static values()[Loa/e;
    .registers 1

    sget-object v0, Loa/e;->d:[Loa/e;

    invoke-virtual {v0}, [Loa/e;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Loa/e;

    return-object v0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Loa/e;->a:Ljava/lang/String;

    return-object v0
.end method

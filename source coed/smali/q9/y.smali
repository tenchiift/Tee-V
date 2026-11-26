###### Class q9.y (q9.y)
.class public final enum Lq9/y;
.super Ljava/lang/Enum;

# interfaces
.implements Ljava/util/Iterator;


# static fields
.field public static final enum a:Lq9/y;

.field public static final synthetic b:[Lq9/y;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lq9/y;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lq9/y;->a:Lq9/y;

    const/4 v1, 0x1

    new-array v1, v1, [Lq9/y;

    aput-object v0, v1, v2

    sput-object v1, Lq9/y;->b:[Lq9/y;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lq9/y;
    .registers 2

    const-class v0, Lq9/y;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lq9/y;

    return-object p0
.end method

.method public static values()[Lq9/y;
    .registers 1

    sget-object v0, Lq9/y;->b:[Lq9/y;

    invoke-virtual {v0}, [Lq9/y;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq9/y;

    return-object v0
.end method


# virtual methods
.method public final hasNext()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 2

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 3

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no calls to next() since the last call to remove()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

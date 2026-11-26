###### Class k2.e (k2.e)
.class public final enum Lk2/e;
.super Ljava/lang/Enum;

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final enum a:Lk2/e;

.field public static final synthetic b:[Lk2/e;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lk2/e;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lk2/e;->a:Lk2/e;

    const/4 v1, 0x1

    new-array v1, v1, [Lk2/e;

    aput-object v0, v1, v2

    sput-object v1, Lk2/e;->b:[Lk2/e;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lk2/e;
    .registers 2

    const-class v0, Lk2/e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lk2/e;

    return-object p0
.end method

.method public static values()[Lk2/e;
    .registers 1

    sget-object v0, Lk2/e;->b:[Lk2/e;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lk2/e;

    return-object v0
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "DirectExecutor"

    return-object v0
.end method

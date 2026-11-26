###### Class v2.b (v2.b)
.class public final enum Lv2/b;
.super Ljava/lang/Enum;

# interfaces
.implements Ljava/util/concurrent/Executor;


# static fields
.field public static final enum a:Lv2/b;

.field public static final synthetic b:[Lv2/b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lv2/b;

    const-string v1, "INSTANCE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lv2/b;->a:Lv2/b;

    const/4 v1, 0x1

    new-array v1, v1, [Lv2/b;

    aput-object v0, v1, v2

    sput-object v1, Lv2/b;->b:[Lv2/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lv2/b;
    .registers 2

    const-class v0, Lv2/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lv2/b;

    return-object p0
.end method

.method public static values()[Lv2/b;
    .registers 1

    sget-object v0, Lv2/b;->b:[Lv2/b;

    invoke-virtual {v0}, [Lv2/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lv2/b;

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

###### Class zc.u1 (zc.u1)
.class public final Lzc/u1;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/s0;
.implements Lzc/m;


# static fields
.field public static final a:Lzc/u1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/u1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/u1;->a:Lzc/u1;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Throwable;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final getParent()Lzc/j1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "NonDisposableHandle"

    return-object v0
.end method

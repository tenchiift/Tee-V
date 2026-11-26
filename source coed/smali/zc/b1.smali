###### Class zc.b1 (zc.b1)
.class public final Lzc/b1;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/c0;


# static fields
.field public static final a:Lzc/b1;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/b1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/b1;->a:Lzc/b1;

    return-void
.end method


# virtual methods
.method public final getCoroutineContext()Lgc/f;
    .registers 2

    sget-object v0, Lgc/g;->a:Lgc/g;

    return-object v0
.end method

###### Class dd.l (dd.l)
.class public final Ldd/l;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# static fields
.field public static final a:Ldd/l;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldd/l;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldd/l;->a:Ldd/l;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

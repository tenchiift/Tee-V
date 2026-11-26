###### Class dd.k (dd.k)
.class public final Ldd/k;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/d;


# static fields
.field public static final a:Ldd/k;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ldd/k;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ldd/k;->a:Ldd/k;

    return-void
.end method


# virtual methods
.method public final getContext()Lgc/f;
    .registers 2

    sget-object v0, Lgc/g;->a:Lgc/g;

    return-object v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 2

    return-void
.end method

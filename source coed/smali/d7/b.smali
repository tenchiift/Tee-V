###### Class d7.b (d7.b)
.class public interface abstract Ld7/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ld7/d0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ld7/d0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ld7/b;->a:Ld7/d0;

    return-void
.end method


# virtual methods
.method public abstract a()J
.end method

.method public abstract b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;
.end method

.method public abstract c()J
.end method

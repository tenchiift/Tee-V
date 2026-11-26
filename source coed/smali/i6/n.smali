###### Class i6.n (i6.n)
.class public interface abstract Li6/n;
.super Ljava/lang/Object;


# static fields
.field public static final a:Li6/n$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li6/n$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Li6/n;->a:Li6/n$a;

    return-void
.end method


# virtual methods
.method public abstract a()J
.end method

.method public abstract b()J
.end method

.method public abstract next()Z
.end method

###### Class i6.n.a (i6.n$a)
.class public final Li6/n$a;
.super Ljava/lang/Object;

# interfaces
.implements Li6/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a()J
    .registers 2

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final b()J
    .registers 2

    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final next()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

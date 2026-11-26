###### Class ic.b (ic.b)
.class public final Lic/b;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/d;


# static fields
.field public static final a:Lic/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lic/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lic/b;->a:Lic/b;

    return-void
.end method


# virtual methods
.method public final getContext()Lgc/f;
    .registers 3

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This continuation is already complete"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .registers 3

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This continuation is already complete"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "This continuation is already complete"

    return-object v0
.end method

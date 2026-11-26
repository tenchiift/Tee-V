###### Class r7.a (r7.a)
.class public final Lr7/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<O::",
        "Lr7/a$c;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Lr7/a$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr7/a$a<",
            "*TO;>;"
        }
    .end annotation
.end field

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lr7/a$a;Lr7/a$f;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Lr7/a$e;",
            ">(",
            "Ljava/lang/String;",
            "Lr7/a$a<",
            "TC;TO;>;",
            "Lr7/a$f<",
            "TC;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr7/a;->b:Ljava/lang/String;

    iput-object p2, p0, Lr7/a;->a:Lr7/a$a;

    return-void
.end method

###### Class r7.a.AbstractC0328a (r7.a$a)
.class public abstract Lr7/a$a;
.super Lr7/a$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lr7/a$e;",
        "O:",
        "Ljava/lang/Object;",
        ">",
        "Lr7/a$d<",
        "TT;TO;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)Lr7/a$e;
    .registers 7

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "buildClient must be implemented"

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/os/Looper;",
            "Lt7/b;",
            "TO;",
            "Lr7/d$a;",
            "Lr7/d$b;",
            ")TT;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    move-object v5, p5

    check-cast v5, Lcom/google/android/gms/common/api/internal/a0;

    move-object v6, p6

    check-cast v6, Lcom/google/android/gms/common/api/internal/a0;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v6}, Lr7/a$a;->a(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lcom/google/android/gms/common/api/internal/a0;Lcom/google/android/gms/common/api/internal/a0;)Lr7/a$e;

    move-result-object p1

    return-object p1
.end method

###### Class r7.a.b (r7.a$b)
.class public Lr7/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

###### Class r7.a.c (r7.a$c)
.class public interface abstract Lr7/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lr7/a$c$c;,
        Lr7/a$c$b;,
        Lr7/a$c$a;
    }
.end annotation


# static fields
.field public static final a:Lr7/a$c$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr7/a$c$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr7/a$c;->a:Lr7/a$c$c;

    return-void
.end method

###### Class r7.a.c.InterfaceC0329a (r7.a$c$a)
.class public interface abstract Lr7/a$c$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract b()Landroid/accounts/Account;
.end method

###### Class r7.a.c.b (r7.a$c$b)
.class public interface abstract Lr7/a$c$b;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;
.end method

###### Class r7.a.c.C0330c (r7.a$c$c)
.class public final Lr7/a$c$c;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class r7.a.d (r7.a$d)
.class public abstract Lr7/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "O:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation

###### Class r7.a.e (r7.a$e)
.class public interface abstract Lr7/a$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/String;)V
.end method

.method public abstract b(Lt7/a$c;)V
.end method

.method public abstract c()Z
.end method

.method public abstract d()Ljava/lang/String;
.end method

.method public abstract e()Z
.end method

.method public abstract f()Z
.end method

.method public abstract i()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;"
        }
    .end annotation
.end method

.method public abstract j(Lcom/google/android/gms/common/internal/b;Ljava/util/Set;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/common/internal/b;",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract k(Lcom/google/android/gms/common/api/internal/z;)V
.end method

.method public abstract l()V
.end method

.method public abstract m()Z
.end method

.method public abstract n()I
.end method

.method public abstract o()[Lcom/google/android/gms/common/Feature;
.end method

.method public abstract p()Ljava/lang/String;
.end method

###### Class r7.a.f (r7.a$f)
.class public final Lr7/a$f;
.super Lr7/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C::",
        "Lr7/a$e;",
        ">",
        "Lr7/a$b<",
        "TC;>;"
    }
.end annotation

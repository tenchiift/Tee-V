###### Class y2.k (y2.k)
.class public final Ly2/k;
.super Lgc/a;

# interfaces
.implements Lzc/z;


# instance fields
.field public final synthetic a:Ly2/f;


# direct methods
.method public constructor <init>(Ly2/f;)V
    .registers 2

    iput-object p1, p0, Ly2/k;->a:Ly2/f;

    sget-object p1, Lzc/z$a;->a:Lzc/z$a;

    invoke-direct {p0, p1}, Lgc/a;-><init>(Lgc/f$c;)V

    return-void
.end method


# virtual methods
.method public final handleException(Lgc/f;Ljava/lang/Throwable;)V
    .registers 3

    iget-object p1, p0, Ly2/k;->a:Ly2/f;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

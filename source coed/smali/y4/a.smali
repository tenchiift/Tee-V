###### Class y4.a (y4.a)
.class public final Ly4/a;
.super Ljava/lang/Object;

# interfaces
.implements Lu4/f;


# instance fields
.field public final a:Lb5/m;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ly4/a;->a:Lb5/m;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "application/x-quicktime-tx3g"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final b(I[B)Lu4/e;
    .registers 4

    iget-object v0, p0, Ly4/a;->a:Lb5/m;

    invoke-virtual {v0, p1, p2}, Lb5/m;->u(I[B)V

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result p1

    if-nez p1, :cond_e

    sget-object p1, Ly4/b;->b:Ly4/b;

    return-object p1

    :cond_e
    invoke-virtual {v0, p1}, Lb5/m;->k(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ly4/b;

    new-instance v0, Lu4/b;

    invoke-direct {v0, p1}, Lu4/b;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {p2, v0}, Ly4/b;-><init>(Lu4/b;)V

    return-object p2
.end method

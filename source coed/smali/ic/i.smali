###### Class ic.i (ic.i)
.class public abstract Lic/i;
.super Lic/c;

# interfaces
.implements Lkotlin/jvm/internal/i;


# instance fields
.field private final arity:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method

.method public constructor <init>(ILgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    iput p1, p0, Lic/i;->arity:I

    return-void
.end method


# virtual methods
.method public getArity()I
    .registers 2

    iget v0, p0, Lic/i;->arity:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lic/a;->getCompletion()Lgc/d;

    move-result-object v0

    if-nez v0, :cond_10

    sget-object v0, Lkotlin/jvm/internal/b0;->a:Lkotlin/jvm/internal/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lkotlin/jvm/internal/c0;->a(Lkotlin/jvm/internal/i;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_10
    invoke-super {p0}, Lic/a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

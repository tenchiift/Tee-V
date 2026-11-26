###### Class a1.w (a1.w)
.class public final La1/w;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lcd/e;


# direct methods
.method public constructor <init>(Lcd/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/w;->a:Lcd/e;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7

    instance-of v0, p2, La1/w$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, La1/w$a;

    iget v1, v0, La1/w$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/w$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/w$a;

    invoke-direct {v0, p0, p2}, La1/w$a;-><init>(La1/w;Lgc/d;)V

    :goto_18
    iget-object p2, v0, La1/w$a;->a:Ljava/lang/Object;

    iget v1, v0, La1/w$a;->b:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    if-ne v1, v2, :cond_25

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_4f

    :cond_25
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    check-cast p1, La1/j0;

    instance-of p2, p1, La1/m;

    if-nez p2, :cond_69

    instance-of p2, p1, La1/k;

    if-nez p2, :cond_64

    instance-of p2, p1, La1/c;

    if-eqz p2, :cond_52

    check-cast p1, La1/c;

    iget-object p1, p1, La1/c;->a:Ljava/lang/Object;

    iput v2, v0, La1/w$a;->b:I

    iget-object p2, p0, La1/w;->a:Lcd/e;

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_4f

    return-object p2

    :cond_4f
    :goto_4f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_52
    instance-of p1, p1, La1/k0;

    if-eqz p1, :cond_5e

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5e
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_64
    check-cast p1, La1/k;

    iget-object p1, p1, La1/k;->a:Ljava/lang/Throwable;

    throw p1

    :cond_69
    check-cast p1, La1/m;

    iget-object p1, p1, La1/m;->a:Ljava/lang/Throwable;

    throw p1
.end method

###### Class a1.w.a (a1.w$a)
.class public final La1/w$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "androidx.datastore.core.SingleProcessDataStore$data$1$invokeSuspend$$inlined$map$1$2"
    f = "SingleProcessDataStore.kt"
    l = {
        0x89
    }
    m = "emit"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:La1/w;


# direct methods
.method public constructor <init>(La1/w;Lgc/d;)V
    .registers 3

    iput-object p1, p0, La1/w$a;->c:La1/w;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/w$a;->a:Ljava/lang/Object;

    iget p1, p0, La1/w$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/w$a;->b:I

    iget-object p1, p0, La1/w$a;->c:La1/w;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, La1/w;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class i3.d (i3.d)
.class public final Li3/d;
.super Ljava/lang/Object;

# interfaces
.implements Li3/h;


# instance fields
.field public final a:Li3/g;


# direct methods
.method public constructor <init>(Li3/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li3/d;->a:Li3/g;

    return-void
.end method


# virtual methods
.method public final a(Ly2/i;)Ljava/lang/Object;
    .registers 2

    iget-object p1, p0, Li3/d;->a:Li3/g;

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Li3/d;

    if-eqz v1, :cond_15

    check-cast p1, Li3/d;

    iget-object p1, p1, Li3/d;->a:Li3/g;

    iget-object v1, p0, Li3/d;->a:Li3/g;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Li3/d;->a:Li3/g;

    invoke-virtual {v0}, Li3/g;->hashCode()I

    move-result v0

    return v0
.end method

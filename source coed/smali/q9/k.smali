###### Class q9.k (q9.k)
.class public final Lq9/k;
.super Lq9/l$b;


# instance fields
.field public final synthetic e:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 2

    iput-object p1, p0, Lq9/k;->e:Lq9/l;

    invoke-direct {p0, p1}, Lq9/l$b;-><init>(Lq9/l;)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lq9/k;->e:Lq9/l;

    iget-object v0, v0, Lq9/l;->d:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

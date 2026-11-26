###### Class q9.j (q9.j)
.class public final Lq9/j;
.super Lq9/l$b;


# instance fields
.field public final synthetic e:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 2

    iput-object p1, p0, Lq9/j;->e:Lq9/l;

    invoke-direct {p0, p1}, Lq9/l$b;-><init>(Lq9/l;)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lq9/l$d;

    iget-object v1, p0, Lq9/j;->e:Lq9/l;

    invoke-direct {v0, v1, p1}, Lq9/l$d;-><init>(Lq9/l;I)V

    return-object v0
.end method

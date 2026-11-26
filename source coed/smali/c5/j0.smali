###### Class c5.j0 (c5.j0)
.class public final synthetic Lc5/j0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/j0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lc5/j0;->a:Ljava/lang/Object;

    check-cast v0, Li5/h;

    check-cast p1, Lc5/g1$b;

    iget-object v0, v0, Li5/h;->r:Lc5/g1$a;

    invoke-interface {p1, v0}, Lc5/g1$b;->w(Lc5/g1$a;)V

    return-void
.end method

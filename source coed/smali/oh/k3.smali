###### Class oh.k3 (oh.k3)
.class public final Loh/k3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/h3;


# direct methods
.method public constructor <init>(Loh/h3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/k3;->a:Loh/h3;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Loh/k3;->a:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

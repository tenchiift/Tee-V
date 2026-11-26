###### Class mb.b (mb.b)
.class public final Lmb/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lob/b;


# direct methods
.method public constructor <init>(Lob/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmb/b;->a:Lob/b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lmb/b;->a:Lob/b;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lob/a;->a(Lkb/b;)V

    return-void
.end method

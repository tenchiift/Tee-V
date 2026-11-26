###### Class sd.e (sd.e)
.class public final Lsd/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Iterable;
.implements Lqc/a;


# instance fields
.field public final synthetic a:Lorg/w3c/dom/Node;


# direct methods
.method public constructor <init>(Lorg/w3c/dom/Node;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsd/e;->a:Lorg/w3c/dom/Node;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/w3c/dom/Element;",
            ">;"
        }
    .end annotation

    new-instance v0, Lsd/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lsd/e;->a:Lorg/w3c/dom/Node;

    iput-object v1, v0, Lsd/a;->a:Lorg/w3c/dom/Node;

    return-object v0
.end method

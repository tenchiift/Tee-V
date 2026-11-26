###### Class h0.b (h0.b)
.class public final Lh0/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lh0/e$a;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lh0/e$a;Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh0/b;->a:Lh0/e$a;

    iput-object p2, p0, Lh0/b;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lh0/b;->a:Lh0/e$a;

    iget-object v1, p0, Lh0/b;->b:Ljava/lang/Object;

    iput-object v1, v0, Lh0/e$a;->a:Ljava/lang/Object;

    return-void
.end method

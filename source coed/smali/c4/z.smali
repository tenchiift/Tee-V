###### Class c4.z (c4.z)
.class public final Lc4/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/view/Surface;

.field public final synthetic b:Lc4/y;


# direct methods
.method public constructor <init>(Lc4/y;Landroid/view/Surface;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc4/z;->b:Lc4/y;

    iput-object p2, p0, Lc4/z;->a:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lc4/z;->b:Lc4/y;

    iget-object v0, v0, Lc4/y;->U:Lc4/y$c;

    invoke-interface {v0}, Lc4/y$c;->i()V

    return-void
.end method

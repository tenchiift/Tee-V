###### Class ha.t (ha.t)
.class public final Lha/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lha/u;


# direct methods
.method public constructor <init>(Lha/u;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/t;->a:Lha/u;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lha/t;->a:Lha/u;

    invoke-virtual {v0}, Lha/u;->a()V

    return-void
.end method

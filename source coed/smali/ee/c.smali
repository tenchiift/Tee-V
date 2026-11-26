###### Class ee.c (ee.c)
.class public abstract Lee/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lce/a;


# direct methods
.method public constructor <init>(Lce/a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/c;->a:Lce/a;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lee/c;->a:Lce/a;

    invoke-virtual {v0}, Lce/a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class q9.g0 (q9.g0)
.class public final Lq9/g0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "expectedValuesPerKey"

    const/4 v1, 0x2

    invoke-static {v1, v0}, La4/b;->g(ILjava/lang/String;)V

    iput v1, p0, Lq9/g0;->a:I

    return-void
.end method


# virtual methods
.method public final k()Ljava/lang/Object;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lq9/g0;->a:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    return-object v0
.end method

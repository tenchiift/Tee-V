###### Class v6.c (v6.c)
.class public final Lv6/c;
.super Ljava/lang/Object;

# interfaces
.implements Lv6/b;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv6/c;->a:Ljava/lang/String;

    iput p2, p0, Lv6/c;->b:I

    return-void
.end method

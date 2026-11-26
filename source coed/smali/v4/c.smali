###### Class v4.c (v4.c)
.class public final Lv4/c;
.super Lf5/a;


# instance fields
.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lf5/a;-><init>(I)V

    iput-object p1, p0, Lv4/c;->b:Ljava/lang/String;

    return-void
.end method

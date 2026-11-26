###### Class r6.g (r6.g)
.class public interface abstract Lr6/g;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lr6/g$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lr6/g$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lr6/g;->a:Lr6/g$a;

    return-void
.end method

###### Class r6.g.a (r6.g$a)
.class public final Lr6/g$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr6/g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.class public final Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;
.super Ljava/lang/Object;
.source "NMSettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reactnativecommunity/webview/NMSettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ThemePalette"
.end annotation


# instance fields
.field public final accentColor:I

.field public final cardFill:I

.field public final cardStroke:I

.field public final dividerColor:I

.field public final dropdownFill:I

.field public final isAmoled:Z

.field public final isLight:Z

.field public final isNothing:Z

.field public final pillFill:I

.field public final pillStroke:I

.field public final textMuted:I

.field public final textPrimary:I

.field public final textSecondary:I


# direct methods
.method public constructor <init>(ZZ)V
    .locals 1

    .line 66
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;-><init>(ZZZ)V

    .line 67
    return-void
.end method

.method public constructor <init>(ZZZ)V
    .locals 5

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-boolean p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    .line 71
    iput-boolean p2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isAmoled:Z

    .line 72
    iput-boolean p3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    .line 73
    const v0, 0x28ffffff

    const/4 v1, -0x1

    const v2, -0x8e8e86

    const v3, -0x28e6df

    if-eqz p3, :cond_0

    if-nez p1, :cond_0

    .line 74
    iput v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->accentColor:I

    .line 75
    iput v1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    .line 76
    const p1, -0x635c51

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    .line 77
    iput v2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    .line 78
    const p1, -0x33ededec    # -3.8291536E7f

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    .line 79
    const p1, 0x24ffffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    .line 80
    const p1, 0x26ffffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    .line 81
    const p1, -0x26e3e3e1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    .line 82
    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    .line 83
    const p1, -0xaededec

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    goto/16 :goto_0

    .line 84
    :cond_0
    const v4, -0xa000001

    if-eqz p3, :cond_1

    .line 85
    iput v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->accentColor:I

    .line 86
    const p1, -0xeeeeef

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    .line 87
    const p1, -0xadada5

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    .line 88
    iput v2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    .line 89
    iput v4, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    .line 90
    const/high16 p1, 0x1f000000

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    .line 91
    const/high16 p1, 0x1a000000

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    .line 92
    const p1, -0x1b1b19

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    .line 93
    const/high16 p1, 0x24000000

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    .line 94
    iput v1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    goto/16 :goto_0

    .line 95
    :cond_1
    const p3, -0x1af6ec

    if-eqz p1, :cond_2

    .line 96
    iput p3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->accentColor:I

    .line 97
    const p1, -0xf0e8d6

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    .line 98
    const p1, -0xada79a

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    .line 99
    const p1, -0x847c6e

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    .line 100
    const p1, -0x22020101

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    .line 101
    const p1, 0x220f172a

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    .line 102
    const p1, 0x160f172a

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    .line 103
    const p1, -0x2319140e

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    .line 104
    const p1, 0x260f172a

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    .line 105
    iput v4, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    goto :goto_0

    .line 106
    :cond_2
    const p1, -0xa0806

    if-eqz p2, :cond_3

    .line 107
    iput p3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->accentColor:I

    .line 108
    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    .line 109
    const p1, -0x61594e

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    .line 110
    const p1, -0x8f877c

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    .line 111
    const p1, -0x33eeece9    # -3.8030428E7f

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    .line 112
    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    .line 113
    const p1, 0x18ffffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    .line 114
    const p1, -0x33e7e4de    # -3.987367E7f

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    .line 115
    const p1, 0x3affffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    .line 116
    const p1, -0x11e7e4de

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    goto :goto_0

    .line 118
    :cond_3
    iput p3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->accentColor:I

    .line 119
    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    .line 120
    const p1, -0x5a5247

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    .line 121
    const p1, -0x847c70

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    .line 122
    const p1, 0x521e1619

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    .line 123
    const p1, 0x36ffffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    .line 124
    const p1, 0x1effffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    .line 125
    const p1, 0x58241b1e

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    .line 126
    const p1, 0x46ffffff

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    .line 127
    const p1, -0x21e4ebe9

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    .line 129
    :goto_0
    return-void
.end method

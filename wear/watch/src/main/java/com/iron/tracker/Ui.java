package com.iron.tracker;

import android.content.Context;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

/** Кирпичики экрана: размеры заданы долями диаметра, чтобы 41 и 45 мм выглядели одинаково. */
class Ui {
    static final int ACC = 0xFFE3B341, ACC_INK = 0xFF15120A, CARD = 0xFF22252A, INK = 0xFFEDEDEF, SOFT = 0xFFA2A6AE, GOOD = 0xFF5BC27A, BAD = 0xFFE0605A;

    static TextView text(Context c, CharSequence s, float px, int color, boolean bold) {
        TextView t = new TextView(c);
        t.setText(s); t.setTextColor(color); t.setGravity(Gravity.CENTER); t.setIncludeFontPadding(false);
        t.setTextSize(TypedValue.COMPLEX_UNIT_PX, px);
        t.setTypeface(Typeface.create("sans-serif", bold ? Typeface.BOLD : Typeface.NORMAL));
        t.setEllipsize(TextUtils.TruncateAt.END);
        return t;
    }

    static TextView button(Context c, CharSequence s, float px, int bg, int ink, View.OnClickListener on) {
        TextView t = text(c, s, px, ink, true);
        t.setBackground(round(bg, 999));
        t.setMaxLines(1);
        t.setOnClickListener(on);
        t.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View v, android.view.accessibility.AccessibilityNodeInfo i) {
                super.onInitializeAccessibilityNodeInfo(v, i); i.setClassName("android.widget.Button");
            }
        });
        return t;
    }

    static RippleDrawable round(int color, float radius) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(color); g.setCornerRadius(radius);
        return new RippleDrawable(ColorStateList.valueOf(0x40FFFFFF), g, null);
    }

    /** Положить v в круг диаметра d: центр (cx, cy), размер (w, h) — всё долями d. */
    static <T extends View> T put(FrameLayout p, T v, int d, float cx, float cy, float w, float h) {
        FrameLayout.LayoutParams l = new FrameLayout.LayoutParams(Math.round(w * d), Math.round(h * d));
        l.leftMargin = Math.round((cx - w / 2) * d); l.topMargin = Math.round((cy - h / 2) * d);
        p.addView(v, l);
        return v;
    }
}

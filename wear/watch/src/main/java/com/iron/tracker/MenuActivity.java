package com.iron.tracker;

import android.app.Activity;
import android.os.Bundle;
import android.view.InputDevice;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.function.Consumer;
import org.json.JSONObject;

/** Список упражнений и редкие действия. Закрывается смахиванием вправо. */
public class MenuActivity extends Activity {
    private ScrollView sv;
    private LinearLayout col;
    private int d;

    @Override
    protected void onCreate(Bundle b) {
        super.onCreate(b);
        d = getResources().getDisplayMetrics().widthPixels;
        col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setPadding(Math.round(.09f * d), Math.round(.16f * d), Math.round(.09f * d), Math.round(.28f * d));
        sv = new ScrollView(this);
        sv.addView(col);
        setContentView(sv);
        Core c = Store.get(this).core;
        JSONObject v = c.view(), cur = c.cur();
        if (v != null) {
            title(v.optString("type"));
            for (JSONObject x : Core.items(v)) {
                boolean done = "done".equals(x.optString("st")), skip = "skip".equals(x.optString("st"));
                String s = (done ? "✓ " : x == cur ? "▶ " : "") + x.optString("name") + "\n" + (skip ? "пропущено" : Core.count(x) + " из " + c.need());
                row(s, x == cur ? Ui.ACC : done || skip ? Ui.SOFT : Ui.INK, z -> { if (x != cur) z.moveOn(x.optString("name")); });
            }
            if (c.lastSet() != null) {
                JSONObject l = c.lastSet();
                row("Отменить последний подход\n" + Core.kg(l.optDouble("w")) + " × " + l.optInt("r"), Ui.INK, Core::undo);
            }
            if (cur != null) row(Core.count(cur) > 0 ? "Закончить упражнение" : "Пропустить упражнение", Ui.INK, z -> z.moveOn(null));
        }
        title("IRON " + BuildConfig.VERSION_NAME);
        TextView u = item("Проверить обновление", Ui.INK);
        u.setOnClickListener(w -> Updater.check(this, u));
    }

    private void title(String s) {
        TextView t = Ui.text(this, s, .06f * d, Ui.SOFT, false);
        t.setPadding(0, Math.round(.03f * d), 0, Math.round(.03f * d));
        col.addView(t);
    }

    private TextView item(String s, int color) {
        TextView t = Ui.text(this, s, .062f * d, color, false);
        t.setBackground(Ui.round(Ui.CARD, .09f * d));
        int p = Math.round(.045f * d);
        t.setPadding(p, p, p, p);
        LinearLayout.LayoutParams l = new LinearLayout.LayoutParams(-1, -2);
        l.bottomMargin = Math.round(.02f * d);
        col.addView(t, l);
        return t;
    }

    private void row(String s, int color, Consumer<Core> on) {
        item(s, color).setOnClickListener((View v) -> { Store.get(this).act(on); finish(); });
    }

    @Override
    public boolean onGenericMotionEvent(MotionEvent e) {
        if (e.getAction() == MotionEvent.ACTION_SCROLL && e.isFromSource(InputDevice.SOURCE_ROTARY_ENCODER)) {
            sv.scrollBy(0, Math.round(-e.getAxisValue(MotionEvent.AXIS_SCROLL) * ViewConfiguration.get(this).getScaledVerticalScrollFactor()));
            return true;
        }
        return super.onGenericMotionEvent(e);
    }
}

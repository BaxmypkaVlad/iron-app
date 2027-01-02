package com.iron.tracker;

import android.os.Handler;
import android.os.Looper;
import com.google.android.gms.wearable.DataEvent;
import com.google.android.gms.wearable.DataEventBuffer;
import com.google.android.gms.wearable.DataMapItem;
import com.google.android.gms.wearable.WearableListenerService;

/** Принимает снимок тренировки с телефона, даже когда приложение на часах закрыто. */
public class StateService extends WearableListenerService {
    @Override
    public void onDataChanged(DataEventBuffer events) {
        for (DataEvent e : events) {
            if (e.getType() != DataEvent.TYPE_CHANGED || !Store.STATE.equals(e.getDataItem().getUri().getPath())) continue;
            String j = DataMapItem.fromDataItem(e.getDataItem()).getDataMap().getString("j");
            if (j != null) new Handler(Looper.getMainLooper()).post(() -> Store.get(this).onState(j));
        }
    }
}

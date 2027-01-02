package com.iron.tracker;

import com.google.android.gms.wearable.DataEvent;
import com.google.android.gms.wearable.DataEventBuffer;
import com.google.android.gms.wearable.WearableListenerService;

/** Принимает события с часов, даже когда приложение на телефоне закрыто. */
public class WatchService extends WearableListenerService {
    @Override
    public void onDataChanged(DataEventBuffer events) {
        for (DataEvent e : events) if (e.getType() == DataEvent.TYPE_CHANGED) WatchLink.save(this, e.getDataItem());
        WatchLink.poke();
    }
}

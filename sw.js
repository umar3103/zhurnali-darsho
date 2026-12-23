self.addEventListener('push', event => {

 let p = {};

 try {
  p = event.data.json();
 } catch {}

 const ru = p.lang === 'ru';

 const msg = {

  assigned: [
   'Ба шумо супориш дода шуд',
   'Вам назначено поручение'
  ],

  edited: [
   'Супориш тағйир ёфт',
   'Поручение изменено'
  ],

  soon24: [
   'То муҳлат 24 соат ё камтар монд',
   'До срока не более 24 часов'
  ],

  soon2: [
   'То муҳлат 2 соат ё камтар монд',
   'До срока не более 2 часов'
  ],

  overdue: [
   'Муҳлати супориш гузашт',
   'Срок поручения истёк'
  ],

  completed: [
   'Супориш иҷро шуд',
   'Поручение выполнено'
  ],

  digest: [
   'Ҷамъбасти рӯз омода аст',
   'Готова сводка дня'
  ],

  batch: [
   'Огоҳиҳои нав',
   'Новые уведомления'
  ]

 };

 const body = (
  msg[p.kind] || [
   'Огоҳии нав дар журнал',
   'Новое уведомление в журнале'
  ]
 )[ru ? 1 : 0];

 event.waitUntil(

  self.registration.showNotification(
   'Smart Education 360°',
   {
    body,
    tag: p.id || 'journal-batch',
    data: {
     id: p.id
    }
   }
  )

 );

});

self.addEventListener(
 'notificationclick',
 event => {

  event.notification.close();

  const url = new URL(
   './',
   self.registration.scope
  );

  url.searchParams.set(
   'notice',
   event.notification.data?.id || 'all'
  );

  event.waitUntil(
   self.clients.openWindow(url.href)
  );

 }
);

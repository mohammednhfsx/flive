class ApiEndpoints {
  ApiEndpoints._();


static const String fixtures = '/fixtures';                       //هذا الـ Endpoint يجلب بيانات المباريات.
static const String standings  = '/standings';                    //جلب ترتيب الفرق في الدوري.
static const String leagues   = '/leagues';                       //جلب معلومات الدوريات.
static const String teams = '/teams';                             //جلب معلومات الفرق.
static const String players = '/players';                         //جلب بيانات اللاعبين.
static const String statistics = '/fixtures/statistics';          //جلب إحصائيات مباراة معينة.
static const String lineups = '/fixtures/lineups';                //جلب تشكيلة الفريقين قبل المباراة.
static const String events = '/fixtures/events';                  //جلب أحداث المباراة لحظة بلحظة.


}
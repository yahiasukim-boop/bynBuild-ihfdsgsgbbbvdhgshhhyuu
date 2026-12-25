import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

const burgundy = Color(0xFF741D36), gold = Color(0xFFC49A45), ink = Color(0xFF29232A);
void main() => runApp(const TalaeApp());

class TalaeApp extends StatelessWidget {
  const TalaeApp({super.key});
  @override Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false, title: 'بوابة طلائع الغد الذكية',
    locale: const Locale('ar'), supportedLocales: const [Locale('ar'), Locale('en')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: burgundy, primary: burgundy, secondary: gold), scaffoldBackgroundColor: const Color(0xFFFAF8F6), fontFamily: 'Roboto'),
    home: const PortalHome());
}

class PortalHome extends StatefulWidget { const PortalHome({super.key}); @override State<PortalHome> createState()=>_PortalHomeState(); }
class _PortalHomeState extends State<PortalHome> {
  int tab=0; String search=''; final TextEditingController searchCtrl=TextEditingController();
  final List<Map<String,String>> news=[
    {'title':'مرحبًا بكم في بوابة طلائع الغد','body':'منصة المدرسة الرقمية للتعلم والإبداع والتواصل. هذه مادة تعريفية تجريبية قابلة للاستبدال بالأخبار الرسمية.','tag':'إعلان'},
    {'title':'مساحة الأنشطة والفعاليات','body':'تابعوا هنا أخبار الأنشطة والمسابقات والفعاليات المدرسية بعد نشرها من إدارة المدرسة.','tag':'أنشطة'},
    {'title':'التعلم رحلة مستمرة','body':'اكتشف الدروس والملخصات والاختبارات التعليمية في الأكاديمية.','tag':'تعليم'},
  ];
  @override void dispose(){searchCtrl.dispose();super.dispose();}
  void go(int i)=>setState(()=>tab=i);
  @override Widget build(BuildContext context){
    final pages=[homePage(),mediaPage(),academyPage(),achievementsPage(),innovationPage(),contactPage()];
    return Directionality(textDirection: TextDirection.rtl,child: Scaffold(
      appBar: AppBar(backgroundColor: burgundy, foregroundColor: Colors.white, title: Row(children:[Container(width:38,height:38,decoration:BoxDecoration(color:gold,borderRadius:BorderRadius.circular(12)),child:const Icon(Icons.school_rounded,color:burgundy)),const SizedBox(width:10),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('طلائع الغد الذكية',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),Text('TODAY PIONEERS SMART PORTAL',style:TextStyle(fontSize:9,letterSpacing:1.1))]))]), actions:[IconButton(tooltip:'المساعد الذكي',onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AssistantPage())),icon:const Icon(Icons.auto_awesome))]),
      body: Column(children:[Padding(padding:const EdgeInsets.fromLTRB(16,14,16,8),child:TextField(controller:searchCtrl,onChanged:(v)=>setState(()=>search=v),decoration:InputDecoration(hintText:'ابحث في الأخبار والدروس...',prefixIcon:const Icon(Icons.search),filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none)))),Expanded(child: search.trim().isNotEmpty?searchPage():pages[tab])]),
      bottomNavigationBar: NavigationBar(selectedIndex:tab,onDestinationSelected:go,backgroundColor:Colors.white,indicatorColor:gold.withValues(alpha: .2),destinations:const [NavigationDestination(icon:Icon(Icons.home_outlined),selectedIcon:Icon(Icons.home),label:'الرئيسية'),NavigationDestination(icon:Icon(Icons.campaign_outlined),label:'الإعلام'),NavigationDestination(icon:Icon(Icons.menu_book_outlined),label:'الأكاديمية'),NavigationDestination(icon:Icon(Icons.emoji_events_outlined),label:'الإنجازات'),NavigationDestination(icon:Icon(Icons.lightbulb_outline),label:'الابتكار'),NavigationDestination(icon:Icon(Icons.contact_mail_outlined),label:'تواصل')])
    ));
  }
  Widget homePage()=>ListView(padding:const EdgeInsets.all(16),children:[
    Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[burgundy,Color(0xFF9A3B52)],begin:Alignment.topRight,end:Alignment.bottomLeft),borderRadius:BorderRadius.circular(24)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Container(width:58,height:58,decoration:BoxDecoration(color:gold,borderRadius:BorderRadius.circular(18)),child:const Icon(Icons.school,size:34,color:burgundy)),const SizedBox(height:18),const Text('بوابة طلائع الغد الذكية',style:TextStyle(color:Colors.white,fontSize:24,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('مدارس طلائع الغد الأهلية النموذجية\nالجراحي – محافظة الحديدة – اليمن',style:TextStyle(color:Colors.white70,height:1.7)),const SizedBox(height:18),const Text('نكتشف المعرفة، ونصنع المستقبل.',style:TextStyle(color:gold,fontWeight:FontWeight.bold,fontSize:16))])),
    const SizedBox(height:22),const SectionTitle('استكشف البوابة','كل ما تحتاجه في مكان واحد'),GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:12,crossAxisSpacing:12,childAspectRatio:1.42,children:[FeatureCard('المركز الإعلامي','أخبار وتقارير وفعاليات',Icons.newspaper,()=>go(1)),FeatureCard('الأكاديمية التعليمية','دروس واختبارات',Icons.menu_book,()=>go(2)),FeatureCard('مساعد طلائع الغد','اسأل واستكشف',Icons.auto_awesome,()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AssistantPage()))),FeatureCard('سجل الإنجازات','نجاحات نفخر بها',Icons.emoji_events,()=>go(3)),FeatureCard('معرض الابتكار','أفكار ومشاريع الطلاب',Icons.lightbulb,()=>go(4)),FeatureCard('بوابة التواصل','تواصل مع المدرسة',Icons.support_agent,()=>go(5))]),
    const SizedBox(height:22),const SectionTitle('من أخبار البوابة','مواد تعريفية تجريبية'),...news.take(2).map((n)=>NewsCard(item:n)),const SizedBox(height:14),const Text('الرؤية: تعليم ملهم يصنع جيلًا واعيًا ومبدعًا.',style:TextStyle(color:ink,fontWeight:FontWeight.w600))]);
  Widget mediaPage()=>ListView(padding:const EdgeInsets.all(16),children:[const SectionTitle('المركز الإعلامي','أخبار وتقارير المدرسة'),...news.map((n)=>NewsCard(item:n)),const InfoPanel('معرض الصور والفيديو','سيظهر هنا محتوى المدرسة المرئي عند إضافته من الإدارة.',Icons.photo_library)]);
  Widget academyPage() => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      const SectionTitle('الأكاديمية التعليمية', 'اختر مجال التعلم'),
      ...['اللغة العربية', 'الرياضيات', 'العلوم', 'اللغة الإنجليزية', 'التقنية والابتكار'].map(
        (subject) => Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFF2E8E8),
              child: Icon(Icons.menu_book, color: burgundy),
            ),
            title: Text(subject),
            subtitle: const Text('محتوى تعريفي – أضف الدروس الرسمية من لوحة الإدارة لاحقًا'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 15),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => QuizPage(subject: subject)),
            ),
          ),
        ),
      ),
      const InfoPanel(
        'الاختبارات الإلكترونية',
        'اختبار تجريبي قصير مع تصحيح فوري وحفظ النتيجة على هذا الجهاز.',
        Icons.quiz,
      ),
    ],
  );
  Widget achievementsPage()=>ListView(padding:const EdgeInsets.all(16),children:[const SectionTitle('سجل الإنجازات','مساحة لتوثيق النجاحات'),const InfoPanel('إنجازات المدرسة','أضف الجوائز والشهادات والمراكز الرسمية هنا بعد التحقق منها.',Icons.emoji_events),const InfoPanel('إنجازات الطلاب','نحتفي بإبداعات طلابنا ومشاركاتهم المتميزة.',Icons.workspace_premium)]);
  Widget innovationPage()=>ListView(padding:const EdgeInsets.all(16),children:[const SectionTitle('معرض الابتكار','أفكار تصنع الغد'),const InfoPanel('مشاريع الطلاب','مساحة لعرض المشاريع والاختراعات مع صور ووصف لكل مشروع.',Icons.lightbulb),const InfoPanel('شارك ابتكارك','يمكن إرسال وصف المشروع عبر بوابة التواصل لمراجعته ونشره.',Icons.rocket_launch)]);
  Widget contactPage()=>ListView(padding:const EdgeInsets.all(16),children:[const SectionTitle('بوابة التواصل','نسعد بتواصلكم'),const InfoPanel('مدارس طلائع الغد الأهلية النموذجية','الجراحي – محافظة الحديدة – اليمن',Icons.location_on),Card(child:ListTile(leading:const Icon(Icons.phone,color:burgundy),title:const Text('التواصل مع فريق الدعم'),subtitle:const Text('اضغط لفتح خيارات التواصل'),onTap:openSupport)),const ContactForm()]);
  Widget searchPage(){final q=search.trim();final found=news.where((n)=>('${n['title']} ${n['body']}').contains(q)).toList();return ListView(padding:const EdgeInsets.all(16),children:[SectionTitle('نتائج البحث','عن: $q'),if(found.isEmpty)const Center(child:Padding(padding:EdgeInsets.all(30),child:Text('لا توجد نتائج مطابقة. جرّب كلمات أخرى.'))) else ...found.map((n)=>NewsCard(item:n)),const InfoPanel('بحث الدروس','يمكن توسيع فهرس البحث عند إضافة الدروس والملخصات الرسمية.',Icons.search)]);}
  Future<void> openSupport()async{final uri=Uri.parse('https://wa.me/967734366490');if(!await launchUrl(uri,mode:LaunchMode.externalApplication)&&mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تعذر فتح تطبيق التواصل.')));}
}

class SectionTitle extends StatelessWidget{final String title,sub;const SectionTitle(this.title,this.sub,{super.key});@override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold,color:burgundy)),const SizedBox(height:4),Text(sub,style:TextStyle(color:Colors.grey.shade600))]));}
class FeatureCard extends StatelessWidget{final String title,sub;final IconData icon;final VoidCallback onTap;const FeatureCard(this.title,this.sub,this.icon,this.onTap,{super.key});@override Widget build(BuildContext context)=>Card(clipBehavior:Clip.antiAlias,child:InkWell(onTap:onTap,child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:burgundy,size:28),const SizedBox(height:9),Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:3),Text(sub,style:TextStyle(fontSize:11,color:Colors.grey.shade600))]))));}
class NewsCard extends StatelessWidget{final Map<String,String> item;const NewsCard({required this.item,super.key});@override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(item['tag']??'',style:const TextStyle(color:gold,fontWeight:FontWeight.bold)),const SizedBox(height:5),Text(item['title']??'',style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16,color:burgundy)),const SizedBox(height:6),Text(item['body']??'',style:const TextStyle(height:1.6))])));}
class InfoPanel extends StatelessWidget{final String title,body;final IconData icon;const InfoPanel(this.title,this.body,this.icon,{super.key});@override Widget build(BuildContext context)=>Card(child:ListTile(contentPadding:const EdgeInsets.all(14),leading:CircleAvatar(backgroundColor:gold.withValues(alpha: .18),child:Icon(icon,color:burgundy)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Padding(padding:const EdgeInsets.only(top:5),child:Text(body,style:const TextStyle(height:1.5)))));}

class QuizPage extends StatefulWidget {
  final String subject;
  const QuizPage({required this.subject, super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  bool done = false;
  List<int> answers = [-1, -1, -1];
  final questions = [
    ('ما ناتج ٥ + ٣؟', ['٦', '٧', '٨'], 2),
    ('أيّ مما يلي كوكب؟', ['القمر', 'المريخ', 'الشمس'], 1),
    ('ما أول حرف في كلمة «علم»؟', ['ع', 'ل', 'م'], 0),
  ];

  Future<void> submitQuiz() async {
    setState(() => done = true);
    final score = List.generate(
      questions.length,
      (i) => answers[i] == questions[i].$3 ? 1 : 0,
    ).reduce((a, b) => a + b);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_quiz_score', score);
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('نتيجتك'),
        content: Text('حصلت على $score من ${questions.length}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('حسنًا'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('اختبار ${widget.subject}'),
      backgroundColor: burgundy,
      foregroundColor: Colors.white,
    ),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text(
          'اختبار تجريبي',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: burgundy),
        ),
        const Text('أسئلة عامة للتجربة وليست اختبارًا رسميًا.'),
        ...List.generate(questions.length, (i) => Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${i + 1}. ${questions[i].$1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                RadioGroup<int>(
                  groupValue: answers[i] < 0 ? null : answers[i],
                  onChanged: (value) {
                    if (!done && value != null) setState(() => answers[i] = value);
                  },
                  child: Column(
                    children: List.generate(3, (j) => RadioListTile<int>(
                      dense: true,
                      enabled: !done,
                      value: j,
                      title: Text(questions[i].$2[j]),
                    )),
                  ),
                ),
              ],
            ),
          ),
        )),
        ElevatedButton(
          onPressed: done || answers.contains(-1) ? null : submitQuiz,
          child: const Text('تصحيح الاختبار'),
        ),
        if (done)
          TextButton(
            onPressed: () => setState(() {
              done = false;
              answers = [-1, -1, -1];
            }),
            child: const Text('إعادة الاختبار'),
          ),
      ],
    ),
  );
}

class AssistantPage extends StatefulWidget{const AssistantPage({super.key});@override State<AssistantPage> createState()=>_AssistantPageState();}
class _AssistantPageState extends State<AssistantPage>{final ctrl=TextEditingController();final endpoint=TextEditingController();final messages=<Map<String,String>>[];bool busy=false;@override void initState(){super.initState();SharedPreferences.getInstance().then((p){endpoint.text=p.getString('ai_endpoint')??'';});}@override void dispose(){ctrl.dispose();endpoint.dispose();super.dispose();}
Future<void> send()async{final q=ctrl.text.trim();if(q.isEmpty||busy)return;setState((){messages.add({'role':'user','text':q});busy=true;});ctrl.clear();final url=endpoint.text.trim();if(url.isEmpty){setState((){messages.add({'role':'assistant','text':'المساعد الذكي غير مربوط حاليًا بخدمة ذكاء اصطناعي. يمكن للإدارة إعداد عنوان خادم API آمن من إعدادات الربط أدناه. لا تُدخل مفتاح API هنا.'});busy=false;});return;}try{final r=await http.post(Uri.parse(url),headers:{'Content-Type':'application/json'},body:jsonEncode({'message':q,'school':'مدارس طلائع الغد الأهلية النموذجية'})).timeout(const Duration(seconds:25));if(r.statusCode<200||r.statusCode>=300)throw Exception('HTTP ${r.statusCode}');final data=jsonDecode(r.body);final answer=(data is Map?(data['reply']??data['answer']??data['message']):null)?.toString();if(answer==null||answer.isEmpty)throw Exception('صيغة استجابة الخادم غير معروفة');setState(()=>messages.add({'role':'assistant','text':answer}));}catch(e){setState(()=>messages.add({'role':'assistant','text':'تعذر الاتصال بالمساعد الآن. تحقق من الإنترنت وعنوان الخادم. التفاصيل: $e'}));}finally{setState(()=>busy=false);}}
Future<void> saveEndpoint()async{final v=endpoint.text.trim();if(v.isNotEmpty&&!v.startsWith('https://')){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('استخدم عنوان HTTPS آمنًا.')));return;}final p=await SharedPreferences.getInstance();await p.setString('ai_endpoint',v);if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تم حفظ عنوان الخدمة على هذا الجهاز.')));}
@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('مساعد طلائع الغد'),backgroundColor:burgundy,foregroundColor:Colors.white),body:Column(children:[Expanded(child:messages.isEmpty?const Center(child:Padding(padding:EdgeInsets.all(25),child:Text('مرحبًا! اسأل عن أقسام البوابة أو اكتب سؤالك الدراسي.\n\nسيتم تفعيل الإجابات الذكية بعد ربط خادم AI آمن.',textAlign:TextAlign.center,style:TextStyle(height:1.8)))):ListView(padding:const EdgeInsets.all(14),children:messages.map((m)=>Align(alignment:m['role']=='user'?Alignment.centerLeft:Alignment.centerRight,child:Container(margin:const EdgeInsets.symmetric(vertical:5),padding:const EdgeInsets.all(12),constraints:const BoxConstraints(maxWidth:310),decoration:BoxDecoration(color:m['role']=='user'?burgundy:Colors.white,borderRadius:BorderRadius.circular(15)),child:Text(m['text']!,style:TextStyle(color:m['role']=='user'?Colors.white:ink,height:1.5))))).toList())),if(busy)const LinearProgressIndicator(),Padding(padding:const EdgeInsets.all(10),child:Row(children:[Expanded(child:TextField(controller:ctrl,onSubmitted:(_)=>send(),decoration:const InputDecoration(hintText:'اكتب سؤالك...',border:OutlineInputBorder()))),IconButton(onPressed:busy?null:send,icon:const Icon(Icons.send,color:burgundy))])),ExpansionTile(title:const Text('إعداد ربط الذكاء الاصطناعي'),subtitle:const Text('عنوان خادم HTTPS فقط – لا تضع مفتاحًا سريًا'),children:[Padding(padding:const EdgeInsets.all(12),child:Column(children:[TextField(controller:endpoint,decoration:const InputDecoration(labelText:'رابط API الآمن',hintText:'https://your-server.example/chat')),const SizedBox(height:8),ElevatedButton(onPressed:saveEndpoint,child:const Text('حفظ عنوان الخدمة'))]))]) ]));}

class ContactForm extends StatefulWidget{const ContactForm({super.key});@override State<ContactForm> createState()=>_ContactFormState();}
class _ContactFormState extends State<ContactForm>{final name=TextEditingController(),msg=TextEditingController();@override void dispose(){name.dispose();msg.dispose();super.dispose();}Future<void> submit()async{if(name.text.trim().isEmpty||msg.text.trim().isEmpty){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('يرجى كتابة الاسم والرسالة.')));return;}final text='السلام عليكم، أنا ${name.text.trim()}\n${msg.text.trim()}';final uri=Uri.parse('https://wa.me/967734366490?text=${Uri.encodeComponent(text)}');if(!await launchUrl(uri,mode:LaunchMode.externalApplication)&&mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تعذر فتح واتساب.')));}@override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('أرسل رسالة إلى فريق الدعم',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),TextField(controller:name,decoration:const InputDecoration(labelText:'الاسم')),const SizedBox(height:8),TextField(controller:msg,maxLines:4,decoration:const InputDecoration(labelText:'رسالتك')),const SizedBox(height:12),SizedBox(width:double.infinity,child:ElevatedButton.icon(onPressed:submit,icon:const Icon(Icons.send),label:const Text('إرسال عبر واتساب'))),const SizedBox(height:8),const Text('مطور البرنامج: يحي حميد سقيم',style:TextStyle(color:burgundy,fontWeight:FontWeight.bold))])));}

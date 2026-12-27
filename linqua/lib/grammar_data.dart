import 'package:flutter/material.dart';

class GrammarExample {
  final String en;
  final String tr;
  final String? note;

  const GrammarExample({
    required this.en,
    required this.tr,
    this.note,
  });
}

class GrammarSubTopic {
  final String id;
  final String title;
  final String subtitle;
  final String readingTime;
  final String summary;
  final String formula;
  final List<String> keyRules;
  final List<GrammarExample> examples;
  final String proTip;

  const GrammarSubTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    this.readingTime = "3 dk okuma",
    this.summary =
        "Bu alt konu için detaylı konu anlatımı, kullanım senaryoları ve istisnai kurallar Faz 3 (B2-C1) içerik güncellemesinde eklenecektir.",
    this.formula = "Subject + Verb + Object (Temel Yapı Şablonu)",
    this.keyRules = const [
      "Temel kullanım kuralı ve cümle içi pozisyonu burada yer alacak.",
      "Olumsuz ve soru cümlelerindeki yardımcı fiil dönüşümleri eklenecek.",
      "Zaman zarfları (Time Expressions) ve sinyal kelimeler listelenecek.",
    ],
    this.examples = const [
      GrammarExample(
        en: "This is a placeholder example sentence for this grammar rule.",
        tr: "Bu, ilgili gramer kuralı için hazırlanmış örnek bir şablon cümledir.",
        note: "Örnek cümle analizi ve vurgu notu",
      ),
      GrammarExample(
        en: "Practice makes perfect when learning structural rules.",
        tr: "Yapısal kuralları öğrenirken pratik yapmak mükemmelleştirir.",
      ),
    ],
    this.proTip =
        "İpucu: Bu yapıyı günlük konuşmada ve akademik metinlerde nasıl ayırt edebileceğinize dair püf noktası burada yer alacak.",
  });
}

class GrammarTopic {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final List<GrammarSubTopic> subTopics;

  const GrammarTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.subTopics,
  });
}

class GrammarLevelFolder {
  final String levelCode; // "A1-A2", "B1", "B2-B2+", "C1"
  final String title;
  final String subtitle;
  final Color primaryColor;
  final Color secondaryColor;
  final List<GrammarTopic> topics;

  const GrammarLevelFolder({
    required this.levelCode,
    required this.title,
    required this.subtitle,
    required this.primaryColor,
    required this.secondaryColor,
    required this.topics,
  });
}

// ============================================================================
// A1'DEN C1'E İNGİLİZCE GRAMER MÜFREDATI (FAZ 2: A1-A2 VE B1 TAM DOLU)
// ============================================================================
const List<GrammarLevelFolder> kGrammarCurriculum = [
  // ==========================================================================
  // 1. KLASÖR: A1 - A2 (TEMEL VE BAŞLANGIÇ SEVİYESİ - TAM DOLU)
  // ==========================================================================
  GrammarLevelFolder(
    levelCode: "A1-A2",
    title: "A1 - A2 Temel Seviye",
    subtitle: "Cümle kurulumu, temel zamanlar, zamirler ve günlük yapılar",
    primaryColor: Color(0xFF0D9488),
    secondaryColor: Color(0xFF115E59),
    topics: [
      GrammarTopic(
        id: "a1_to_be_pronouns",
        title: "1. To Be & Pronouns (Zamirler ve Olmak Fiili)",
        description: "İngilizcenin temel taşları, kişi zamirleri ve sahiplik yapıları",
        icon: Icons.person_pin_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_1_1",
            title: "Subject Pronouns (Özne Zamirleri)",
            subtitle: "I, you, he, she, it, we, they",
            readingTime: "2 dk okuma",
            summary:
                "İngilizcede cümleler kural olarak bir özne (Subject) ile başlar. Türkçede 'Geliyorum' dediğimizde özne fiilin içindeki ekte gizlidir; ancak İngilizcede eylemi kimin yaptığını belirtmek için fiilden önce mutlaka bir özne zamiri kullanmak zorunludur.",
            formula: "Subject Pronoun (I/You/We/They/He/She/It) + Verb",
            keyRules: [
              "'I' (Ben) zamiri cümlenin neresinde olursa olsun her zaman büyük harfle yazılır.",
              "'He' eril (erkek), 'She' dişil (kadın), 'It' ise cansız varlıklar, bitkiler ve cinsiyeti bilinmeyen hayvanlar için kullanılır.",
              "Birden fazla cansız varlık veya hayvandan bahsediyorsak artık 'It' değil, çoğul olan 'They' kullanılır.",
              "'You' hem tekil 'Sen' hem de çoğul/resmi 'Siz' anlamını karşılar.",
            ],
            examples: [
              GrammarExample(
                en: "She is a software engineer in London.",
                tr: "O, Londra'da bir yazılım mühendisidir.",
                note: "Kadın tekil özne için 'She' seçildi.",
              ),
              GrammarExample(
                en: "Look at those dogs! They are running very fast.",
                tr: "Şu köpeklere bak! Çok hızlı koşuyorlar.",
                note: "Hayvanlar çoğul olduğu için 'It' yerine 'They' kullanıldı.",
              ),
              GrammarExample(
                en: "My brother and I play tennis every weekend.",
                tr: "Kardeşim ve ben her hafta sonu tenis oynarız.",
                note: "'My brother and I' ifadesi 'We' (Biz) zamirine karşılık gelir.",
              ),
            ],
            proTip:
                "İpucu: Kendinizle birlikte bir başkasını özne yaparken ('Ali ve ben') İngilizce nezaket kuralı gereği her zaman önce karşı tarafı, sonra 'I' zamirini söyleyin: 'Ali and I' (Ben ve Ali değil).",
          ),
          GrammarSubTopic(
            id: "a1_1_2",
            title: "Verb 'To Be' (Present: am, is, are)",
            subtitle: "Durum, meslek, yaş, yer ve sıfat cümleleri",
            readingTime: "3 dk okuma",
            summary:
                "İngilizcede içinde hareket/eylem (koşmak, yüzmek, okumak) bulunmayan; sadece bir şeyin ne olduğunu, nasıl olduğunu veya nerede olduğunu anlatan isim ve sıfat cümlelerini kurmak için 'To Be' (am, is, are) yardımcı fiili kullanılır.",
            formula: "(+) S + am/is/are + İsim/Sıfat\n(-) S + am not / isn't / aren't\n(?) Am/Is/Are + S + ...?",
            keyRules: [
              "I -> am | He, She, It -> is | You, We, They -> are eşleşmesi sabittir.",
              "Olumsuz yaparken yardımcı fiilin hemen yanına 'not' eklenir (is not = isn't, are not = aren't).",
              "Soru sorarken 'am / is / are' cümlenin en başına, öznenin önüne çekilir.",
              "Yaş, açlık, susuzluk ve üşüme durumları İngilizcede 'have' ile değil, 'am/is/are' ile ifade edilir.",
            ],
            examples: [
              GrammarExample(
                en: "I am twenty-one years old and I am very hungry.",
                tr: "Yirmi bir yaşındayım ve çok açım.",
                note: "Yaş ve açlık durumları 'To Be' ile kurulur ('I have 21 years' denmez).",
              ),
              GrammarExample(
                en: "The weather isn't cold today; it is quite warm.",
                tr: "Bugün hava soğuk değil; oldukça ılık.",
                note: "Sıfatları özneye bağlamak için 'is / isn't' kullanıldı.",
              ),
              GrammarExample(
                en: "Are your parents at home right now?",
                tr: "Ebeveynlerin şu anda evde mi?",
                note: "'Your parents' çoğul (They) olduğu için soru 'Are' ile başladı.",
              ),
            ],
            proTip:
                "İpucu: Cümlede 'am, is, are' kullanıyorsanız, yanında yalın bir eylem fiili ASLA bulunamaz. 'I am agree' veya 'She is work' en sık yapılan başlangıç hatalarıdır; doğrusu 'I agree' ve 'She works' şeklindedir.",
          ),
          GrammarSubTopic(
            id: "a1_1_3",
            title: "Possessive Adjectives (İyelik Sıfatları)",
            subtitle: "my, your, his, her, its, our, their",
            readingTime: "2 dk okuma",
            summary:
                "Bir nesnenin veya kavramın kime ait olduğunu gösteren sıfatlardır (benim, senin, onun vb.). Adı üzerinde 'sıfat' oldukları için tek başlarına kullanılamazlar; arkalarından mutlaka ait olan ismi (my car, her book) getirmek zorundadırlar.",
            formula: "Possessive Adjective (my/your/his/her/its/our/their) + Noun",
            keyRules: [
              "İyelik sıfatından sonra mutlaka bir isim (Noun) gelmelidir.",
              "İngilizcede iyelik sıfatları sahip olunan nesnenin cinsiyetine göre değil, SAHİBİN cinsiyetine göre seçilir.",
              "Cansızlar ve hayvanlar için kullanılan 'its' (onun) kelimesinde kesme işareti (') yoktur.",
            ],
            examples: [
              GrammarExample(
                en: "Tom loves his sister and visits her every week.",
                tr: "Tom kız kardeşini sever ve onu her hafta ziyaret eder.",
                note: "Kız kardeş kadın olsa da, sahibi Tom (erkek) olduğu için 'his sister' denir.",
              ),
              GrammarExample(
                en: "The company changed its logo last month.",
                tr: "Şirket geçen ay logosunu değiştirdi.",
                note: "Şirket cansız tekil (it) olduğu için sahiplik sıfatı 'its' oldu.",
              ),
              GrammarExample(
                en: "We are looking for our keys.",
                tr: "Anahtarlarımızı arıyoruz.",
              ),
            ],
            proTip:
                "İpucu: 'Its' (onun) ile 'It's' (It is / It has) yazımını asla karıştırmayın. Eğer cümleye 'It is' koyduğunuzda anlam bozuluyorsa, kesme işaretsiz 'its' kullanmalısınız.",
          ),
          GrammarSubTopic(
            id: "a1_1_4",
            title: "Possessive Pronouns & Apostrophe ('s)",
            subtitle: "mine, yours, his, hers, ours, theirs & Ali's car",
            readingTime: "3 dk okuma",
            summary:
                "Daha önce bahsedilmiş bir ismi tekrar etmemek için 'benimki, seninki, onunki' anlamında kullanılan zamirlerdir. Ayrıca özel isimlere ve canlılara sahiplik eklemek için kesme işareti ('s) kullanılır.",
            formula: "Possessive Pronoun (Tek başına) | Owner + 's + Noun",
            keyRules: [
              "mine, yours, his, hers, ours, theirs kelimelerinden sonra ASLA isim gelmez.",
              "'its' kelimesinin zamir (onunki) olarak tek başına kullanımı yoktur.",
              "Tekil isimlere sahiplik eklerken ('s) kullanılır: 'Sarah's bag'.",
              "Sonu zaten '-s' ile biten düzenli çoğul isimlere sadece kesme işareti (') konur: 'The students' room' (Öğrencilerin odası).",
            ],
            examples: [
              GrammarExample(
                en: "This isn't my laptop. Mine is on the desk.",
                tr: "Bu benim bilgisayarım değil. Benimki masanın üzerinde.",
                note: "'Mine' kelimesi 'My laptop' öbeğinin tamamını tek başına karşılar.",
              ),
              GrammarExample(
                en: "Where is the children's playground?",
                tr: "Çocukların oyun alanı nerede?",
                note: "'Children' düzensiz çoğuldur (sonunda -s yoktur), bu yüzden 's alır.",
              ),
              GrammarExample(
                en: "A friend of mine helped me with the project.",
                tr: "Bir arkadaşım (arkadaşlarımdan biri) projede bana yardım etti.",
                note: "'A friend of + Possessive Pronoun' çok yaygın bir doğal kalıptır.",
              ),
            ],
            proTip:
                "İpucu: Cansız nesnelerin sahipliğinde genellikle ('s) yerine 'of' tercih edilir: 'The door of the car' (Arabanın kapısı) veya isim tamlaması yapılır: 'The car door'.",
          ),
          GrammarSubTopic(
            id: "a1_1_5",
            title: "Object Pronouns (Nesne Zamirleri)",
            subtitle: "me, you, him, her, it, us, them",
            readingTime: "2 dk okuma",
            summary:
                "Cümlede eylemi yapan değil, eylemden etkilenen (beni, bana, onu, ona, bizi, onlara) konumundaki zamirlerdir. Fiillerden veya edatlardan (to, for, with, at) hemen sonra kullanılırlar.",
            formula: "Verb / Preposition + Object Pronoun (me/you/him/her/it/us/them)",
            keyRules: [
              "Fiilden hemen sonra özne zamiri (I, he, she, they) gelemez; nesne zamiri (me, him, her, them) gelmelidir.",
              "with, for, to, about, without, between gibi tüm edatlardan (prepositions) sonra her zaman Object Pronoun kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Can you help us with these heavy boxes?",
                tr: "Bu ağır kutularda bize yardım edebilir misin?",
                note: "'help' fiilinden sonra 'we' değil 'us' kullanıldı.",
              ),
              GrammarExample(
                en: "This secret is strictly between you and me.",
                tr: "Bu sır kesinlikle seninle benim aramda.",
                note: "'between' bir edat olduğu için devamında 'I' değil 'me' alır.",
              ),
              GrammarExample(
                en: "I called her yesterday, but she didn't answer me.",
                tr: "Dün onu aradım ama bana cevap vermedi.",
              ),
            ],
            proTip:
                "İpucu: 'Between you and I' kulağa kibar gelse de gramer olarak yanlıştır. Edatlardan sonra daima nesne zamiri gelir: 'Between you and me'.",
          ),
          GrammarSubTopic(
            id: "a1_1_6",
            title: "Demonstratives (İşaret Sıfat ve Zamirleri)",
            subtitle: "this, that, these, those",
            readingTime: "2 dk okuma",
            summary:
                "Nesneleri veya kişileri mesafelerine (yakın/uzak) ve sayılarına (tekil/çoğul) göre işaret etmek için kullanılır. Yanlarına isim alırlarsa işaret sıfatı, tek başlarına kullanılırlarsa işaret zamiri olurlar.",
            formula: "Yakın Tekil: This | Uzak Tekil: That\nYakın Çoğul: These | Uzak Çoğul: Those",
            keyRules: [
              "Yakındaki tek bir şey için 'This' (Bu), çoğul şeyler için 'These' (Bunlar) kullanılır.",
              "Uzaktaki tek bir şey için 'That' (Şu/O), çoğul şeyler için 'Those' (Şunlar/Onlar) kullanılır.",
              "Zaman olarak şimdiki/yakın zaman 'this/these', geçmiş zaman ise 'that/those' ile ifade edilir.",
            ],
            examples: [
              GrammarExample(
                en: "These shoes are hurting my feet, but those over there look comfortable.",
                tr: "Bu ayakkabılar ayağımı acıtıyor ama şuradakiler rahat görünüyor.",
                note: "Yakındaki çoğul için 'These', uzaktaki çoğul için 'those' seçildi.",
              ),
              GrammarExample(
                en: "Hello, this is David speaking. Is that Mary?",
                tr: "Merhaba, ben David (telefonda). Sen Mary misin?",
                note: "Telefonda kendimizi tanıtırken 'this', karşı tarafı sorarken 'that' kullanılır.",
              ),
            ],
            proTip:
                "İpucu: 'This / That' kelimelerine gelen sorularda cevabı tekrardan 'This is...' diye değil, 'It is...' diye veririz. 'These / Those' sorularına ise 'They are...' ile cevap verilir.",
          ),
          GrammarSubTopic(
            id: "a1_1_7",
            title: "There is / There are (Varlık Bildirme)",
            subtitle: "Bir yerde bir şeyin var olduğunu veya olmadığını söyleme",
            readingTime: "3 dk okuma",
            summary:
                "Bir mekanda veya zamanda bir şeyin 'var' olduğunu ifade etmek için kullanılır. Buradaki 'There' kelimesi 'orada' anlamına gelmez; sadece cümleyi başlatan yapısal bir öznedir.",
            formula: "Tekil / Sayılamayan: There is (There's) + Noun\nÇoğul: There are + Plural Noun",
            keyRules: [
              "Sayılabilen tekil isimlerle ve sayılamayan (su, para, bilgi, trafik) isimlerle 'There is' kullanılır.",
              "Çoğul isimlerle 'There are' kullanılır.",
              "Olumsuz cümlede 'There isn't any...' veya 'There aren't any...' kalıbı yaygındır.",
              "Yan yana sıralanan birden fazla isim varsa, fiil Hemen Yanındaki İLK isme göre çekimlenir.",
            ],
            examples: [
              GrammarExample(
                en: "There is a lot of traffic on the bridge today.",
                tr: "Bugün köprüde çok fazla trafik var.",
                note: "'Traffic' sayılamayan (uncountable) bir isim olduğu için 'There is' aldı.",
              ),
              GrammarExample(
                en: "There is a laptop and three books on the table.",
                tr: "Masanın üzerinde bir bilgisayar ve üç kitap var.",
                note: "Toplamda dört eşya olsa da ilk isim ('a laptop') tekil olduğu için 'There is' kullanıldı.",
              ),
              GrammarExample(
                en: "Are there any empty seats in the front row?",
                tr: "Ön sırada hiç boş koltuk var mı?",
              ),
            ],
            proTip:
                "İpucu: 'Var' derken sahiplik bildiren 'Have/Has' ile 'There is/are' yapısını karıştırmayın. 'Odada iki pencere var' = 'There are two windows in the room' (Mekansal varlık).",
          ),
        ],
      ),
      GrammarTopic(
        id: "a1_nouns_articles",
        title: "2. Nouns, Articles & Quantifiers (İsimler ve Miktar)",
        description: "Sayılabilen/sayılamayan isimler, tanımlıklar ve miktar belirleyiciler",
        icon: Icons.category_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_2_1",
            title: "Singular & Plural Nouns (Tekil ve Çoğul İsimler)",
            subtitle: "Düzenli (-s, -es, -ies, -ves) ve Düzensiz Çoğullar",
            readingTime: "3 dk okuma",
            summary:
                "Sayılabilen isimleri çoğul yapmak için temel kural kelimenin sonuna '-s' eklemektir. Ancak kelimenin son harflerine göre yazım kuralları değişir ve bazı köklü kelimeler tamamen farklı bir kelimeye dönüşerek (Irregular) çoğul olur.",
            formula: "Regular: Noun + -s / -es / -ies / -ves\nIrregular: man->men, child->children, tooth->teeth",
            keyRules: [
              "Sonu -s, -ss, -sh, -ch, -x, -o ile biten kelimeler '-es' alır (bus->buses, watch->watches, potato->potatoes).",
              "Sonu 'Ünsüz + y' ile bitenlerde 'y' düşer ve '-ies' gelir (city->cities). Ancak 'Ünlü + y' ise sadece '-s' gelir (boy->boys).",
              "Sonu -f veya -fe ile biten birçok kelimede bu harfler düşüp '-ves' olur (wife->wives, leaf->leaves, wolf->wolves).",
              "Düzensiz çoğullar '-s' almaz: person->people, foot->feet, mouse->mice, sheep->sheep, fish->fish.",
            ],
            examples: [
              GrammarExample(
                en: "Three families moved into these new houses.",
                tr: "Üç aile bu yeni evlere taşındı.",
                note: "family -> families (ünsüz + y kuralı).",
              ),
              GrammarExample(
                en: "Many people brush their teeth twice a day.",
                tr: "Birçok insan dişlerini günde iki kez fırçalar.",
                note: "person -> people ve tooth -> teeth düzensiz çoğullardır.",
              ),
            ],
            proTip:
                "İpucu: 'Police', 'People' ve 'Cattle' kelimeleri sonunda '-s' olmamasına rağmen her zaman ÇOĞULDUR ve çoğul fiil alırlar: 'The police ARE coming.'",
          ),
          GrammarSubTopic(
            id: "a1_2_2",
            title: "Countable & Uncountable Nouns",
            subtitle: "Sayılabilen ve sayılamayan isim mantığı",
            readingTime: "4 dk okuma",
            summary:
                "İngilizcede isimler tane ile sayılabilenler (Countable) ve sıvı, toz, gaz, soyut kavram veya kütle halinde olup tane ile sayılamayanlar (Uncountable) olarak ikiye ayrılır. Bu ayrım, kullanacağımız miktar kelimelerini ve fiilin tekil/çoğul olmasını doğrudan belirler.",
            formula: "Countable: a/an, çoğul (-s) alabilir\nUncountable: a/an ALAMAZ, çoğul OLAMAZ, daima TEKİL fiil alır",
            keyRules: [
              "Sıvılar (water, coffee, oil), toz/tanecikler (sugar, rice, salt) ve materyaller (gold, wood, paper) sayılamaz.",
              "Soyut kavramlar (information, advice, news, homework, work, luck, time) kesinlikle sayılamaz.",
              "Grup isimleri (money, furniture, luggage, traffic, weather, bread) İngilizcede sayılamaz kabul edilir.",
              "Sayılamayan isimleri miktarlandırmak için ölçü kapları kullanılır: 'a piece of advice', 'two cups of coffee', 'a loaf of bread'.",
            ],
            examples: [
              GrammarExample(
                en: "Can you give me some advice about this job?",
                tr: "Bu iş hakkında bana biraz tavsiye verebilir misin?",
                note: "'Advice' sayılamaz; 'an advice' veya 'advices' KESİNLİKLE denmez.",
              ),
              GrammarExample(
                en: "The news is very surprising today.",
                tr: "Bugün haberler çok şaşırtıcı.",
                note: "'News' kelimesi '-s' ile bitse de sayılamazdır ve 'is' (tekil fiil) alır.",
              ),
            ],
            proTip:
                "İpucu: Türkçede 'Ekmekler, paralar, mobilyalar, bilgiler' diyebildiğimiz için beynimiz bunları İngilizcede de çoğul yapmaya çalışır. Money, Bread, Furniture, Information, Advice, Luggage kelimelerinin sonuna ASLA '-s' koymayın.",
          ),
          GrammarSubTopic(
            id: "a1_2_3",
            title: "Articles: A / An / The & Zero Article",
            subtitle: "Belirsiz, belirli ve tanımlıksız kullanım kuralları",
            readingTime: "4 dk okuma",
            summary:
                "Bir şeyden ilk kez ve genel olarak bahsederken 'a/an' (herhangi bir), dinleyicinin hangi nesneden bahsettiğimizi bildiği belirli durumlarda ise 'the' kullanılır. Genel çoğul ve soyut kavramlarda ise hiçbir tanımlık (Zero Article) kullanılmaz.",
            formula: "Ünsüz SES öncesi: a | Ünlü SES öncesi: an | Belirli/Tek olan: the",
            keyRules: [
              "'a' ve 'an' seçimi kelimenin ilk harfine göre değil, okunuştaki İLK SESE göre yapılır: 'a university' (/y/ sesi), 'an hour' (sessiz h).",
              "Dünyada tek olan şeyler (the sun, the moon, the internet, the sky) ve sıra sayıları (the first, the best) daima 'the' alır.",
              "Bir nesneden ilk bahsedişte 'a/an', ikinci bahsedişte artık bilindiği için 'the' kullanılır.",
              "Genel anlamda çoğul isimlerden ve öğün/spor/dil isimlerinden önce 'the' kullanılmaz (Life is short, I play football).",
            ],
            examples: [
              GrammarExample(
                en: "He is an honest man working at a European bank.",
                tr: "O, bir Avrupa bankasında çalışan dürüst bir adamdır.",
                note: "'honest' ünlü sesle (/o/) başladığı için 'an', 'European' ünsüz sesle (/y/) başladığı için 'a' aldı.",
              ),
              GrammarExample(
                en: "I saw a cat in the garden. The cat was sleeping.",
                tr: "Bahçede bir kedi gördüm. Kedi uyuyordu.",
                note: "İlk cümlede herhangi bir kedi (a cat), ikinci cümlede bahsedilen o kedi (The cat).",
              ),
            ],
            proTip:
                "İpucu: Müzik aletlerinden bahsederken 'the' kullanılır (play the piano, play the guitar), ancak sporlardan bahsederken asla kullanılmaz (play basketball, play chess).",
          ),
          GrammarSubTopic(
            id: "a1_2_4",
            title: "Some, Any, No (Temel Miktar Yapıları)",
            subtitle: "Biraz, birkaç ve hiç kavramlarının cümle tiplerine dağılımı",
            readingTime: "3 dk okuma",
            summary:
                "Kesin sayısını veya miktarını söylemek istemediğimiz hem sayılabilen çoğul hem de sayılamayan isimlerin önünde kullanılırlar. Cümlenin olumlu, olumsuz veya soru olması hangisini seçeceğimizi belirler.",
            formula: "Olumlu (+): some | Olumsuz (-) & Soru (?): any | Olumsuz fiilsiz (+): no",
            keyRules: [
              "'Some' olumlu cümlelerde sayılamayanlarla 'biraz', sayılabilen çoğullarla 'birkaç/bazı' anlamına gelir.",
              "'Any' olumsuz cümlelerde ve sorularda 'hiç' anlamında kullanılır.",
              "İstisna: İkram (Would you like...?) ve rica (Can I have...?) sorularında beklenen cevap 'Evet' olduğu için 'any' değil 'SOME' kullanılır.",
              "'No' kelimesi kendi içinde olumsuzluk barındırdığı için sadece olumlu çekimli fiillerle kullanılır (not any = no).",
            ],
            examples: [
              GrammarExample(
                en: "Would you like some coffee before we start?",
                tr: "Başlamadan önce biraz kahve ister misiniz?",
                note: "Soru cümlesi olmasına rağmen bir ikram/teklif olduğu için 'some' kullanıldı.",
              ),
              GrammarExample(
                en: "I have no time. (= I don't have any time.)",
                tr: "Hiç vaktim yok.",
                note: "'no' kullanıldığında fiil olumlu ('have') kalır; çift olumsuzluk yapılmaz.",
              ),
            ],
            proTip:
                "İpucu: Olumlu bir cümlede kullanılan 'any', 'herhangi bir (fark etmez)' anlamına gelir ve yanına TEKİL isim alır: 'You can take any bus.' (Herhangi bir otobüse binebilirsin).",
          ),
          GrammarSubTopic(
            id: "a1_2_5",
            title: "Much, Many, A lot of / Lots of",
            subtitle: "Çokluk bildiren miktar belirleyiciler",
            readingTime: "3 dk okuma",
            summary:
                "'Çok' kavramını ifade ederken ismin sayılabilir veya sayılamaz olması ve cümlenin olumlu/olumsuz yapısı devreye girer.",
            formula: "Uncountable (-/?): much | Countable Plural (-/?): many | Hepsiyle (+): a lot of",
            keyRules: [
              "'Much' sadece sayılamayan (uncountable) isimlerle, çoğunlukla olumsuz ve soru cümlelerinde kullanılır.",
              "'Many' sadece sayılabilen çoğul (plural) isimlerle kullanılır.",
              "'A lot of' (veya 'lots of') joker elemandır; hem sayılabilen hem sayılamayan isimlerle olumlu cümlelerde güvenle kullanılır.",
              "'Too much' ve 'Too many' aşırılık (gereğinden fazla, olumsuz bir çokluk) ifade eder.",
            ],
            examples: [
              GrammarExample(
                en: "We don't have much time, and there are too many tasks.",
                tr: "Çok vaktimiz yok ve haddinden fazla görev var.",
                note: "Time (sayılamaz) -> much | Tasks (sayılabilir çoğul) -> many.",
              ),
              GrammarExample(
                en: "She spends a lot of money on books.",
                tr: "Kitaplara çok para harcıyor.",
                note: "Olumlu cümlede 'much money' yerine 'a lot of money' çok daha doğaldır.",
              ),
            ],
            proTip:
                "İpucu: 'A lot of' arkasından bir isim geldiğinde 'of' alır (a lot of friends). Eğer arkasından isim gelmiyorsa ve fiili niteliyorsa 'of' düşer: 'Thank you a lot' veya 'I travel a lot'.",
          ),
          GrammarSubTopic(
            id: "a1_2_6",
            title: "A few / Few & A little / Little",
            subtitle: "Olumlu (yeterli) azlık ile olumsuz (yetersiz) azlık farkı",
            readingTime: "3 dk okuma",
            summary:
                "Az miktarda olan şeyleri anlatırken kullanılır. Başlarındaki 'a' harfi cümlenin duygusunu tamamen değiştirir: 'a few / a little' az ama yeterli (olumlu), 'few / little' ise neredeyse hiç yok, yetersiz (olumsuz) demektir.",
            formula: "Çoğul İsimlerle: a few (+) / few (-)\nSayılamayanlarla: a little (+) / little (-)",
            keyRules: [
              "'A few' = Birkaç tane (Az ama iş görür, olumlu) + Çoğul İsim.",
              "'Few' = Çok az, neredeyse hiç (Yetersiz, olumsuz) + Çoğul İsim.",
              "'A little' = Biraz (Az ama yeterli, olumlu) + Sayılamayan İsim.",
              "'Little' = Çok az, yok denecek kadar az (Yetersiz, olumsuz) + Sayılamayan İsim.",
            ],
            examples: [
              GrammarExample(
                en: "I have a little money, so we can buy two tickets.",
                tr: "Biraz param var, bu yüzden iki bilet alabiliriz.",
                note: "'a little' paranın az ama bilet almaya yetecek kadar olduğunu gösterir.",
              ),
              GrammarExample(
                en: "He is very lonely because he has few friends in this city.",
                tr: "Çok yalnız çünkü bu şehirde neredeyse hiç arkadaşı yok.",
                note: "Başında 'a' olmadığı için 'few' olumsuz ve yetersiz anlam kattı.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda ve konuşmada 'only' kelimesi varsa mutlaka 'a' olan versiyon kullanılır: 'only a few days' (sadece birkaç gün), 'only a little sugar' (sadece biraz şeker).",
          ),
          GrammarSubTopic(
            id: "a1_2_7",
            title: "How much & How many (Miktar Soruları)",
            subtitle: "Miktar, sayı ve fiyat sorma kalıpları",
            readingTime: "2 dk okuma",
            summary:
                "Bir şeyin ne kadar veya kaç tane olduğunu sormak için kullanılan soru kalıplarıdır.",
            formula: "How much + Uncountable Noun ...?\nHow many + Plural Countable Noun ...?",
            keyRules: [
              "Sayılamayan isimlerin miktarını veya bir ürünün fiyatını sorarken 'How much' kullanılır.",
              "Sayılabilen isimlerin adedini sorarken 'How many' kullanılır ve arkasındaki isim mutlaka ÇOĞUL olur.",
            ],
            examples: [
              GrammarExample(
                en: "How many languages can you speak fluently?",
                tr: "Kaç dili akıcı bir şekilde konuşabiliyorsun?",
                note: "'languages' sayılabilir çoğul olduğu için 'How many' seçildi.",
              ),
              GrammarExample(
                en: "How much luggage are we allowed to take on the plane?",
                tr: "Uçağa ne kadar bagaj almamıza izin veriliyor?",
                note: "'luggage' sayılamayan bir grup ismi olduğu için 'How much' ile soruldu.",
              ),
            ],
            proTip:
                "İpucu: 'How many' sorusundan sonra gelen ismin sonuna '-s' koymayı unutmayın ('How many student' değil, 'How many students').",
          ),
        ],
      ),
      GrammarTopic(
        id: "a1_basic_tenses",
        title: "3. Present & Past Tenses (Temel Zamanlar)",
        description: "Geniş zaman, şimdiki zaman, geçmiş zaman ve gelecek planları",
        icon: Icons.schedule_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_3_1",
            title: "Present Simple Tense (Geniş Zaman)",
            subtitle: "Alışkanlıklar, rutinler, doğa kanunları ve -s takısı",
            readingTime: "4 dk okuma",
            summary:
                "Günlük rutinlerimizi, düzenli tekrarlanan eylemleri, genel geçer doğruları, bilimsel gerçekleri ve tren/uçak/ders programı gibi resmi zaman çizelgelerini (timetables) anlatmak için kullanılır.",
            formula: "(+) I/You/We/They + V1 | He/She/It + V-s/es/ies\n(-) S + don't / doesn't + V1\n(?) Do / Does + S + V1?",
            keyRules: [
              "Olumlu cümlede özne He, She veya It ise fiilin sonuna '-s / -es / -ies' takısı gelir (works, goes, studies). Have fiili 'has' olur.",
              "Olumsuz (don't / doesn't) ve soru (Do / Does) cümlelerinde 'does' devreye girdiği an fiildeki '-s' takısı DÜŞER ve fiil yalın (V1) hale döner.",
              "Doğa kanunları ve bilimsel gerçekler her zaman bu zamanla kurulur.",
            ],
            examples: [
              GrammarExample(
                en: "Water boils at 100 degrees Celsius.",
                tr: "Su 100 santigrat derecede kaynar.",
                note: "Bilimsel gerçek; 'Water' (It) olduğu için fiil '-s' aldı.",
              ),
              GrammarExample(
                en: "She doesn't drink coffee in the evening.",
                tr: "O, akşamları kahve içmez.",
                note: "'doesn't' kullanıldığı için 'drinks' değil, yalın 'drink' kullanıldı.",
              ),
              GrammarExample(
                en: "The train leaves at 8:30 tomorrow morning.",
                tr: "Tren yarın sabah 8:30'da kalkıyor.",
                note: "Yarın olsa bile resmi tarife/çizelge olduğu için Present Simple kullanılır.",
              ),
            ],
            proTip:
                "İpucu: Geniş zamanda en sık yapılan hata 'He doesn't knows' demektir. 'Does' veya 'Doesn't' bir mıknatıs gibidir; fiildeki '-s' harfini kendine çeker ve fiili tertemiz (yalın) bırakır.",
          ),
          GrammarSubTopic(
            id: "a1_3_2",
            title: "Adverbs of Frequency (Sıklık Zarfları)",
            subtitle: "always, usually, often, sometimes, rarely, never",
            readingTime: "3 dk okuma",
            summary:
                "Bir eylemin ne sıklıkla yapıldığını gösteren zarflardır. Cümle içinde nereye yerleştirildikleri, cümlenin fiil yapısına göre katı bir kurala bağlıdır.",
            formula: "S + Adverb + Main Verb (I always get up early)\nS + am/is/are + Adverb (She is always late)",
            keyRules: [
              "Sıklık zarfları normal eylem fiillerinden ÖNCE, ancak 'am, is, are' (To Be) yardımcı fiillerinden SONRA gelir.",
              "'Never', 'Rarely', 'Seldom' ve 'Hardly ever' cümleye zaten olumsuz anlam katar; bu kelimelerle birlikte 'don't / doesn't' KULLANILMAZ.",
              "'Every day', 'once a week', 'twice a month' gibi uzun sıklık ifadeleri cümlenin en sonunda yer alır.",
            ],
            examples: [
              GrammarExample(
                en: "He is never angry, and he always smiles.",
                tr: "O asla kızgın değildir ve her zaman gülümser.",
                note: "'is'ten sonra (is never), ancak 'smiles' ana fiilinden önce (always smiles) geldi.",
              ),
              GrammarExample(
                en: "I hardly ever watch television.",
                tr: "Neredeyse hiç televizyon izlemem.",
                note: "'Hardly ever' olumsuz anlam taşıdığı için fiil olumlu ('watch') çekimlendi.",
              ),
            ],
            proTip:
                "İpucu: Bir eylemin sıklığını sormak için kullanılan soru kalıbı daima 'How often...?' şeklindedir: 'How often do you work out?'",
          ),
          GrammarSubTopic(
            id: "a1_3_3",
            title: "Present Continuous Tense (Şimdiki Zaman)",
            subtitle: "Konuşma anında devam eden eylemler ve geçici durumlar",
            readingTime: "3 dk okuma",
            summary:
                "Tam şu anda (konuşma esnasında) gerçekleşmekte olan eylemleri, bugünlerde geçici olarak yaptığımız işleri, değişen trendleri ve yakın gelecekteki kesinleşmiş organizasyonları anlatır.",
            formula: "(+) S + am/is/are + V-ing\n(-) S + am not / isn't / aren't + V-ing\n(?) Am/Is/Are + S + V-ing?",
            keyRules: [
              "Yardımcı fiil 'am/is/are' unutulursa cümle gramer olarak eksik kalır ('I working' YANLIŞ -> 'I am working' DOĞRU).",
              "Bugünlerde devam eden geçici durumlar için (o saniye yapmıyor olsak bile) kullanılır: 'I am reading a great book these days.'",
              "'Always' veya 'constantly' ile kullanıldığında karşı tarafın yaptığı sinir bozucu bir alışkanlığı eleştirir.",
              "now, right now, at the moment, currently, Look!, Listen! en önemli sinyal kelimeleridir.",
            ],
            examples: [
              GrammarExample(
                en: "Listen! Someone is playing the violin upstairs.",
                tr: "Dinle! Üst katta biri keman çalıyor.",
                note: "'Listen!' ünlemi eylemin tam şu an gerçekleştiğini kanıtlar.",
              ),
              GrammarExample(
                en: "You are always losing your keys!",
                tr: "Sürekli anahtarlarını kaybedip duruyorsun! (Şikayet)",
                note: "Present Continuous + always yapısı memnuniyetsizlik ve sitem bildirir.",
              ),
            ],
            proTip:
                "İpucu: Saat, yer ve karşı tarafın onayı belli olan yakın gelecek planlarında (randevu, uçak bileti) 'will' yerine Present Continuous tercih edilir: 'I am meeting the manager at 3 PM tomorrow.'",
          ),
          GrammarSubTopic(
            id: "a1_3_4",
            title: "State Verbs vs. Action Verbs (Durum Fiilleri)",
            subtitle: "-ing takısı almayan zihin, duygu ve sahiplik fiilleri",
            readingTime: "4 dk okuma",
            summary:
                "İngilizcede fiziksel bir hareket bildirmeyen; duyguları, düşünceyi, sahipliği ve algıyı ifade eden fiillere 'State (Stative) Verbs' denir. Bu fiiller konuşma anında gerçekleşiyor olsa bile Continuous (-ing) formuna GİRMEZLER, Present Simple ile çekimlenirler.",
            formula: "YANLIŞ: I am knowing / I am wanting\nDOĞRU: I know / I want (Şu an bile olsa)",
            keyRules: [
              "Zihin fiilleri: know, believe, understand, remember, forget, think (kanaat anlamında), suppose, mean.",
              "Duygu fiilleri: love, like, hate, prefer, want, need, wish.",
              "Sahiplik ve Algı fiilleri: have (sahip olmak), own, belong, seem, appear, look (görünmek), smell, taste.",
              "İstisna: Bazı fiiller anlam değiştirerek '-ing' alabilir. Örneğin 'think' (düşünmek/sanmak -> -ing almaz) vs 'thinking of' (planlamak -> -ing alır).",
            ],
            examples: [
              GrammarExample(
                en: "I don't understand what you mean right now.",
                tr: "Şu anda ne demek istediğini anlamıyorum.",
                note: "Cümlede 'right now' olmasına rağmen 'understand' ve 'mean' durum fiili olduğu için '-ing' almadı.",
              ),
              GrammarExample(
                en: "The chef is tasting the soup. It tastes delicious.",
                tr: "Şef çorbanın tadına bakıyor (eylem). Tadı harika geliyor (durum).",
                note: "İlk cümlede fiziksel eylem (is tasting), ikinci cümlede çorbanın durumu (tastes) anlatıldı.",
              ),
            ],
            proTip:
                "İpucu: 'Have' fiili 'sahip olmak' anlamındaysa asla -ing almaz ('I have a car'). Ancak 'duş almak, yemek yemek, eğlenmek' gibi deyimsel bir eylemse -ing alır: 'I am having breakfast right now.'",
          ),
          GrammarSubTopic(
            id: "a1_3_5",
            title: "Past Simple: Was / Were",
            subtitle: "'To Be' fiilinin geçmiş zaman hali",
            readingTime: "2 dk okuma",
            summary:
                "Şimdiki zamandaki 'am, is, are' yapısının geçmiş zamandaki tam karşılığıdır. Geçmişteki bir durumu, konumu, yaşı veya özelliği anlatırken (eylem yoksa) kullanılır.",
            formula: "I / He / She / It -> was (wasn't)\nYou / We / They -> were (weren't)",
            keyRules: [
              "Tekil öznelerle (I, He, She, It) 'was', çoğul öznelerle ve 'You' ile 'were' kullanılır.",
              "Bu yapıda 'did' veya 'didn't' kesinlikle kullanılmaz; soru sorarken 'Was/Were' başa gelir.",
              "'Born' (doğmak) kelimesi her zaman pasif olarak 'was/were born' şeklinde kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Where were you last night? Your phone was off.",
                tr: "Dün gece neredeydin? Telefonun kapalıydı.",
              ),
              GrammarExample(
                en: "Atatürk was born in 1881 in Salonika.",
                tr: "Atatürk 1881'de Selanik'te doğdu.",
              ),
            ],
            proTip:
                "İpucu: İçinde eylem olmayan geçmiş cümlelerde ('Dün çok yorgundum') sakın 'I didn't tired' demeyin; 'tired' bir sıfattır ve 'I was/wasn't tired' şeklinde kurulur.",
          ),
          GrammarSubTopic(
            id: "a1_3_6",
            title: "Past Simple: Regular & Irregular Verbs",
            subtitle: "Geçmişte tamamlanmış eylemler (V2 ve did/didn't)",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte belirli bir zamanda başlamış ve tamamen bitmiş eylemleri anlatır. Olumlu cümlelerde fiilin 2. hali (V2) kullanılırken, olumsuz ve soru cümlelerinde 'did / didn't' yardımcı fiili devreye girer.",
            formula: "(+) S + V2 (-ed veya düzensiz)\n(-) S + didn't + V1 (Yalın)\n(?) Did + S + V1 (Yalın)?",
            keyRules: [
              "Düzenli fiiller '-ed' alır (work -> worked). Düzensiz fiiller ise tamamen değişir (go -> went, see -> saw, buy -> bought).",
              "Olumsuz ('didn't') veya soru ('Did') cümlesi kurulduğu anda fiil 2. halden 1. (yalın) hale geri döner.",
              "yesterday, last night/week/year, two days ago, in 2015 gibi net geçmiş zaman ifadeleriyle kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "We went to Rome last summer, but we didn't visit the museum.",
                tr: "Geçen yaz Roma'ya gittik ama müzeyi ziyaret etmedik.",
                note: "Olumlu kısımda V2 ('went'), olumsuz kısımda 'didn't + V1 (visit)' kullanıldı.",
              ),
              GrammarExample(
                en: "When did they graduate from university?",
                tr: "Üniversiteden ne zaman mezun oldular?",
              ),
            ],
            proTip:
                "İpucu: 'Did you went?' veya 'I didn't saw' en yaygın hatalardır. Cümlede 'did' veya 'didn't' varsa fiil her zaman V1 (yalın) olmak zorundadır.",
          ),
          GrammarSubTopic(
            id: "a1_3_7",
            title: "Past Continuous Tense",
            subtitle: "Geçmişte belirli bir anda devam etmekte olan eylemler",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişte spesifik bir saatte veya başka bir olay yaşandığı sırada yarıda olan, devam etmekte olan ('yapıyordum, ediyordum') süreçleri anlatır.",
            formula: "(+) S + was / were + V-ing\n(-) S + wasn't / weren't + V-ing\n(?) Was / Were + S + V-ing?",
            keyRules: [
              "I, He, She, It -> was + V-ing | You, We, They -> were + V-ing.",
              "Geçmişteki bir hikayenin arka planını (atmosferi) betimlerken kullanılır: 'The sun was shining and birds were singing.'",
              "Geçmişte aynı anda paralel olarak devam eden iki uzun eylem 'while' ile bağlanabilir.",
            ],
            examples: [
              GrammarExample(
                en: "At this time yesterday, I was flying to Berlin.",
                tr: "Dün tam bu saatte Berlin'e uçuyordum.",
                note: "Sadece 'dün' deseydi Past Simple olurdu; 'dün bu saatte' dediği için süreç (Past Continuous) vurgulandı.",
              ),
              GrammarExample(
                en: "While I was cooking dinner, my roommate was cleaning the living room.",
                tr: "Ben akşam yemeği pişirirken ev arkadaşım oturma odasını temizliyordu.",
              ),
            ],
            proTip:
                "İpucu: Durum fiilleri (know, want, believe, have-sahiplik) şimdiki zamanda olduğu gibi geçmiş zamanda da '-ing' ALAMAZLAR. 'I was knowing' yerine 'I knew' denir.",
          ),
          GrammarSubTopic(
            id: "a1_3_8",
            title: "When & While Bağlaçları",
            subtitle: "Uzun süren eylemi kesen kısa eylem kurgusu",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişte devam etmekte olan uzun bir eylem (Past Continuous) sürerken, aniden araya girip onu bölen kısa bir eylemi (Past Simple) birbirine bağlamak için 'When' (-dığında) ve 'While / As' (-iken) bağlaçları kullanılır.",
            formula: "When + Past Simple (V2), Past Continuous\nWhile / As + Past Continuous (was/were V-ing), Past Simple (V2)",
            keyRules: [
              "'While' ve 'As' bağlaçlarından hemen sonra genellikle uzun süren süreç (was/were + V-ing) gelir.",
              "'When' bağlacından sonra çoğunlukla anlık/kısa eylem (V2) gelir; ancak 'When' esnektir, bazen uzun eylemle de kullanılabilir.",
              "Bağlaçlı cümle başta ise iki cümle arasına virgül (,) konur; bağlaç ortada ise virgül konmaz.",
            ],
            examples: [
              GrammarExample(
                en: "While we were walking in the park, it suddenly started to rain.",
                tr: "Biz parkta yürüyorken aniden yağmur yağmaya başladı.",
                note: "Yürümek uzun arka plan eylemi (were walking), yağmurun başlaması anlık olay (started).",
              ),
              GrammarExample(
                en: "I was taking a shower when the electricity went out.",
                tr: "Elektrikler kesildiğinde duş alıyordum.",
              ),
            ],
            proTip:
                "İpucu: Geçmişte art arda (kronolojik sırayla) gerçekleşen iki kısa eylem varsa ikisi de Past Simple (V2) olur: 'When the alarm rang, I woke up immediately.' (Alarm çaldığında hemen uyandım).",
          ),
          GrammarSubTopic(
            id: "a1_3_9",
            title: "Future: Be Going To",
            subtitle: "Önceden planlanmış niyetler ve güçlü kanıta dayalı tahminler",
            readingTime: "3 dk okuma",
            summary:
                "Konuşma anından önce karar verilmiş gelecek planlarını (niyetleri) ve şu an gözümüzün önünde duran somut bir kanıta dayanarak yaptığımız 'olacağı kesin' tahminleri anlatır.",
            formula: "S + am / is / are + going to + V1 (Yalın)",
            keyRules: [
              "Önceden alınmış kararlar ve niyetler için kullanılır.",
              "Gözle görülür bir kanıt varsa (kara bulutlar, skordaki büyük fark vb.) gerçekleşmek üzere olan olaylar için kullanılır.",
              "Günlük konuşma dilinde 'going to' sıklıkla 'gonna' olarak kısaltılır (Yazı dilinde kullanılmaz).",
            ],
            examples: [
              GrammarExample(
                en: "Look at those dark clouds! It is going to rain soon.",
                tr: "Şu kara bulutlara bak! Yakında yağmur yağacak.",
                note: "Kara bulutlar somut bir kanıt olduğu için 'will' yerine 'is going to' kullanıldı.",
              ),
              GrammarExample(
                en: "We are going to buy a new car next month; we saved enough money.",
                tr: "Gelecek ay yeni bir araba alacağız; yeterince para biriktirdik.",
                note: "Para biriktirilmiş olması kararın önceden alındığını (planlı olduğunu) gösterir.",
              ),
            ],
            proTip:
                "İpucu: 'Go' ve 'Come' fiilleriyle 'going to go / going to come' demek tekrara düştüğü için, bunların yerine doğrudan Present Continuous kullanılır: 'I am going to Paris' (I am going to go değil).",
          ),
          GrammarSubTopic(
            id: "a1_3_10",
            title: "Future: Will / Won't",
            subtitle: "Konuşma anında alınan kararlar, sözler, teklifler ve kişisel tahminler",
            readingTime: "3 dk okuma",
            summary:
                "Önceden planlanmamış, tam konuşma esnasında (spontane) verilen kararları, söz vermeleri, gönüllü yardımları ve kanıta dayanmayan kişisel tahminleri ifade eder.",
            formula: "(+) S + will ('ll) + V1\n(-) S + will not (won't) + V1\n(?) Will + S + V1?",
            keyRules: [
              "Telefon çaldığında 'Ben bakarım' veya restoranda menüye bakıp 'Balık alacağım' gibi anlık kararlar daima 'will' ile kurulur.",
              "I think, I believe, I hope, probably, maybe, perhaps, I'm sure gibi ifadelerle kişisel tahmin yapılırken 'will' tercih edilir.",
              "Söz verirken (I promise), tehdit ederken veya yardım teklif ederken kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Your bag looks very heavy. I will help you carry it.",
                tr: "Çantan çok ağır görünüyor. Taşımanda sana yardım edeceğim.",
                note: "O an görülüp verilen spontane yardım kararı.",
              ),
              GrammarExample(
                en: "I think artificial intelligence will change education completely.",
                tr: "Bence yapay zeka eğitimi tamamen değiştirecek.",
                note: "'I think' ile başlayan kişisel öngörü.",
              ),
            ],
            proTip:
                "İpucu: 'I/We' özneleriyle teklif veya öneri sorusu sorarken 'Will I...?' yerine her zaman 'Shall I / Shall we...?' kullanılır: 'Shall we dance?' veya 'Shall I open the window?'",
          ),
          GrammarSubTopic(
            id: "a1_3_11",
            title: "Present Perfect Tense (Giriş)",
            subtitle: "Hayat tecrübeleri ve etkisi süren yakın geçmiş",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte ne zaman yapıldığı önemli olmayan (veya bilinmeyen) hayat tecrübelerini ve geçmişte gerçekleşip sonucu/etkisi şu anda göz önünde olan olayları anlatır. Türkçede birebir karşılığı yoktur; geçmiş ile şu an arasındaki köprüdür.",
            formula: "(+) S + have / has + V3 (Past Participle)\n(-) S + haven't / hasn't + V3\n(?) Have / Has + S + V3?",
            keyRules: [
              "Olayın NE ZAMAN olduğu (yesterday, 2 hours ago, in 2020) cümlede KESİNLİKLE belirtilmez.",
              "Ever (hiç - soruda), Never (hiç - olumsuz anlamda), Just (henüz/az önce), Already (çoktan), Yet (henüz - olumsuz ve soruda cümle sonunda) en temel zarflarıdır.",
              "'Gone to' (gitti ve hala orada) ile 'Been to' (gitti, bulundu ve geri döndü) ayrımı çok önemlidir.",
            ],
            examples: [
              GrammarExample(
                en: "I have lost my keys, so I can't enter the house right now.",
                tr: "Anahtarlarımı kaybettim, bu yüzden şu an eve giremiyorum.",
                note: "Kaybetme eylemi geçmişte oldu ama sonucu (eve girememe) şu anda devam ediyor.",
              ),
              GrammarExample(
                en: "Have you ever tried sushi? — No, I have never eaten it.",
                tr: "Hiç suşi denedin mi? — Hayır, hiç yemedim.",
                note: "Hayat boyu tecrübe sorusu ve cevabı.",
              ),
            ],
            proTip:
                "İpucu: Bir cümlede 'yesterday', 'last week' veya 'When...?' sorusu gördüğünüz an Present Perfect (have/has V3) seçeneğini doğrudan eleyin; zaman belliyse Past Simple (V2) zorunludur.",
          ),
        ],
      ),
      GrammarTopic(
        id: "a1_modals_imperatives",
        title: "4. Basic Modals & Imperatives (Kip Fiilleri)",
        description: "Yetenek, izin, tavsiye ve zorunluluk bildiren temel yapılar",
        icon: Icons.bolt_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_4_1",
            title: "Imperatives & Let's (Emir ve Öneri)",
            subtitle: "Yönergeler, uyarılar ve birlikte yapma teklifleri",
            readingTime: "2 dk okuma",
            summary:
                "Karşımızdaki kişiye doğrudan bir komut, tarif, yol tarifi veya uyarı verirken cümleye özne koymadan doğrudan yalın fiille (V1) başlarız. Kendimizin de dahil olduğu grup önerilerinde ise 'Let's' (Hadi ... yapalım) kullanılır.",
            formula: "(+) V1 + Object! (Open the door)\n(-) Don't + V1! (Don't touch it)\nÖneri: Let's (not) + V1",
            keyRules: [
              "Emir cümlelerinde özne (You) söylenmez, cümle doğrudan yalın fiille başlar.",
              "Sıfatlarla emir/tavsiye verirken başına 'Be' getirilir: 'Be quiet!' (Sessiz ol!), 'Don't be late!' (Geç kalma!).",
              "'Let's' (Let us) kalıbının olumsuzu 'Let's not + V1' şeklindedir.",
            ],
            examples: [
              GrammarExample(
                en: "Turn left at the traffic lights and don't drive too fast.",
                tr: "Trafik ışıklarından sola dön ve çok hızlı sürme.",
              ),
              GrammarExample(
                en: "It's raining heavily. Let's not go out tonight.",
                tr: "Şiddetli yağmur yağıyor. Bu akşam dışarı çıkmayalım.",
              ),
            ],
            proTip:
                "İpucu: Bir emir cümlesinin başına veya sonuna 'please' eklemek, komutu nazik bir ricaya dönüştürür.",
          ),
          GrammarSubTopic(
            id: "a1_4_2",
            title: "Can / Can't & Could / Couldn't",
            subtitle: "Şimdiki ve geçmişteki genel yetenek ile olasılık",
            readingTime: "3 dk okuma",
            summary:
                "'Can', şu an sahip olduğumuz yetenekleri, olasılıkları ve izinleri anlatır. 'Could' ise 'can' kipinin geçmiş halidir ve geçmişteki genel yeteneklerimizi ifade eder.",
            formula: "S + can / can't / could / couldn't + V1 (Yalın Fiil)",
            keyRules: [
              "Tüm modal (kip) fiillerinden sonra gelen ana fiil her zaman YALIN (V1) haldedir; '-s', '-ed', 'to' veya '-ing' almaz.",
              "'Can' + not birleşik yazılır: 'cannot' (veya can't).",
              "Geçmişte genel bir yetenekten bahsederken 'could' kullanılır: 'I could swim when I was five.'",
            ],
            examples: [
              GrammarExample(
                en: "She can speak three languages, but she can't drive a car.",
                tr: "Üç dil konuşabiliyor ama araba süremiyor.",
              ),
              GrammarExample(
                en: "My grandfather could run marathons when he was young.",
                tr: "Dedem gençken maraton koşabilirdi.",
              ),
            ],
            proTip:
                "İpucu: 'Could' kelimesi soru ve rica cümlelerinde kullanıldığında geçmiş zaman değildir; şimdiki zamanda 'Can'den daha KİBAR bir rica/olasılık bildirir.",
          ),
          GrammarSubTopic(
            id: "a1_4_3",
            title: "Polite Requests & Permission (Rica ve İzin)",
            subtitle: "Can I, Could you, May I, Would you like...?",
            readingTime: "2 dk okuma",
            summary:
                "Günlük hayatta birinden bir şey rica ederken, izin isterken veya bir şey ikram ederken kullanılan nezaket kalıplarıdır.",
            formula: "İzin: Can I / Could I / May I + V1?\nRica: Can you / Could you / Would you + V1?\nİkram: Would you like + Noun / to V1?",
            keyRules: [
              "'May I...?' izin isterken en resmi ve kibar formdur (Kural olarak 'May you...?' diye soru sorulmaz).",
              "'Would you like...?' (İster misiniz?) ile 'Do you like...?' (Sever misiniz?) birbirinden tamamen farklıdır.",
            ],
            examples: [
              GrammarExample(
                en: "Could you please send me the report by email?",
                tr: "Raporu bana e-posta ile gönderebilir misiniz lütfen?",
              ),
              GrammarExample(
                en: "Would you like to join us for dinner tonight?",
                tr: "Bu akşam akşam yemeği için bize katılmak ister misiniz?",
                note: "'Would like' arkasından fiil gelirse mutlaka 'to + V1' alır.",
              ),
            ],
            proTip:
                "İpucu: 'Could I borrow your pen?' gibi kibar izin sorularına cevap verirken 'Yes, you could' denmez; izin o an verildiği için 'Yes, you can' veya 'Of course' denir.",
          ),
          GrammarSubTopic(
            id: "a1_4_4",
            title: "Must vs. Have to (Zorunluluk ve Yasaklar)",
            subtitle: "must, have to, mustn't ve don't have to farkı",
            readingTime: "4 dk okuma",
            summary:
                "Olumlu cümlelerde hem 'must' hem de 'have to' zorunluluk (-meli/-malı, zorunda) bildirir. Ancak olumsuz hale geçtiklerinde anlamları birbirinden tamamen kopar: 'mustn't' kesin yasak bildirirken, 'don't have to' zorunluluk olmadığını (seçenek olduğunu) gösterir.",
            formula: "İçsel/Kişisel: must + V1 | Dışsal Kural: have/has to + V1\nYasak: mustn't + V1 | Gerek Yok: don't/doesn't have to + V1",
            keyRules: [
              "'Must' konuşmacının kendi içinden gelen zorunlulukları veya güçlü tavsiyeleri; 'Have to' ise yasa, okul veya iş yeri gibi dış kuralları anlatır.",
              "'Must' kipinin geçmiş veya gelecek hali yoktur; geçmiş zorunluluk için 'had to', gelecek için 'will have to' kullanılır.",
              "MUSTN'T = Yasaktır! Yapmamalısın! (Tehlikeli veya kurallara aykırı).",
              "DON'T HAVE TO = Yapmana gerek yok (İstersen yapabilirsin ama zorunlu değilsin).",
            ],
            examples: [
              GrammarExample(
                en: "Passengers mustn't smoke on the airplane.",
                tr: "Yolcular uçakta sigara içmemelidir (Kesin yasak).",
              ),
              GrammarExample(
                en: "Tomorrow is Sunday, so I don't have to wake up early.",
                tr: "Yarın pazar, bu yüzden erken uyanmak zorunda değilim.",
                note: "Erken uyanmak yasak değil, sadece gerek yok ('don't have to').",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda en çok sorulan tuzak 'mustn't' ile 'don't have to' farkıdır. Cümlede bir kural ihlali veya ceza/tehlike varsa 'mustn't', rahatlama veya özgürlük varsa 'don't have to' seçin.",
          ),
          GrammarSubTopic(
            id: "a1_4_5",
            title: "Should / Shouldn't (Tavsiye)",
            subtitle: "Öğüt verme, beklenti ve doğru olanı belirtme",
            readingTime: "2 dk okuma",
            summary:
                "Birine öğüt verirken, ne yapmasının iyi veya doğru olacağını söylerken kullanılır. 'Must' kadar sert bir zorunluluk içermez.",
            formula: "S + should / shouldn't + V1 (Yalın)",
            keyRules: [
              "Genellikle 'I think you should...' veya 'I don't think you should...' kalıbıyla birlikte kullanılır.",
              "Olumsuz tavsiye verirken İngilizler 'I think you shouldn't go' yerine 'I don't think you should go' demeyi tercih eder.",
            ],
            examples: [
              GrammarExample(
                en: "You look exhausted. You should take a few days off.",
                tr: "Çok bitkin görünüyorsun. Birkaç gün izin almalısın.",
              ),
              GrammarExample(
                en: "Children shouldn't spend too much time in front of screens.",
                tr: "Çocuklar ekran karşısında çok fazla vakit geçirmemelidir.",
              ),
            ],
            proTip:
                "İpucu: Birinden tavsiye isterken 'Should I...?' kalıbını kullanabilirsiniz: 'What should I wear to the interview?'",
          ),
          GrammarSubTopic(
            id: "a1_4_6",
            title: "May & Might (Temel Olasılık)",
            subtitle: "Şu an veya gelecek için %50 ihtimal bildirme",
            readingTime: "2 dk okuma",
            summary:
                "Emin olmadığımız, gerçekleşme ihtimali yarı yarıya olan durumları ('belki olur, olabilir') anlatmak için kullanılır. 'May' ve 'Might' arasında anlam olarak çok küçük bir fark vardır ('might' biraz daha düşük ihtimaldir).",
            formula: "S + may / might (not) + V1",
            keyRules: [
              "'May not' ve 'Might not' olumsuz ihtimal bildirir (Mayn't diye bir kısaltma kullanılmaz).",
              "Gelecekteki belirsiz planlar için 'will' yerine 'may/might' kullanmak çok daha doğrudur.",
            ],
            examples: [
              GrammarExample(
                en: "Take your umbrella with you; it might rain later.",
                tr: "Şemsiyeni yanına al; daha sonra yağmur yağabilir.",
              ),
              GrammarExample(
                en: "She may not come to the party tonight because she is busy.",
                tr: "Meşgul olduğu için bu akşam partiye gelmeyebilir.",
              ),
            ],
            proTip:
                "İpucu: 'May be' (iki kelime: yardımcı fiil + fiil) cümlenin yüklemidir ('He may be at home'). Bitişik yazılan 'Maybe' ise sadece 'Belki' anlamına gelen bir zarftır ve cümle başında kullanılır ('Maybe he is at home').",
          ),
        ],
      ),
      GrammarTopic(
        id: "a1_adjectives_adverbs",
        title: "5. Adjectives & Adverbs (Sıfatlar ve Zarflar)",
        description: "Niteleme, durum zarfları, karşılaştırma ve en üstünlük dereceleri",
        icon: Icons.auto_awesome_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_5_1",
            title: "Adjectives vs. Adverbs of Manner",
            subtitle: "İsmi niteleyen sıfatlar ile fiili niteleyen zarflar (-ly)",
            readingTime: "3 dk okuma",
            summary:
                "Sıfatlar (Adjectives) isimleri niteler ve 'Nasıl bir kişi/nesne?' sorusuna cevap verir. Durum zarfları (Adverbs of Manner) ise eylemleri (fiilleri) niteler ve eylemin 'Nasıl yapıldığını?' anlatır.",
            formula: "Adjective + Noun (a careful driver)\nVerb + Adverb (drives carefully)",
            keyRules: [
              "Birçok sıfatın sonuna '-ly' eklenerek zarf elde edilir: quick -> quickly, slow -> slowly, happy -> happily.",
              "DÜZENSİZ ZARFLAR (-ly almazlar): good (iyi) -> well (iyi bir şekilde), fast -> fast, hard -> hard, late -> late, early -> early.",
              "look, feel, smell, sound, taste, seem, be gibi durum/duyu fiillerinden sonra zarf değil, SIFAT kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "She speaks English very fluently because she studies hard.",
                tr: "Çok sıkı çalıştığı için İngilizceyi çok akıcı konuşuyor.",
                note: "'fluently' konuşma eylemini, 'hard' çalışma eylemini niteleyen zarflardır ('hardly' neredeyse hiç demektir!).",
              ),
              GrammarExample(
                en: "Your new perfume smells wonderful.",
                tr: "Yeni parfümün harika kokuyor.",
                note: "'smell' duyu fiili olduğu için 'wonderfully' değil, sıfat olan 'wonderful' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Sonu '-ly' ile biten her kelime zarf değildir! 'Friendly' (canayakın), 'Lovely' (sevimli), 'Lonely' (yalnız) ve 'Silly' (aptalca) kelimeleri birer SIFATTIR.",
          ),
          GrammarSubTopic(
            id: "a1_5_2",
            title: "Comparative Adjectives (Karşılaştırma)",
            subtitle: "İki kişi veya nesneyi kıyaslama (-er / more ... than)",
            readingTime: "3 dk okuma",
            summary:
                "İki varlığı belirli bir özellik (büyüklük, hız, fiyat vb.) açısından birbiriyle kıyaslarken sıfatların Comparative (daha ...) formu kullanılır.",
            formula: "Kısa Sıfatlar: Adj + -er + than (taller than)\nUzun Sıfatlar: more / less + Adj + than (more expensive than)",
            keyRules: [
              "Tek heceli kısa sıfatların sonuna '-er' gelir: cheap -> cheaper, big -> bigger, easy -> easier.",
              "İki veya daha fazla heceli uzun sıfatların önüne 'more' (daha çok) veya 'less' (daha az) gelir: more comfortable.",
              "DÜZENSİZLER: good -> better, bad -> worse, far -> farther/further, little -> less, much/many -> more.",
              "Karşılaştırma vurgusunu güçlendirmek için sıfatın önüne 'much, a lot, far' (çok daha) veya 'a bit, slightly' (biraz daha) eklenebilir.",
            ],
            examples: [
              GrammarExample(
                en: "Health is much more important than money.",
                tr: "Sağlık paradan çok daha önemlidir.",
                note: "'important' uzun sıfat olduğu için 'more' aldı; 'much' ise 'çok daha' vurgusu kattı.",
              ),
              GrammarExample(
                en: "The traffic today is worse than it was yesterday.",
                tr: "Bugünkü trafik dünkünden daha kötü.",
                note: "bad -> worse düzensiz dönüşümü.",
              ),
            ],
            proTip:
                "İpucu: Zaten '-er' almış bir sıfata veya düzensiz bir karşılaştırmaya ASLA 'more' eklenmez ('more better' veya 'more faster' kesinlikle yanlıştır).",
          ),
          GrammarSubTopic(
            id: "a1_5_3",
            title: "Superlative Adjectives (En Üstünlük)",
            subtitle: "Bir grup içindeki 'en' dereceyi belirtme (the -est / the most)",
            readingTime: "3 dk okuma",
            summary:
                "En az üç veya daha fazla varlıktan oluşan bir grup içinde bir tanesinin 'en üstün' (en büyük, en pahalı, en iyi) olduğunu belirtmek için kullanılır.",
            formula: "Kısa Sıfatlar: the + Adj-est (the tallest)\nUzun Sıfatlar: the most / the least + Adj (the most beautiful)",
            keyRules: [
              "Superlative sıfatların önünde kural olarak her zaman 'the' (veya my, his gibi bir iyelik sıfatı) bulunur.",
              "DÜZENSİZLER: good -> the best, bad -> the worst, far -> the farthest/furthest, little -> the least, much/many -> the most.",
              "Cümlenin devamında bir mekan/yer varsa 'in' (in the world, in the class), bir zaman dilimi veya çoğul grup varsa 'of' (of my life, of all) edatı kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Mount Everest is the highest mountain in the world.",
                tr: "Everest Dağı dünyanın en yüksek dağıdır.",
                note: "'the world' bir yer/mekan olduğu için 'of the world' değil 'in the world' kullanıldı.",
              ),
              GrammarExample(
                en: "That was the most boring movie I have ever watched.",
                tr: "O, hayatımda izlediğim en sıkıcı filmdi.",
                note: "Superlative yapılar 'I have ever + V3' kalıbıyla çok sık birlikte kullanılır.",
              ),
            ],
            proTip:
                "İpucu: Sadece iki şey arasında kıyaslama yapılıyorsa Superlative (-est/most) değil, Comparative (-er/more) kullanılır.",
          ),
          GrammarSubTopic(
            id: "a1_5_4",
            title: "As ... As Eşitlik Yapısı",
            subtitle: "İki varlığın aynı derecede olduğunu veya olmadığını gösterme",
            readingTime: "2 dk okuma",
            summary:
                "İki şeyin birbirine eşit olduğunu ('... kadar ...') veya eşit olmadığını anlatmak için kullanılır. İki 'as' arasına giren sıfat veya zarf hiçbir ek (-er, more vb.) almaz, tamamen yalın kalır.",
            formula: "(+) as + Yalın Sıfat/Zarf + as\n(-) not as (so) + Yalın Sıfat/Zarf + as",
            keyRules: [
              "İki 'as' arasındaki sıfat kesinlikle yalın olmalıdır ('as taller as' YANLIŞ -> 'as tall as' DOĞRU).",
              "Miktar karşılaştırırken 'as much + sayılamayan + as' ve 'as many + çoğul isim + as' kullanılır.",
              "'The same ... as' (... ile aynı) kalıbı da benzer işlev görür.",
            ],
            examples: [
              GrammarExample(
                en: "Learning Dart is not as difficult as you think.",
                tr: "Dart öğrenmek düşündüğün kadar zor değil.",
              ),
              GrammarExample(
                en: "Please send me the files as soon as possible (ASAP).",
                tr: "Lütfen dosyaları bana mümkün olduğunca çabuk gönder.",
              ),
            ],
            proTip:
                "İpucu: Katları ifade ederken 'twice as ... as' (iki katı kadar) veya 'three times as ... as' (üç katı kadar) kalıbı kullanılır: 'This house is twice as big as ours.'",
          ),
          GrammarSubTopic(
            id: "a1_5_5",
            title: "Too & Enough (Aşırılık ve Yeterlilik)",
            subtitle: "too + sıfat vs. sıfat + enough / enough + isim",
            readingTime: "3 dk okuma",
            summary:
                "'Too' bir özelliğin gereğinden/istenen ölçüden fazla olduğunu ve bu yüzden olumsuz bir sonuç doğurduğunu anlatır. 'Enough' ise yeterli miktarda veya derecede olmayı ifade eder.",
            formula: "too + Adjective/Adverb (+ to V1)\nAdjective/Adverb + enough (+ to V1)\nenough + Noun (enough money)",
            keyRules: [
              "'Very' olumlu veya nötr bir çokluktur; 'Too' ise problem yaratan bir aşırılıktır ('The coffee is too hot to drink' = İçilemeyecek kadar sıcak).",
              "'Enough' kelimesi sıfat ve zarflardan SONRA (old enough, fast enough), ancak isimlerden ÖNCE (enough time, enough chairs) gelir.",
            ],
            examples: [
              GrammarExample(
                en: "The box is too heavy for me to lift.",
                tr: "Kutu benim kaldırabileceğimden çok daha ağır (Kaldıramam).",
              ),
              GrammarExample(
                en: "He isn't experienced enough to manage this department.",
                tr: "Bu departmanı yönetmek için yeterince deneyimli değil.",
                note: "'experienced' bir sıfat olduğu için 'enough' ondan sonra geldi.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda boşluktan hemen sonra bir İSİM varsa 'enough + noun', bir SIFAT varsa 'too + adjective' seçilir.",
          ),
        ],
      ),
      GrammarTopic(
        id: "a1_prepositions_questions",
        title: "6. Prepositions, Questions & Conjunctions",
        description: "Yer/zaman edatları, soru kelimeleri ve temel bağlaçlar",
        icon: Icons.help_center_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "a1_6_1",
            title: "Prepositions of Time: IN, ON, AT",
            subtitle: "Genelden özele (Yıl/Ay -> Gün -> Saat) zaman piramidi",
            readingTime: "3 dk okuma",
            summary:
                "Zaman ifadelerinin önüne gelen bu üç edat, zaman diliminin büyüklüğüne göre sıralanır: En geniş zamanlar (yıllar, aylar, mevsimler) 'IN', orta ölçekli günler ve tarihler 'ON', en spesifik noktalar (saatler, anlar) 'AT' alır.",
            formula: "IN: Aylar, Yıllar, Mevsimler, Yüzyıllar, Günün Bölümleri\nON: Günler, Tam Tarihler, Özel Gün+Part\nAT: Saatler, Gece, Hafta Sonu, Bayramlar",
            keyRules: [
              "IN: in May, in 2026, in summer, in the morning / afternoon / evening, in two weeks.",
              "ON: on Monday, on 15th May, on Friday morning, on my birthday, on New Year's Day.",
              "AT: at 7 o'clock, at midnight, at noon, at night, at the weekend, at the moment.",
              "DİKKAT: this, next, last, every, tomorrow, yesterday kelimelerinin önüne IN/ON/AT KESİNLİKLE GELMEZ.",
            ],
            examples: [
              GrammarExample(
                en: "The conference starts at 9 AM on Monday in October.",
                tr: "Konferans ekim ayında pazartesi günü saat 9'da başlıyor.",
                note: "Saat -> at | Gün -> on | Ay -> in.",
              ),
              GrammarExample(
                en: "I usually study in the morning, but I prefer working at night.",
                tr: "Genellikle sabahları çalışırım ama geceleri çalışmayı tercih ederim.",
                note: "Günün bölümleri 'in' alır ancak 'at night' kural dışı sabittir.",
              ),
            ],
            proTip:
                "İpucu: Normalde 'in the morning' deriz; ancak sabahın önüne bir gün ismi gelirse edat güne uyar ve 'ON' olur: 'on Saturday morning'.",
          ),
          GrammarSubTopic(
            id: "a1_6_2",
            title: "Prepositions of Place & Movement",
            subtitle: "Konum (in, on, at, under, between) ve Yön (to, into, through)",
            readingTime: "3 dk okuma",
            summary:
                "Varlıkların nerede bulunduğunu ve nereye doğru hareket ettiğini gösteren edatlardır.",
            formula: "Sınırları Belli İç Alan: IN | Yüzey Üstü: ON | Spesifik Nokta/Kurum: AT",
            keyRules: [
              "Ulaşım araçlarında: Ayakta yürüyebildiğimiz büyük araçlarda (on the bus/train/plane/ship) ve bineklerde (on a bike/horse) 'ON'; eğilerek bindiğimiz küçük araçlarda (in a car/taxi) 'IN' kullanılır.",
              "Between (iki şeyin arasında) vs. Among (ikiden fazla şeyin/kalabalığın arasında).",
              "Hareket edatları: into (içine doğru), out of (içinden dışarı), across (karşıdan karşıya), through (içinden boydan boya - tünel/orman), towards (-e doğru).",
            ],
            examples: [
              GrammarExample(
                en: "I left my wallet on the bus while going to work.",
                tr: "İşe giderken cüzdanımı otobüste unuttum.",
                note: "Toplu taşıma araçlarında 'in the bus' değil 'on the bus' kullanılır.",
              ),
              GrammarExample(
                en: "The train went through the long tunnel.",
                tr: "Tren uzun tünelin içinden geçti.",
              ),
            ],
            proTip:
                "İpucu: 'Home' kelimesi yön bildirirken (eve gitmek/gelmek) önüne 'to' edatı almaz: 'Go home / Come home / Arrive home'. Konum bildirirken ise 'at home' olur.",
          ),
          GrammarSubTopic(
            id: "a1_6_3",
            title: "Wh- Questions (Soru Kelimeleri)",
            subtitle: "Who, What, Where, When, Why, Which, Whose, How",
            readingTime: "3 dk okuma",
            summary:
                "'Evet/Hayır' yerine detaylı bilgi almak için cümlenin en başına getirilen soru kelimeleridir.",
            formula: "Wh- Word + Auxiliary (do/does/did/is/can) + Subject + Main Verb?",
            keyRules: [
              "What (Ne), Who (Kim), Where (Nerede/Nereye), When (Ne zaman), Why (Neden), Which (Hangisi - sınırlı seçenek), Whose (Kimin).",
              "How türevleri: How long (Ne kadar süre), How far (Ne kadar uzaklıkta), How often (Ne sıklıkla), How old (Kaç yaşında).",
              "Özne Soruları (Subject Questions): Eğer sorulan şey cümlenin öznesiyse ('Kim kırdı?', 'Ne oldu?'), 'do/does/did' yardımcı fiili KULLANILMAZ, fiil doğrudan çekimlenir.",
            ],
            examples: [
              GrammarExample(
                en: "Who called you last night? vs. Who did you call last night?",
                tr: "Dün gece seni kim aradı? vs. Dün gece kimi aradın?",
                note: "İlk soruda arayan kişi (özne) sorulduğu için 'did' kullanılmadı.",
              ),
              GrammarExample(
                en: "Whose car is parked in front of our garage?",
                tr: "Garajımızın önüne kimin arabası park edilmiş?",
                note: "'Whose' (Kimin) ile 'Who's' (Who is) birbirine karıştırılmamalıdır.",
              ),
            ],
            proTip:
                "İpucu: 'What does he look like?' dış görünüşü (uzun, sarışın), 'What is he like?' karakteri (kibar, dürüst), 'What does he like?' ise sevdiği hobileri sorar.",
          ),
          GrammarSubTopic(
            id: "a1_6_4",
            title: "Basic Conjunctions (Temel Bağlaçlar)",
            subtitle: "and, but, or, so, because",
            readingTime: "2 dk okuma",
            summary:
                "İki bağımsız cümleyi veya kelimeyi anlam ilişkisine (ekleme, zıtlık, seçenek, neden, sonuç) göre birbirine bağlayan temel bağlaçlardır.",
            formula: "Neden + so + Sonuç | Sonuç + because + Neden",
            keyRules: [
              "'And' paralel bilgileri ekler; 'But' zıtlık oluşturur; 'Or' seçenek sunar.",
              "Olumsuz cümlelerde iki şeyi sıralarken 'and' yerine 'or' kullanılır: 'He doesn't smoke or drink.'",
              "'Because' (çünkü) arkasından nedeni, 'So' (bu yüzden) ise arkasından sonucu getirir.",
            ],
            examples: [
              GrammarExample(
                en: "I missed the bus because I woke up late.",
                tr: "Otobüsü kaçırdım çünkü geç uyandım.",
              ),
              GrammarExample(
                en: "I woke up late, so I missed the bus.",
                tr: "Geç uyandım, bu yüzden otobüsü kaçırdım.",
              ),
            ],
            proTip:
                "İpucu: İngilizcede aynı cümlede hem 'because' hem 'so' birlikte KULLANILMAZ; sadece birini seçmelisiniz.",
          ),
          GrammarSubTopic(
            id: "a1_6_5",
            title: "Zero & First Conditional (Temel Koşul)",
            subtitle: "Doğa kanunları (Type 0) ve gerçekleşmesi muhtemel şartlar (Type 1)",
            readingTime: "3 dk okuma",
            summary:
                "Şart cümlelerinin ilk iki basamağıdır. Zero Conditional her zaman doğru olan bilimsel gerçekleri ve alışkanlıkları; First Conditional ise gelecekte gerçekleşmesi oldukça muhtemel gerçekçi şartları anlatır.",
            formula: "Type 0: If + Present Simple, Present Simple\nType 1: If + Present Simple, will / can / may / Imperative + V1",
            keyRules: [
              "Type 0'da 'If' yerine 'When' de kullanılabilir çünkü sonuç %100 kesindir.",
              "Type 1'de cümle geleceği anlatsa bile, 'If' (yan cümle) kısmında ASLA 'will' kullanılmaz; geniş zaman (Present Simple) kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "If you heat ice, it melts. (Zero Conditional)",
                tr: "Buzu ısıtırsan erir.",
                note: "Her zaman geçerli bilimsel kural.",
              ),
              GrammarExample(
                en: "If it rains tomorrow, we will cancel the picnic. (First Conditional)",
                tr: "Yarın yağmur yağarsa pikniği iptal edeceğiz.",
                note: "'If it will rain' denmez; şart kısmında 'rains' (Present Simple) zorunludur.",
              ),
            ],
            proTip:
                "İpucu: Altın Kural — 'If' ve 'When' gibi zaman/şart bağlaçlarının hemen arkasındaki yan cümlede 'will' veya 'would' kullanılmaz.",
          ),
        ],
      ),
    ],
  ),

  // ==========================================================================
  // 2. KLASÖR: B1 (ORTA SEVİYE - INTERMEDIATE - TAM DOLU)
  // ==========================================================================
  GrammarLevelFolder(
    levelCode: "B1",
    title: "B1 Orta Seviye",
    subtitle: "Mükemmel zamanlar, edilgen çatı, dolaylı anlatım ve bağlaçlar",
    primaryColor: Color(0xFF2563EB),
    secondaryColor: Color(0xFF1E40AF),
    topics: [
      GrammarTopic(
        id: "b1_intermediate_tenses",
        title: "1. Intermediate Tenses (B1 Zaman Sistemleri)",
        description: "Geçmiş ve şimdi arasındaki köprüler, süreç odaklı zamanlar",
        icon: Icons.timelapse_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b1_1_1",
            title: "Present Perfect vs. Past Simple",
            subtitle: "Belirsiz/etkisi süren geçmiş ile kapanmış zamanlı geçmiş farkı",
            readingTime: "4 dk okuma",
            summary:
                "İngilizce öğrenenlerin en çok zorlandığı ayrımdır. Olayın gerçekleştiği zaman dilimi tamamen bitmişse (dün, geçen yıl, 1999'da) veya ölmüş bir kişiden bahsediliyorsa Past Simple (V2) kullanılır. Zaman belirtilmemişse, süreç bitmemişse (this week, today, so far) veya olayın sonucu şu anı etkiliyorsa Present Perfect (have/has V3) kullanılır.",
            formula: "Zaman Belli / Kapanmış: S + V2 (Past Simple)\nZaman Belirsiz / Süreç Açık: S + have/has + V3 (Present Perfect)",
            keyRules: [
              "Past Simple sinyalleri: yesterday, ... ago, last ..., in 2010, when I was a child, When...? soruları.",
              "Present Perfect sinyalleri: lately, recently, so far, up to now, since, for, this morning (sabah bitmediyse).",
              "Bir haberi ilk kez verirken Present Perfect ('I have bought a car'), detaylarına (nereden, ne zaman, kaça) girerken Past Simple ('I bought it yesterday') kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Shakespeare wrote many plays. vs. My sister has written three books so far.",
                tr: "Shakespeare birçok oyun yazdı. vs. Kız kardeşim şu ana kadar üç kitap yazdı.",
                note: "Shakespeare hayatta olmadığı için dönem kapanmıştır (V2); kız kardeşim hayatta olduğu için daha fazla yazabilir (has V3).",
              ),
              GrammarExample(
                en: "I lived in Izmir for five years. vs. I have lived in Mugla for three years.",
                tr: "Beş yıl İzmir'de yaşadım (Artık yaşamıyorum). vs. Üç yıldır Muğla'da yaşıyorum (Hala oradayım).",
              ),
            ],
            proTip:
                "İpucu: Diyaloglarda ilk cümle genellikle Present Perfect ile açılır ('Have you seen John?'), devamındaki yer ve zaman detayları ise Past Simple ile sürer ('Yes, I saw him at the cafe ten minutes ago').",
          ),
          GrammarSubTopic(
            id: "b1_1_2",
            title: "For, Since, Ago, Still, Already, Yet",
            subtitle: "Zaman ve süreç zarflarının ince ayrımları",
            readingTime: "3 dk okuma",
            summary:
                "Mükemmel zamanlarda (Perfect Tenses) ve geçmiş zamanda eylemin süresini, başlangıç noktasını ve tamamlanma durumunu gösteren zarflardır.",
            formula: "For + Süreç (for 3 hours) | Since + Başlangıç (since 2020 / since I came)\nZaman + Ago (2 days ago -> Sadece V2)",
            keyRules: [
              "'For' toplam süreyi (ne kadar zamandır?), 'Since' ise eylemin başladığı net noktayı (-den beri) gösterir.",
              "'Since' bir bağlaç olarak iki cümleyi bağladığında, since'in içindeki cümle Past Simple (V2), ana cümle ise Present Perfect olur.",
              "'Already' (çoktan - beklenenden erken) olumlu cümlede; 'Yet' (henüz) olumsuz ve soru cümlelerinin en sonunda kullanılır.",
              "'Still' (hala) olumsuz cümlede yardımcı fiilden ÖNCE gelir ve gecikmeden duyulan rahatsızlığı vurgular: 'He still hasn't replied.'",
            ],
            examples: [
              GrammarExample(
                en: "We have known each other since we started university.",
                tr: "Üniversiteye başladığımızdan beri birbirimizi tanıyoruz.",
                note: "Ana cümle 'have known' (Present Perfect), since cümlesi 'started' (V2).",
              ),
              GrammarExample(
                en: "I have already finished the report, but the manager hasn't read it yet.",
                tr: "Raporu çoktan bitirdim ama müdür henüz okumadı.",
              ),
            ],
            proTip:
                "İpucu: 'For' kelimesinden sonra genellikle bir sayı veya 'a long time / ages' gelir. 'Since' kelimesinden sonra ise takvim/saat başlangıcı (Monday, May, 5 o'clock) veya V2 bir cümle gelir.",
          ),
          GrammarSubTopic(
            id: "b1_1_3",
            title: "Present Perfect Continuous",
            subtitle: "Geçmişte başlayıp hala devam eden eylemler (have/has been V-ing)",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte başlamış, kesintisiz olarak şu ana kadar devam etmiş ve hala sürmekte olan (veya az önce bitip fiziksel izi üzerinde duran) eylemleri anlatır. Present Perfect Simple eylemin 'sonucuna ve sayısına' odaklanırken, Continuous formu eylemin 'sürecine ve ne kadar sürdüğüne' odaklanır.",
            formula: "S + have / has + been + V-ing (for / since / all day)",
            keyRules: [
              "Süreç vurgusu: all day, all morning, for hours, How long...? sorularında önceliklidir.",
              "Yorgunluk, nefes nefese kalma, üstün başın boya olması gibi görünür bir sonucun sebebini açıklarken kullanılır.",
              "DİKKAT: Cümlede 'kaç tane, kaç kez' (three cups, twice, five pages) gibi net bir miktar/sayı varsa Continuous KULLANILAMAZ, Present Perfect Simple (have/has V3) kullanılır.",
              "Durum fiilleri (know, like, belong, have-sahiplik) bu zamanda kullanılmaz.",
            ],
            examples: [
              GrammarExample(
                en: "I have been waiting for the bus for forty minutes in the rain!",
                tr: "Yağmurda kırk dakikadır otobüs bekliyorum!",
                note: "Hala beklemeye devam ediyor ve süreç vurgulanıyor.",
              ),
              GrammarExample(
                en: "I have been reading this book all week. I have read 200 pages so far.",
                tr: "Bütün hafta bu kitabı okuyorum (Süreç). Şu ana kadar 200 sayfa okudum (Miktar/Sonuç).",
                note: "Süreç için 'have been reading', sayfa sayısı verildiği an 'have read' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: 'Know' fiili durum fiili olduğu için 'Onu 10 yıldır tanıyorum' derken 'I have been knowing him' YANLIŞTIR; 'I have known him for 10 years' denmelidir.",
          ),
          GrammarSubTopic(
            id: "b1_1_4",
            title: "Past Perfect Simple (Geçmişin Geçmişi)",
            subtitle: "Geçmişteki bir olaydan daha önce tamamlanmış eylemler (had + V3)",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte gerçekleşmiş iki olaydan kronolojik olarak DAHA ÖNCE olanı vurgulamak için kullanılır. Tek başına durduk yere kullanılmaz; mutlaka geçmişteki başka bir referans olaya (Past Simple) bağlıdır.",
            formula: "1. Olay (Daha Eski): S + had + V3 | 2. Olay (Daha Yeni): S + V2",
            keyRules: [
              "After / As soon as + Past Perfect (had V3), Past Simple (V2).",
              "Before / By the time + Past Simple (V2), Past Perfect (had V3).",
              "Geçmişteki bir anda bir şeyin neden öyle olduğunu açıklarken kullanılır: 'He wasn't hungry because he had already eaten.'",
            ],
            examples: [
              GrammarExample(
                en: "When we arrived at the station, the train had already left.",
                tr: "İstasyona vardığımızda tren çoktan kalkmıştı.",
                note: "Önce tren kalktı (had left), sonra biz vardık (arrived).",
              ),
              GrammarExample(
                en: "By the time the firefighters came, the building had burned down.",
                tr: "İtfaiyeciler gelene kadar bina tamamen yanıp kül olmuştu.",
              ),
            ],
            proTip:
                "İpucu: 'By the time + V2' kalıbını gördüğünüzde ana cümlede %95 ihtimalle 'had + V3' (Past Perfect) aranır.",
          ),
          GrammarSubTopic(
            id: "b1_1_5",
            title: "Used to / Didn't use to",
            subtitle: "Geçmişteki alışkanlıklar ve artık geçerli olmayan durumlar",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişte düzenli olarak yaptığımız ama artık yapmadığımız alışkanlıkları veya geçmişte var olup şimdi değişmiş olan durumları ('eskiden ... yapardım / ... idi') anlatır.",
            formula: "(+) S + used to + V1\n(-) S + didn't use to + V1\n(?) Did + S + use to + V1?",
            keyRules: [
              "Sadece geçmiş zaman için geçerlidir; şimdiki zamanda alışkanlık anlatırken 'I use to' DENMEZ, geniş zaman ve 'usually' kullanılır.",
              "Olumsuz (didn't use to) ve soru (Did ... use to) formlarında 'used' kelimesinin sonundaki '-d' harfi düşer.",
              "Hem eylem fiilleriyle (used to play) hem de durum fiilleriyle (used to be, used to have) kullanılabilir.",
            ],
            examples: [
              GrammarExample(
                en: "There used to be a cinema here, but now it is a supermarket.",
                tr: "Eskiden burada bir sinema vardı ama şimdi süpermarket oldu.",
              ),
              GrammarExample(
                en: "I didn't use to like coffee, but now I drink three cups a day.",
                tr: "Eskiden kahveyi sevmezdim ama şimdi günde üç fincan içiyorum.",
              ),
            ],
            proTip:
                "İpucu: Geçmişte bir eylemin kaç kez yapıldığı veya tam tarihi veriliyorsa ('Geçen hafta 3 kez gittim') 'used to' KULLANILAMAZ; Past Simple (V2) kullanılır.",
          ),
          GrammarSubTopic(
            id: "b1_1_6",
            title: "Be used to vs. Get used to",
            subtitle: "Bir şeye alışkın olmak ve alışma sürecinde olmak (+ V-ing / İsim)",
            readingTime: "4 dk okuma",
            summary:
                "'Used to + V1' geçmiş alışkanlıktır; ancak önüne 'be' (am/is/are/was) veya 'get' geldiğinde anlam tamamen değişir ve 'alışkın olmak / alışmak' olur. Bu iki yapıdaki 'to' bir edat olduğu için arkasından gelen fiil mutlaka '-ing' (Gerund) alır!",
            formula: "Alışkın Olmak (Durum): S + am/is/are/was + used to + V-ing / Noun\nAlışmak (Süreç): S + get/getting/got + used to + V-ing / Noun",
            keyRules: [
              "S + used to + V1 = Eskiden yapardı (Geçmiş alışkanlık).",
              "S + be used to + V-ing / Noun = ... yapmaya / bir şeye alışkın (Zor gelmiyor).",
              "S + get used to + V-ing / Noun = ... yapmaya alışmak (Zamanla adapte olmak).",
            ],
            examples: [
              GrammarExample(
                en: "I am a nurse, so I am used to working night shifts.",
                tr: "Hemşireyim, bu yüzden gece vardiyasında çalışmaya alışkınım.",
                note: "Başında 'am' olduğu için arkasından gelen fiil '-ing' (working) aldı.",
              ),
              GrammarExample(
                en: "It was hard at first, but I quickly got used to the cold weather.",
                tr: "Başta zordu ama soğuk havaya hızla alıştım.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'used to' önünde 'am, is, are, was, get, got, can't get' gibi bir kelime görürseniz, boşluğa yalın fiil değil mutlaka 'V-ing' seçin!",
          ),
          GrammarSubTopic(
            id: "b1_1_7",
            title: "Future Forms Review (4 Gelecek Yapısı)",
            subtitle: "Will, Be going to, Present Continuous ve Present Simple karşılaştırması",
            readingTime: "3 dk okuma",
            summary:
                "İngilizcede geleceği anlatmanın tek bir yolu yoktur; kararın ne zaman alındığı ve ne kadar resmi/kesin olduğu hangi zamanı seçeceğimizi belirler.",
            formula: "Anlık: Will | Niyet/Kanıt: Going to | Randevu/Bilet: am/is/are V-ing | Tarife: V1(-s)",
            keyRules: [
              "Will: Konuşma anında karar, tahmin (I think), söz verme.",
              "Be going to: Önceden alınmış niyet/karar veya gözle görülür kanıtlara dayalı tahmin.",
              "Present Continuous: Yeri, saati ve karşı tarafla organizasyonu tamamlanmış yakın gelecek randevuları.",
              "Present Simple: Uçak, tren, otobüs, sinema, ders gibi kurumsal zaman çizelgeleri (Timetables).",
            ],
            examples: [
              GrammarExample(
                en: "My flight leaves at 6 AM tomorrow, so I am meeting the taxi driver at 4 AM.",
                tr: "Uçağım yarın sabah 6'da kalkıyor (Tarife), bu yüzden taksiciyle 4'te buluşuyorum (Organizasyon).",
              ),
            ],
            proTip:
                "İpucu: Kişisel organizasyonlarda (evlenmek, taşınmak, parti vermek) 'Be going to' ile 'Present Continuous' birbirinin yerine kullanılabilir; Present Continuous organizasyonun daha da kesinleştiğini gösterir.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b1_modals_deduction",
        title: "2. Modals of Deduction & Advice (Çıkarım ve Kip)",
        description: "Olasılık, çıkarım, pişmanlık ve zorunluluk kipleri",
        icon: Icons.psychology_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b1_2_1",
            title: "Be able to (Tüm Zamanlarda Yetenek)",
            subtitle: "Can/Could'un eksik kaldığı zamanlar ve geçmişte özel başarı",
            readingTime: "3 dk okuma",
            summary:
                "'Can' kipi sadece şimdiki ve geçmiş (could) zamanda çekimlenebilir; Perfect, Future veya Infinitive formları yoktur. Bu boşlukları doldurmak ve geçmişteki zorlu bir durumu tek seferde başardığımızı anlatmak için 'be able to' kullanılır.",
            formula: "Future: will be able to | Perfect: have/has been able to | Past Tekil Başarı: was/were able to",
            keyRules: [
              "Gelecekteki yetenek için 'will can' denmez; 'will be able to + V1' kullanılır.",
              "Geçmişteki GENEL yeteneklerde 'could' ve 'was/were able to' ikisi de olur. Ancak geçmişte ZOR BİR DURUMU TEK SEFERDE başarmaktan (managed to) bahsediyorsak olumlu cümlede 'could' KULLANILMAZ, 'was/were able to' zorunludur.",
              "Olumsuz cümlede (couldn't = wasn't able to) bu ayrım yoktur, ikisi de her durumda kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "The fire spread quickly, but everyone was able to escape safely.",
                tr: "Yangın hızla yayıldı ama herkes güvenli bir şekilde kaçmayı başardı.",
                note: "Tek seferlik zor bir başarı ('managed to') olduğu için burada 'could escape' YANLIŞTIR.",
              ),
              GrammarExample(
                en: "I haven't been able to sleep well since last week.",
                tr: "Geçen haftadan beri iyi uyuyamıyorum.",
              ),
            ],
            proTip:
                "İpucu: 'See, hear, smell, feel, understand, remember' gibi algı fiilleriyle geçmişteki tekil olaylarda bile 'could' kullanılmaya devam edilir.",
          ),
          GrammarSubTopic(
            id: "b1_2_2",
            title: "Ought to & Had better",
            subtitle: "Ahlaki/doğru tavsiye (ought to) ve tehdit/uyarı içeren tavsiye (had better)",
            readingTime: "3 dk okuma",
            summary:
                "'Ought to', 'should' ile neredeyse tamamen eş anlamlıdır. 'Had better' ('d better) ise çok daha güçlüdür; 'Yapsan iyi olur, yoksa kötü bir sonuçla karşılaşacaksın!' şeklinde üstü kapalı bir uyarı barındırır.",
            formula: "S + ought (not) to + V1\nS + had better (not) + V1 ('to' ALMAZ!)",
            keyRules: [
              "'Ought to' kendinden sonra 'to' alır, olumsuzu 'ought not to + V1' şeklindedir.",
              "'Had better' kalıbındaki 'had' kelimesi geçmiş zaman DEĞİLDİR; tamamen şimdiki ve gelecek zaman için acil uyarı bildirir.",
              "'Had better'dan sonra kesinlikle 'to' gelmez, doğrudan yalın fiil (V1) gelir. Olumsuzu 'had better not + V1'dir.",
            ],
            examples: [
              GrammarExample(
                en: "We'd better leave now, or we will miss the last train.",
                tr: "Şimdi çıksak iyi olur, yoksa son treni kaçıracağız.",
                note: "Yapılmazsa kötü bir sonuç (treni kaçırmak) olacağı için 'had better' seçildi.",
              ),
              GrammarExample(
                en: "You had better not touch that wire; it is live!",
                tr: "O kabloya dokunmasan iyi edersin; elektrik var!",
              ),
            ],
            proTip:
                "İpucu: 'You'd better not be late' cümlesindeki ('d) kısaltması 'would' değil 'had' kısaltmasıdır ve 'not' her zaman 'better' kelimesinden sonra gelir ('hadn't better' denmez).",
          ),
          GrammarSubTopic(
            id: "b1_2_3",
            title: "Need to / Needn't / Don't need to",
            subtitle: "Gereklilik ve gereksizlik kipleri",
            readingTime: "2 dk okuma",
            summary:
                "'Need' fiili hem normal bir fiil gibi ('need to V1 / don't need to V1') hem de bir modal (kip) fiili gibi ('needn't V1') kullanılabilir. İkisi de şimdiki zamanda bir şeyi yapmaya gerek olmadığını anlatır.",
            formula: "(+) S + need(s) to + V1\n(-) S + don't/doesn't need to + V1  =  S + needn't + V1",
            keyRules: [
              "'Don't need to' yapısında 'to' vardır; ancak 'needn't' bir modal olduğu için arkasından 'to' ALMAZ, doğrudan yalın fiil alır.",
            ],
            examples: [
              GrammarExample(
                en: "You needn't bring an umbrella; the sky is completely clear.",
                tr: "Şemsiye getirmene gerek yok; gökyüzü tamamen açık.",
                note: "'You needn't bring' = 'You don't need to bring'.",
              ),
            ],
            proTip:
                "İpucu: Olumlu cümlelerde 'need' modal olarak kullanılmaz; yani 'He need go' denmez, mutlaka 'He needs to go' denir.",
          ),
          GrammarSubTopic(
            id: "b1_2_4",
            title: "Present Deduction: Must / Can't / Might",
            subtitle: "Şu anki durumlar için güçlü ve zayıf mantıksal çıkarım yapma",
            readingTime: "4 dk okuma",
            summary:
                "Elimizdeki ipuçlarına bakarak bir durum hakkında tahmin/çıkarım (deduction) yaparken kullanılır. Buradaki 'must' zorunluluk değil '%95 öyle olmalı' anlamında güçlü olumlu çıkarım; 'can't' ise yeteneksizlik değil '%95 öyle olamaz, imkansız' anlamında güçlü olumsuz çıkarımdır.",
            formula: "Güçlü Olumlu (%95): must + be / V1\nGüçlü Olumsuz (%95): can't / couldn't + be / V1\nZayıf İhtimal (%50): may / might / could + be / V1",
            keyRules: [
              "DİKKAT: Çıkarım yaparken 'must'ın olumsuzu 'mustn't' DEĞİLDİR, 'CAN'T'tir! ('Karnı tok olmalı' = He must be full -> 'Karnı aç olamaz' = He can't be hungry).",
              "Şu anda devam eden bir eylem üzerinden çıkarım yapılıyorsa 'Modal + be + V-ing' kullanılır: 'They must be sleeping.' (Uyuyor olmalılar).",
            ],
            examples: [
              GrammarExample(
                en: "She has worked for twelve hours nonstop. She must be exhausted.",
                tr: "On iki saat aralıksız çalıştı. Çok bitkin olmalı.",
              ),
              GrammarExample(
                en: "That man over there can't be Mr. Smith; he went to Japan yesterday!",
                tr: "Şuradaki adam Bay Smith olamaz; o dün Japonya'ya gitti!",
                note: "Olumsuz güçlü çıkarımda 'mustn't be' değil 'can't be' kullanılır.",
              ),
            ],
            proTip:
                "İpucu: Olumlu ihtimalde 'could be' (%50 olabilir) zayıf ihtimaldir; ancak olumsuz hali olan 'couldn't be' (%95 olamaz) güçlü imkansızlık bildirir.",
          ),
          GrammarSubTopic(
            id: "b1_2_5",
            title: "Would for Past Habits (Geçmiş Alışkanlıklar)",
            subtitle: "Geçmişte tekrarlanan eylemlerde 'Would' vs. 'Used to' farkı",
            readingTime: "3 dk okuma",
            summary:
                "Nostaljik hikayeler anlatırken geçmişte tekrar tekrar yaptığımız eylemler ('yapardık, giderdik') için 'used to' yerine 'would + V1' de kullanılabilir. Ancak aralarında çok kritik bir 'Durum Fiili' farkı vardır.",
            formula: "Eylem Fiilleriyle: used to + V1 = would + V1\nDurum Fiilleriyle (be, have, live, know): SADECE used to + V1",
            keyRules: [
              "Koşmak, ziyaret etmek, oyun oynamak gibi hareket/eylem bildiren tekrarlı geçmiş alışkanlıklarda 'would' ve 'used to' birbirinin yerine geçebilir.",
              "Ancak 'be, have, live, love, know, own' gibi durum (state) fiilleriyle geçmişi anlatırken 'would' KESİNLİKLE KULLANILAMAZ, sadece 'used to' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "When we were kids, my grandfather would tell us stories every night.",
                tr: "Biz çocukken dedem her gece bize hikayeler anlatırdı.",
                note: "'tell' bir eylem fiili olduğu için 'would tell' (= used to tell) doğru.",
              ),
              GrammarExample(
                en: "We used to live in a small village. (YANLIŞ: We would live...)",
                tr: "Eskiden küçük bir köyde yaşardık.",
                note: "'live' ve 'be' durum bildirdiği için 'would' ile kullanılamaz.",
              ),
            ],
            proTip:
                "İpucu: Boşluktan sonra 'be' (olmak) veya 'have' (sahip olmak) fiili varsa 'would' şıkkını anında eleyin ve 'used to' seçin.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b1_conditionals",
        title: "3. Conditionals & Wish Clauses (Koşul ve Dilek)",
        description: "Hayali durumlar, pişmanlıklar ve alternatif koşul bağlaçları",
        icon: Icons.alt_route_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b1_3_1",
            title: "Second Conditional (Type 2)",
            subtitle: "Şu an veya gelecek için hayali, gerçek dışı koşullar",
            readingTime: "4 dk okuma",
            summary:
                "Şu anki gerçekliğe aykırı olan, hayal ürünü veya gerçekleşme ihtimali çok düşük durumları ('öyle olsaydı böyle olurdu') anlatır. Kural olarak 'gerçek dışı' olduğu için zaman bir derece geçmişe (Past Simple) çekilir; ancak anlam tamamen ŞİMDİKİ ZAMAN veya GELECEKTİR.",
            formula: "If + Past Simple (V2 / were), S + would / could / might + V1",
            keyRules: [
              "Şart cümlesinde Past Simple (V2) kullanılmasına rağmen anlam geçmiş değil, ŞU ANDIR.",
              "'To Be' fiili Type 2'de tüm özneler için (I, He, She, It dahil) resmi olarak 'WERE' şeklinde kullanılır: 'If I were you...' (Senin yerinde olsaydım).",
              "Ana cümlede kesin sonuç için 'would', yetenek/olasılık için 'could', düşük ihtimal için 'might' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "If I had more free time, I would learn a third language.",
                tr: "Daha fazla boş vaktim olsaydı üçüncü bir dil öğrenirdim.",
                note: "Gerçek durum: Şu an boş vaktim yok ve öğrenemiyorum.",
              ),
              GrammarExample(
                en: "If I were you, I wouldn't accept that offer.",
                tr: "Senin yerinde olsaydım o teklifi kabul etmezdim.",
                note: "'If I were you...' tavsiye vermek için kullanılan en yaygın Type 2 kalıbıdır.",
              ),
            ],
            proTip:
                "İpucu: Gerçekleşmesi mümkün bir durumsa Type 1 (If I have time, I will call you), şu an imkansız/hayali bir durumsa Type 2 (If I had wings, I would fly) seçilir.",
          ),
          GrammarSubTopic(
            id: "b1_3_2",
            title: "Third Conditional (Type 3 - Giriş)",
            subtitle: "Geçmişte yaşanmış ve artık değiştirilemeyen durumların tersini düşünme",
            readingTime: "4 dk okuma",
            summary:
                "Tamamen geçmişte kalmış olayları ele alır. Geçmişte gerçekleşmiş bir olayın 'ya öyle olmasaydı nasıl olurdu?' kurgusunu, pişmanlıkları veya eleştirileri anlatır. Şimdiki zamandaki hayal için Past Simple (Type 2) kullanmıştık; geçmişteki hayal için ise bir derece daha geriye gidip Past Perfect (had V3) kullanırız.",
            formula: "If + Past Perfect (had + V3), S + would / could / might + have + V3",
            keyRules: [
              "Type 0, 1 ve 2 şimdiki/gelecek zamanla ilgilidir; sadece Type 3 tamamen GEÇMİŞ ZAMANLA ilgilidir.",
              "Hem pişmanlık (Keşke çalışsaydım geçerdim) hem de şükür/rahatlama (Kemer takmasaydın yaralanırdın) ifade edebilir.",
            ],
            examples: [
              GrammarExample(
                en: "If you had told me about the problem, I would have helped you.",
                tr: "Sorunu bana söylemiş olsaydın sana yardım ederdim.",
                note: "Gerçekte: Bana söylemedin ve ben de yardım edemedim (Geçmişte bitti).",
              ),
              GrammarExample(
                en: "We wouldn't have missed the flight if we had left home earlier.",
                tr: "Evden daha erken çıkmış olsaydık uçağı kaçırmazdık.",
              ),
            ],
            proTip:
                "İpucu: İki taraftaki 'had' ve 'would' kısaltmaları aynı ('d) yazıldığı için dikkatli olun: 'If I'd known' (If I had known) vs 'I'd have gone' (I would have gone).",
          ),
          GrammarSubTopic(
            id: "b1_3_3",
            title: "Unless, As long as, Provided that",
            subtitle: "Alternatif koşul bağlaçları (-medikçe, -dığı sürece, şartıyla)",
            readingTime: "3 dk okuma",
            summary:
                "'If' yerine cümleye daha spesifik şart anlamları katan bağlaçlardır. 'Unless' olumsuz şart (-medikçe / eğer ... olmazsa), 'As long as' ve 'Provided/Providing (that)' ise güçlü bir ön koşul ('sadece ... şartıyla / sürece') bildirir.",
            formula: "Unless + Olumlu Fiil (= If ... not)\nAs long as / Provided (that) / On condition that + S + V",
            keyRules: [
              "'Unless' kelimesinin kendi içinde 'not' anlamı olduğu için, bağlı olduğu yan cümlecikteki fiil kural olarak OLUMLU çekimlenir.",
              "Tıpkı 'If' gibi bu bağlaçların hiçbirinin yan cümlesinde 'will' kullanılmaz; Present Simple kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "You won't pass the exam unless you study regularly.",
                tr: "Düzenli çalışmadıkça (çalışmazsan) sınavı geçemeyeceksin.",
                note: "'unless you study' = 'if you don't study'.",
              ),
              GrammarExample(
                en: "You can borrow my car as long as you drive carefully.",
                tr: "Dikkatli sürdüğün sürece (şartıyla) arabamı ödünç alabilirsin.",
              ),
            ],
            proTip:
                "İpucu: Hayali/gerçek dışı (Type 2 ve Type 3) cümlelerde genellikle 'unless' kullanılmaz; onun yerine 'if ... not' tercih edilir.",
          ),
          GrammarSubTopic(
            id: "b1_3_4",
            title: "In case vs. If (Önlem ve Şart Farkı)",
            subtitle: "Olursa diye önceden önlem alma (in case) ile olursa yapma (if)",
            readingTime: "3 dk okuma",
            summary:
                "Türkçeye bazen benzer çevrilseler de eylemin yapılma sırası açısından tamamen zıttırlar. 'In case' bir olay henüz olmadan ÖNCE tedbir/önlem almak için; 'If' ise olay gerçekleştikten SONRA tepki vermek için kullanılır.",
            formula: "Tedbir (Önce Yap): Main Clause + in case + S + V\nKoşul (Sonra Yap): Main Clause + if + S + V",
            keyRules: [
              "'I will buy some water in case I get thirsty': Susamadan ÖNCE, susarsam diye şimdiden su alıyorum (Tedbir).",
              "'I will buy some water if I get thirsty': Şimdiden almıyorum; sadece ve ancak susarsam (susadıktan SONRA) alacağım (Koşul).",
              "'In case of + Noun' (durumunda/halinde) edat öbeğidir ve arkasından cümle değil İSİM alır: 'In case of fire, use the stairs.'",
            ],
            examples: [
              GrammarExample(
                en: "Write down his phone number in case you forget it.",
                tr: "Unutursun diye (unutmadan önce tedbir olarak) telefon numarasını not et.",
              ),
              GrammarExample(
                en: "In case of an emergency, press the red button.",
                tr: "Acil bir durumda kırmızı butona basın.",
                note: "'In case of' arkasından cümle değil, isim ('an emergency') aldı.",
              ),
            ],
            proTip:
                "İpucu: Sigorta yaptırmak, yanına şemsiye/yedek anahtar almak, numara kaydetmek gibi 'tedbir' cümlelerinin tamamında doğru cevap 'in case'dir.",
          ),
          GrammarSubTopic(
            id: "b1_3_5",
            title: "Wish / If only (Present & Future)",
            subtitle: "Mevcut durumdan memnuniyetsizlik ve şikayet kalıpları",
            readingTime: "4 dk okuma",
            summary:
                "Şu anki bir durumun gerçekte olduğundan farklı olmasını dilerken ('Keşke şöyle olsaydı') veya birinin sinir bozucu bir alışkanlığı bırakmasını isterken kullanılır. Hayali bir istek olduğu için tıpkı Type 2 gibi zaman bir derece geçmişe çekilir.",
            formula: "Şu Anki Durum Dileği: wish / if only + Past Simple (V2 / were / could)\nŞikayet / Değişim İsteği: wish / if only + S + would + V1",
            keyRules: [
              "Şu anki bir durumu değiştirmek istiyorsak 'wish + Past Simple (V2)' kullanılır: 'I wish I knew his number' (Keşke numarasını bilseydim - şu an bilmiyorum).",
              "Kişinin kendi iradesiyle değiştirebileceği sinir bozucu bir davranışı veya hava durumunu eleştirirken 'wish + somebody + WOULD + V1' kullanılır.",
              "DİKKAT: 'wish + would' yapısında iki tarafın öznesi AYNI OLAMAZ ('I wish I would...' denmez, 'I wish I could...' denir).",
            ],
            examples: [
              GrammarExample(
                en: "I wish I didn't have to work tomorrow.",
                tr: "Keşke yarın çalışmak zorunda olmasaydım.",
                note: "Gerçekte yarın çalışmak zorundayım; bu yüzden Past Simple ('didn't have to') kullanıldı.",
              ),
              GrammarExample(
                en: "I wish you would stop interrupting me while I'm speaking!",
                tr: "Ben konuşurken keşke sözümü kesmeyi bıraksan! (Şikayet/Sitem)",
                note: "Karşı tarafın davranışından rahatsızlık duyulduğu için 'would + V1' seçildi.",
              ),
            ],
            proTip:
                "İpucu: 'Hope' (Umarım) gerçekleşmesi mümkün durumlar içindir ve normal zaman alır ('I hope it doesn't rain'). 'Wish' (Keşke) ise imkansız/hayali durumlar içindir ve geçmiş zaman eki alır.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b1_passive_reported",
        title: "4. Passive Voice & Reported Speech (Edilgen & Dolaylı)",
        description: "Eylemi yapanın değil yapılanın öne çıktığı yapılar ve aktarım",
        icon: Icons.record_voice_over_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b1_4_1",
            title: "Passive Voice (Edilgen Çatı - Temel Zamanlar)",
            subtitle: "Eylemi kimin yaptığından çok, eylemin kendisine odaklanma (be + V3)",
            readingTime: "4 dk okuma",
            summary:
                "Aktif cümlede işi yapan özne (Subject) baştadır. Pasif (Edilgen) cümlede ise işten etkilenen nesne (Object) cümlenin başına çekilir ve 'yapıldı, edildi, kırıldı' anlamı verilir. İşi kimin yaptığı bilinmiyorsa, önemsizse veya zaten apaçık belliyse Passive Voice kullanılır.",
            formula: "Genel Formül: Object + BE (Zamana göre çekimli) + V3 (Past Participle)",
            keyRules: [
              "Present Simple: am / is / are + V3 (is produced).",
              "Present Continuous: am / is / are + being + V3 (is being repaired).",
              "Past Simple: was / were + V3 (was built).",
              "Past Continuous: was / were + being + V3 (was being cleaned).",
              "Present Perfect: have / has + been + V3 (has been stolen).",
              "Future / Modals: will / can / must / should + be + V3 (must be finished).",
            ],
            examples: [
              GrammarExample(
                en: "The new bridge is being constructed by a local company.",
                tr: "Yeni köprü yerel bir şirket tarafından inşa ediliyor (Şu an).",
                note: "Present Continuous Passive -> 'is being + V3'.",
              ),
              GrammarExample(
                en: "My bicycle has been stolen from the garden!",
                tr: "Bisikletim bahçeden çalınmış!",
                note: "Çalan kişi bilinmiyor ve sonuç ortada (Present Perfect Passive).",
              ),
            ],
            proTip:
                "İpucu: Bir cümlede 'be' fiilinin herhangi bir hali (am, is, are, was, were, be, been, being) ve hemen yanında V3 yoksa o cümle kesinlikle Passive DEĞİLDİR.",
          ),
          GrammarSubTopic(
            id: "b1_4_2",
            title: "By vs. With & İki Nesneli Passive",
            subtitle: "Eylemi yapan ajan (by), kullanılan materyal/araç (with)",
            readingTime: "3 dk okuma",
            summary:
                "Edilgen cümlelerde eylemi bizzat gerçekleştiren kişi veya kurumu belirtmek istediğimizde 'by' (... tarafından), eylemi yaparken kullanılan alet, araç veya malzemeyi belirtirken ise 'with' (... ile) kullanılır.",
            formula: "Passive + by + Agent (Canlı/Kurum) | Passive + with + Tool/Instrument (Araç)",
            keyRules: [
              "'by someone / by the police' (kişi/kurum) vs. 'with a knife / with a key / with olive oil' (alet/malzeme).",
              "'give, send, show, offer, tell' gibi iki nesne alan fiillerde, genellikle KİŞİ nesnesini başa alıp pasif yapmak çok daha doğaldır ('I was given a prize').",
              "happen, occur, die, arrive, sleep, go gibi geçişsiz (nesne almayan) fiiller ASLA pasif yapılamazlar.",
            ],
            examples: [
              GrammarExample(
                en: "The letter was written by Sarah with a fountain pen.",
                tr: "Mektup, Sarah tarafından dolma kalemle yazıldı.",
                note: "Yazan kişi için 'by', kullanılan kalem için 'with' seçildi.",
              ),
              GrammarExample(
                en: "She was offered a great job in Berlin.",
                tr: "Ona Berlin'de harika bir iş teklif edildi.",
              ),
            ],
            proTip:
                "İpucu: 'Happen' (meydana gelmek) ve 'Die' (ölmek) fiillerini 'was happened' veya 'was died' şeklinde pasif yapmak büyük bir hatadır; her zaman aktif ('It happened', 'He died') kullanılırlar.",
          ),
          GrammarSubTopic(
            id: "b1_4_3",
            title: "Reported Speech: Statements (Dolaylı Anlatım)",
            subtitle: "Başkasının kurduğu düz cümleyi aktarma ve Tense Shift (Zaman Kayması)",
            readingTime: "4 dk okuma",
            summary:
                "Bir kişinin söylediği sözü tırnak içinde birebir aktarmak yerine, kendi cümlemize katarak ('... olduğunu söyledi') aktarma yöntemidir. Aktarma fiili geçmişte (said / told) olduğunda, içerideki cümlenin zamanı, zamirleri ve zaman zarfları bir adım geçmişe (Backshift) kaydırılır.",
            formula: "He said (that) + S + Bir Derece Geçmiş Fiil\nHe told + Object (me/her) + (that) + S + Bir Derece Geçmiş Fiil",
            keyRules: [
              "'Say' arkasından nesne almaz (veya 'said to me' olur); 'Tell' ise arkasından mutlaka kime söylendiğini (told me, told us) almak zorundadır.",
              "Zaman Kayması: Present Simple -> Past Simple | Present Cont. -> Past Cont. | Past Simple / Present Perfect -> Past Perfect (had V3) | will -> would | can -> could | must -> had to.",
              "Zarf Değişimleri: now -> then | today -> that day | yesterday -> the day before | tomorrow -> the next/following day | here -> there | this -> that.",
            ],
            examples: [
              GrammarExample(
                en: "Direct: 'I am working on a new project today.' -> Reported: She said she was working on a new project that day.",
                tr: "Bugün yeni bir proje üzerinde çalıştığını söyledi.",
                note: "am working -> was working | today -> that day.",
              ),
              GrammarExample(
                en: "Direct: 'I bought a laptop yesterday.' -> Reported: He told me he had bought a laptop the day before.",
                tr: "Bana bir önceki gün bilgisayar aldığını söyledi.",
                note: "bought (V2) -> had bought (had V3) | yesterday -> the day before.",
              ),
            ],
            proTip:
                "İpucu: Eğer aktarma fiili geniş zamandaysa ('He says...') veya aktarılan bilgi hala geçerli bir doğa kanunuysa, içerideki cümlenin zamanı geçmişe kaydırılmaz.",
          ),
          GrammarSubTopic(
            id: "b1_4_4",
            title: "Reported Speech: Questions (Soru Aktarımı)",
            subtitle: "Soruları düz cümle dizilimine çevirerek aktarma (if/whether & Wh-)",
            readingTime: "4 dk okuma",
            summary:
                "Birinin sorduğu soruyu aktarırken çok önemli bir kural devreye girer: Aktarılan soru artık bir soru olmaktan çıkar ve DÜZ CÜMLE (Özne + Fiil) dizilimine geçer! Yardımcı fiiller (do, does, did) düşer ve cümle sonuna soru işareti konmaz.",
            formula: "Yes/No Soruları: asked + if / whether + S + V (Düz Cümle!)\nWh- Soruları: asked + Wh- Word + S + V (Düz Cümle!)",
            keyRules: [
              "Yardımcı fiille başlayan (Evet/Hayır) sorularını bağlamak için araya 'if' veya 'whether' (-ıp -madığını) getirilir.",
              "Wh- (Where, When, What) sorularında soru kelimesi aynen kalır ancak hemen arkasından yardımcı fiil değil, ÖZNE gelir.",
            ],
            examples: [
              GrammarExample(
                en: "Direct: 'Where do you live?' -> Reported: She asked me where I lived.",
                tr: "Bana nerede yaşadığımı sordu.",
                note: "'where did I live' DEĞİL! 'do' düştü ve 'where + Özne (I) + Fiil (lived)' düz sırasına geçti.",
              ),
              GrammarExample(
                en: "Direct: 'Are you coming with us?' -> Reported: They asked whether I was coming with them.",
                tr: "Onlarla gelip gelmeyeceğimi sordular.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'He asked me where...' kalıbından sonra 'was the station' gibi soru dizilimi olan şıkları doğrudan eleyin; doğru cevap her zaman 'where the station was' (Özne + Fiil) dizilimidir.",
          ),
          GrammarSubTopic(
            id: "b1_4_5",
            title: "Reported Commands & Requests (Emir ve Rica Aktarımı)",
            subtitle: "Emir, öğüt ve ricaları 'to + V1 / not to + V1' ile aktarma",
            readingTime: "2 dk okuma",
            summary:
                "Emir ve rica cümlelerini aktarırken zaman kaymasıyla uğraşılmaz; olumlu emirler doğrudan 'to + V1', olumsuz emirler ise 'not to + V1' ile bağlanır.",
            formula: "Olumlu: told / asked / warned + Object + to + V1\nOlumsuz: told / asked / warned + Object + NOT to + V1",
            keyRules: [
              "Ricalarda 'asked + sb + to V1', emirlerde 'told / ordered + sb + to V1' kullanılır.",
              "Olumsuz emirlerde ('Don't touch!') aktarım yapılırken 'to not V1' değil, 'not to V1' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Direct: 'Please wait for me outside.' -> Reported: She asked me to wait for her outside.",
                tr: "Benden onu dışarıda beklememi rica etti.",
              ),
              GrammarExample(
                en: "Direct: 'Don't be late again!' -> Reported: The boss warned him not to be late again.",
                tr: "Patron onu bir daha geç kalmaması konusunda uyardı.",
              ),
            ],
            proTip:
                "İpucu: 'Suggest' (önermek) fiili bu kurala uymaz! 'He suggested me to go' YANLIŞTIR; 'He suggested going' veya 'He suggested that we go' şeklinde kullanılır.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b1_gerund_infinitive",
        title: "5. Gerunds, Infinitives & Relative Clauses",
        description: "Fiilimsi yapıları (V-ing / to V) ve sıfat cümlecikleri",
        icon: Icons.link_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b1_5_1",
            title: "Gerunds (Fiil + V-ing)",
            subtitle: "Fiillerin '-ing' alarak cümlede isim (Noun) gibi kullanılması",
            readingTime: "4 dk okuma",
            summary:
                "Bir fiilin sonuna '-ing' ekleyerek onu isimleştirme (okuma, yüzme, çalışma) işlemine Gerund denir. Cümlenin öznesi olduğunda, edatlardan sonra geldiğinde ve belirli fiillerin nesnesi olduğunda V-ing kullanılır.",
            formula: "1) V-ing + Tekil Fiil (Swimming is...)\n2) Preposition (in/on/at/of/for/without/by) + V-ing\n3) Certain Verbs (enjoy, avoid, mind...) + V-ing",
            keyRules: [
              "Cümle başında özne olan bir fiil her zaman V-ing alır ve TEKİL kabul edilir: 'Learning languages IS fun.'",
              "ALTIN KURAL: İngilizcedeki TÜM edatlardan (interested in, good at, tired of, thank for, instead of, without, before, after, by) sonra gelen fiil %100 V-ing alır.",
              "Arkasından V-ing alan başlıca fiiller: enjoy, avoid, mind, finish, suggest, recommend, imagine, deny, admit, miss, risk, practice, keep, fancy.",
              "Özel kalıplar: look forward to + V-ing, can't stand + V-ing, can't help + V-ing (kendini alamamak), it's no use + V-ing (faydası yok), be worth + V-ing (-meye değer).",
            ],
            examples: [
              GrammarExample(
                en: "She left the office without saying goodbye to anyone.",
                tr: "Kimseye hoşça kal demeden ofisten ayrıldı.",
                note: "'without' bir edat olduğu için arkasından 'saying' (V-ing) geldi.",
              ),
              GrammarExample(
                en: "Would you mind opening the window for a few minutes?",
                tr: "Pencereyi birkaç dakikalığına açmanın bir sakıncası var mı?",
                note: "'mind' fiili kendisinden sonra daima V-ing alır.",
              ),
            ],
            proTip:
                "İpucu: 'Look forward to' (dört gözle beklemek), 'be used to' ve 'object to' (itiraz etmek) kalıplarındaki 'to' bir edattır; bu yüzden arkalarından yalın fiil değil V-ing gelir: 'I look forward to hearing from you.'",
          ),
          GrammarSubTopic(
            id: "b1_5_2",
            title: "Infinitives (To + V1 & Bare Infinitive)",
            subtitle: "Amaç bildirme, sıfatlardan sonra ve 'to' alan fiiller",
            readingTime: "4 dk okuma",
            summary:
                "Bir eylemin yapılma amacını ('...mek için') anlatırken, sıfatlardan hemen sonra ve geleceğe/niyete yönelik belirli fiillerden sonra 'to + V1' (Infinitive) kullanılır.",
            formula: "1) Amaç: to / in order to + V1\n2) Adjective (happy, easy, hard) + to V1\n3) Certain Verbs (want, decide, promise...) + to V1",
            keyRules: [
              "'Neden / Ne amaçla?' sorusuna cevap verirken 'for + V-ing' DEĞİL, 'to + V1' kullanılır: 'I went there to buy bread.'",
              "Sıfatlardan (glad, surprised, difficult, easy, important) ve soru kelimelerinden (what to do, where to go, how to cook) sonra 'to + V1' gelir.",
              "Arkasından 'to + V1' alan başlıca fiiller: want, hope, decide, plan, promise, offer, refuse, agree, manage, afford, seem, appear, expect, pretend, fail.",
              "Yalın (Bare) Infinitive: make, let ve modal fiillerden sonra 'to' kullanılmaz ('She made me cry', 'Let me go').",
            ],
            examples: [
              GrammarExample(
                en: "We finally managed to solve the software bug before midnight.",
                tr: "Gece yarısından önce yazılım hatasını çözmeyi nihayet başardık.",
                note: "'manage' (başarmak) fiili her zaman 'to + V1' alır.",
              ),
              GrammarExample(
                en: "I don't know what to wear to the ceremony.",
                tr: "Törene ne giyeceğimi bilmiyorum.",
                note: "Soru kelimesi + to V1 (what to wear).",
              ),
            ],
            proTip:
                "İpucu: Bir fiilin olumsuzu yapılırken 'not' her zaman 'to' veya 'V-ing'in ÖNÜNE konur: 'He decided not to go' / 'She apologized for not calling'.",
          ),
          GrammarSubTopic(
            id: "b1_5_3",
            title: "Defining Relative Clauses (Tanımlayıcı Sıfat Cümlecikleri)",
            subtitle: "Who, which, that, where, when, whose ile ismi niteleme",
            readingTime: "4 dk okuma",
            summary:
                "Bir ismi ('hangi adam?', 'hangi araba?', 'hangi şehir?') tanımlamak ve diğerlerinden ayırt etmek için ismin hemen arkasına eklenen yan cümleciklerdir (Türkçedeki '-an/-en' veya '-dığı' sıfat-fiil ekleri).",
            formula: "İnsan: who / that | Cansız/Hayvan: which / that\nYer (Orada): where | Zaman: when | Sahiplik: whose + Noun",
            keyRules: [
              "İnsanlar için 'who/that', cansızlar ve hayvanlar için 'which/that' kullanılır.",
              "Eğer who/which/that yan cümlede ÖZNE değil de NESNE konumundaysa (arkasından yeni bir Özne + Fiil geliyorsa), bu bağlaçlar cümleden tamamen ATILABİLİR (Contact Clause).",
              "'Whose' sadece insanlar için değil, cansızlar için de 'ki onun ...sı' anlamında kullanılır ve arkasından mutlaka yalın bir İSİM alır (whose roof, whose father).",
              "DİKKAT: Bir yer ismi (hotel, city) yan cümlede 'orada/içinde' (dolaylı tümleç) anlamındaysa 'where' alır; ancak özne veya nesne konumundaysa 'which/that' alır!",
            ],
            examples: [
              GrammarExample(
                en: "The hotel where we stayed was very clean. vs. The hotel which we bought is old.",
                tr: "Kaldığımız otel (orada kaldık -> where) çok temizdi. vs. Satın aldığımız otel (oteli aldık -> which) eski.",
                note: "'stay' fiili yer bildirir (stayed AT the hotel -> where); 'buy' fiili nesne alır (bought THE HOTEL -> which).",
              ),
              GrammarExample(
                en: "The woman whose car was stolen called the police.",
                tr: "Arabası çalınan kadın polisi aradı.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'where' ile 'which' arasında kaldığınızda yan cümlede edat (in, at, to) var mı diye bakın. Eğer cümlenin sonunda 'in/at' duruyorsa 'which' seçilir; edat yoksa ve 'orada' anlamı varsa 'where' seçilir.",
          ),
          GrammarSubTopic(
            id: "b1_5_4",
            title: "Non-Defining Relative Clauses (Ekstra Bilgi)",
            subtitle: "Virgüllerle ayrılan ve 'that' KULLANILAMAYAN sıfat cümlecikleri",
            readingTime: "3 dk okuma",
            summary:
                "Zaten kim veya ne olduğu herkesçe bilinen özel isimlerin (Atatürk, London, My mother) veya tekil kavramların yanına iki virgül arasında ekstra (parantez içi) bilgi eklemek için kullanılır. Bu yan cümle çıkarılsa bile ana cümlenin anlamı bozulmaz.",
            formula: "Özel İsim, who / which / where / whose ..., Ana Fiil (THAT YASAK!)",
            keyRules: [
              "İki virgül (veya tek virgül + nokta) arasında gösterilir.",
              "ALTIN KURAL: Non-defining (virgüllü) cümlelerde 'THAT' kesinlikle kullanılamaz ve bağlaç cümleden atılamaz.",
              "Tüm bir cümleyi niteleyen ', which' yapısı: Virgülden sonra gelen 'which', tek bir kelimeyi değil, kendinden önceki cümlenin TAMAMINI ('...ki bu durum') niteleyebilir.",
            ],
            examples: [
              GrammarExample(
                en: "My brother, who lives in Berlin, is coming to visit us next week.",
                tr: "Berlin'de yaşayan erkek kardeşim gelecek hafta bizi ziyarete geliyor.",
                note: "Virgül olduğu için 'who' yerine 'that' yazılamaz.",
              ),
              GrammarExample(
                en: "He passed all his exams with top marks, which surprised everyone.",
                tr: "Tüm sınavlarını en yüksek notlarla geçti ki bu durum herkesi şaşırttı.",
                note: "', which' önceki cümlenin tamamını niteledi.",
              ),
            ],
            proTip:
                "İpucu: Boşluktan hemen önce bir virgül (,) görüyorsanız şıklardaki 'that' seçeneğini saniyesinde eleyin; virgülden sonra Relative Clause olarak 'that' gelemez.",
          ),
          GrammarSubTopic(
            id: "b1_5_5",
            title: "Question Tags & Indirect Questions",
            subtitle: "Değil mi? (...isn't it?) onay soruları ve kibar dolaylı sorular",
            readingTime: "3 dk okuma",
            summary:
                "Question Tags, cümlenin sonuna eklenen 'değil mi?' onay sorularıdır: Cümle olumluysa tag olumsuz, cümle olumsuzsa tag olumlu olur. Indirect Questions ise bir soruyu 'Could you tell me...?' gibi kibar bir girişle düz cümleye çevirerek sorma tekniğidir.",
            formula: "Olumlu Cümle, olumsuz yardımcı fiil + zamir?\nOlumsuz Cümle, olumlu yardımcı fiil + zamir?",
            keyRules: [
              "Özel Question Tag İSTİSNALARI: 'I am late, AREN'T I?' | 'Let's go, SHALL WE?' | 'Open the door, WILL YOU?' | 'Don't forget, WILL YOU?'.",
              "Cümlede 'never, rarely, hardly, nobody, nothing' varsa cümle OLUMSUZ kabul edilir ve tag OLUMLU olur.",
              "'Everyone / Somebody / Nobody' özneleri tag kısmında 'they' zamirine dönüşür: 'Everyone is here, aren't they?'",
              "Indirect Questions ('Do you know where the bank is?') tıpkı Reported Speech gibi DÜZ CÜMLE (Özne + Fiil) sırasıyla kurulur.",
            ],
            examples: [
              GrammarExample(
                en: "You have never been to Tokyo, have you?",
                tr: "Hiç Tokyo'da bulunmadın, değil mi?",
                note: "'never' cümleyi olumsuz yaptığı için tag olumlu ('have you') oldu.",
              ),
              GrammarExample(
                en: "Could you tell me what time the museum closes?",
                tr: "Müzenin saat kaçta kapandığını bana söyleyebilir misiniz?",
                note: "Dolaylı soru olduğu için 'what time does the museum close' değil, düz sıra kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: 'I am...' ile başlayan olumlu cümlelerin tag'i 'amn't I' değil, her zaman 'aren't I?' şeklindedir.",
          ),
          GrammarSubTopic(
            id: "b1_5_6",
            title: "So / Neither / Nor Yardımcı Yapıları",
            subtitle: "'Ben de' ve 'Ben de değil' (So do I / Neither do I)",
            readingTime: "3 dk okuma",
            summary:
                "Karşımızdaki kişinin söylediği olumlu bir cümleye 'Ben de!' diyerek katılırken 'So + Yardımcı Fiil + Özne', olumsuz bir cümleye 'Ben de değil!' diyerek katılırken ise 'Neither / Nor + Olumlu Yardımcı Fiil + Özne' kullanılır.",
            formula: "Olumluya Katılma: So + Aux + S (= S + Aux + too)\nOlumsuza Katılma: Neither / Nor + Aux + S (= S + Aux-not + either)",
            keyRules: [
              "Kullanılacak yardımcı fiil (am, is, do, did, have, can, will), karşı tarafın kurduğu cümlenin zamanına birebir uymak zorundadır.",
              "'Neither' ve 'Nor' kelimeleri kendinden olumsuz olduğu için yanlarındaki yardımcı fiil OLUMLU yazılır ('Neither don't I' YANLIŞ -> 'Neither do I' DOĞRU).",
            ],
            examples: [
              GrammarExample(
                en: "A: 'I love acoustic rock music.' — B: 'So do I!' (veya 'I do too')",
                tr: "A: 'Akustik rock müziği severim.' — B: 'Ben de!'",
              ),
              GrammarExample(
                en: "A: 'I couldn't sleep last night.' — B: 'Neither could I.' (veya 'I couldn't either')",
                tr: "A: 'Dün gece uyuyamadım.' — B: 'Ben de (uyuyamadım).'",
                note: "Karşı taraf 'couldn't' kullandığı için aynı yardımcı fiil ('could') seçildi.",
              ),
            ],
            proTip:
                "İpucu: Olumsuz bir cümleye 'Ben de' derken sakın 'Me too' veya 'So do I' demeyin; olumsuz cümlelerin katılma eki 'Neither do I' veya 'Me neither'dır.",
          ),
          GrammarSubTopic(
            id: "b1_5_7",
            title: "Reflexive Pronouns (Dönüşlülük Zamirleri)",
            subtitle: "myself, yourself, himself, herself, itself, ourselves, yourselves, themselves",
            readingTime: "2 dk okuma",
            summary:
                "Cümlede eylemi yapan özne ile eylemden etkilenen nesne AYNI KİŞİ olduğunda ('kendimi, kendini') veya eylemin bizzat o kişi tarafından yardımsız yapıldığını ('kendi başıma') vurgulamak için kullanılır.",
            formula: "Same Subject & Object: S + V + Reflexive Pronoun\nYalnız / Yardımsız: by + Reflexive Pronoun (= on my own)",
            keyRules: [
              "Tekil 'you' için 'yourself', çoğul 'you' için 'yourselves' kullanılır.",
              "'By myself / by himself' kalıbı 'tek başına, kimseden yardım almadan' (alone / on my own) demektir.",
              "wash, shave, dress, feel, relax, concentrate, meet gibi fiiller normal şartlarda dönüşlülük zamiri ALMAZLAR.",
            ],
            examples: [
              GrammarExample(
                en: "Be careful with that knife, or you will cut yourself.",
                tr: "O bıçakla dikkatli ol, yoksa kendini keseceksin.",
              ),
              GrammarExample(
                en: "Did you paint the whole apartment by yourself?",
                tr: "Bütün daireyi tek başına (kendi kendine) mı boyadın?",
              ),
            ],
            proTip:
                "İpucu: 'Each other / One another' (birbirlerini) ile 'Themselves' (kendilerini) farkına dikkat edin: 'They looked at themselves in the mirror' (Aynada kendilerine baktılar) vs. 'They looked at each other' (Birbirlerine baktılar).",
          ),
        ],
      ),
    ],
  ),

// ==========================================================================
  // 3. KLASÖR: B2 - B2+ (ÜST ORTA SEVİYE - FAZ 3 TAM DOLU)
  // ==========================================================================
  GrammarLevelFolder(
    levelCode: "B2-B2+",
    title: "B2 - B2+ Üst Orta Seviye",
    subtitle: "İleri zamanlar, ettirgen çatı, karma koşullar ve bağlaç ustalığı",
    primaryColor: Color(0xFF7C3AED),
    secondaryColor: Color(0xFF5B21B6),
    topics: [
      GrammarTopic(
        id: "b2_advanced_tenses",
        title: "1. Advanced Tenses & Time Clauses",
        description: "Gelecekte tamamlanmış eylemler, zaman bağlaçları ve geçmiş süreçler",
        icon: Icons.update_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b2_1_1",
            title: "Past Perfect Continuous",
            subtitle: "Geçmişteki bir olaydan önce belirli bir süre devam etmiş eylemler",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte başka bir eylem gerçekleşmeden önce başlamış ve o ana kadar kesintisiz devam etmiş süreçleri ('yapmaktaydım, ...dır yapıyordum') anlatır. Past Perfect Simple (had V3) eylemin tamamlanmış sonucuna odaklanırken, Past Perfect Continuous (had been V-ing) eylemin ne kadar sürdüğüne ve geçmişteki görünür fiziksel etkisine odaklanır.",
            formula: "(+) S + had been + V-ing\n(-) S + hadn't been + V-ing\n(?) Had + S + been + V-ing?",
            keyRules: [
              "Geçmişteki bir olaydan önce 'for, since, all day, how long' ile süreç vurgulanıyorsa kullanılır.",
              "Geçmişteki bir durumun (yorgunluk, ıslak zemin, kızarmış gözler) arka plan sebebini açıklarken kullanılır.",
              "DİKKAT: Durum fiilleri (know, believe, own, have-sahiplik) ve net sayı/miktar bildiren cümleler '-ing' alamaz; bunlarla 'had + V3' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "We had been waiting for nearly two hours when the bus finally arrived.",
                tr: "Otobüs nihayet geldiğinde neredeyse iki saattir beklemekteydik.",
                note: "Otobüsün gelmesi (arrived - V2) gerçekleşmeden önceki 2 saatlik kesintisiz süreç vurgulandı.",
              ),
              GrammarExample(
                en: "The ground was wet because it had been raining all night.",
                tr: "Yerler ıslaktı çünkü bütün gece yağmur yağmıştı.",
                note: "Geçmişteki görünür sonucun (was wet) süreçsel sebebi açıklandı.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda cümlede 'by the time / when + V2' ile birlikte 'for ... hours' gibi bir süreç ifadesi yan yana geldiyse doğru cevap doğrudan 'had been V-ing' (durum fiiliyse 'had V3') olur.",
          ),
          GrammarSubTopic(
            id: "b2_1_2",
            title: "Future Continuous Tense",
            subtitle: "Gelecekte belirli bir anda devam ediyor olacak eylemler (will be V-ing)",
            readingTime: "3 dk okuma",
            summary:
                "Gelecekte spesifik bir noktada yarıda/devam etmekte olacak eylemleri ('yapıyor olacağım') ve doğal akışı içinde gerçekleşecek planları anlatır. Ayrıca birinden bir şey istemeden önce kibar bir şekilde karşı tarafın planını sormak için de kullanılır.",
            formula: "(+) S + will be + V-ing\n(-) S + won't be + V-ing\n(?) Will + S + be + V-ing?",
            keyRules: [
              "at this time tomorrow, at 5 PM next Monday, in two weeks' time gibi nokta atışı gelecek zaman ifadeleriyle kullanılır.",
              "Karşı tarafı sıkıştırmadan kibarca plan sorma: 'Will you be using your laptop tonight?' (Bu akşam bilgisayarını kullanıyor olacak mısın? -> Kullanmayacaksan ödünç isteyeceğim).",
            ],
            examples: [
              GrammarExample(
                en: "Don't call me at 8 PM tonight; I will be flying to Amsterdam then.",
                tr: "Bu akşam saat 8'de beni arama; o sırada Amsterdam'a uçuyor olacağım.",
                note: "Saat 8'de uçuş eylemi yarıda (devam ediyor) olacağı için 'will be flying' seçildi.",
              ),
              GrammarExample(
                en: "This time next week, we will be lying on the beach.",
                tr: "Gelecek hafta tam bu vakitlerde sahilde uzanıyor olacağız.",
              ),
            ],
            proTip:
                "İpucu: 'This time tomorrow / next week / next year' kalıbını gördüğünüzde ilk bakacağınız zaman Future Continuous (will be V-ing) olmalıdır.",
          ),
          GrammarSubTopic(
            id: "b2_1_3",
            title: "Future Perfect Simple",
            subtitle: "Gelecekte belirli bir tarihe kadar tamamlanmış olacak eylemler (will have V3)",
            readingTime: "4 dk okuma",
            summary:
                "Gelecekteki belirli bir noktadan geriye bakıp, o tarihe kadar bir işin çoktan 'bitmiş, tamamlanmış olacağını' ifade eder. En karakteristik sinyali 'by' (...-e kadar / gelindiğinde) edatıdır.",
            formula: "S + will (not) have + V3 (Past Participle)",
            keyRules: [
              "by tomorrow, by 2030, by the end of this month, by the time + Present Simple yapılarıyla kullanılır.",
              "Eylemin devam etmesi değil, belirtilen gelecek tarihten ÖNCE tamamlanıp bitmesi esastır.",
              "in two years' time (iki yıl içinde/sonunda) gibi ifadelerle de bitmişlik vurgulanabilir.",
            ],
            examples: [
              GrammarExample(
                en: "By the end of this year, I will have saved enough money to buy a car.",
                tr: "Bu yılın sonuna kadar araba almak için yeterince para biriktirmiş olacağım.",
                note: "'By the end of...' gelecekte bir son teslim tarihi (deadline) çizer.",
              ),
              GrammarExample(
                en: "By the time you wake up, we will have landed in London.",
                tr: "Sen uyanana kadar biz Londra'ya inmiş olacağız.",
              ),
            ],
            proTip:
                "İpucu: 'By + Gelecek Zaman' ile 'Until + Gelecek Zaman' farkına dikkat edin: 'I will stay until Friday' (Cuma'ya kadar kalacağım - will V1) vs. 'I will have left by Friday' (Cuma'ya kadar çoktan ayrılmış olacağım - will have V3).",
          ),
          GrammarSubTopic(
            id: "b2_1_4",
            title: "Future Perfect Continuous",
            subtitle: "Gelecekte bir noktaya gelindiğinde eylemin ne kadar süredir devam ediyor olacağı",
            readingTime: "3 dk okuma",
            summary:
                "Gelecekte belirli bir tarihe ulaşıldığında (`by...`), devam etmekte olan bir eylemin kaç yıldır veya ne kadar süredir (`for...`) yapılıyor olacağını vurgular. Genellikle çalışma süresi, ikamet süresi veya evlilik yıl dönümü gibi süreçlerde kullanılır.",
            formula: "By + Gelecek Zaman, S + will have been + V-ing + for + Süreç",
            keyRules: [
              "Cümlede hem gelecekteki referans noktası ('by next month') hem de toplam süre ('for ten years') aynı anda bulunur.",
              "Durum fiilleriyle (be, know, have, own) KULLANILAMAZ; bunlarla Future Perfect Simple (will have V3) kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "By next June, she will have been working at this hospital for twenty years.",
                tr: "Gelecek hazirana gelindiğinde bu hastanede yirmi yıldır çalışıyor olacak.",
                note: "Hem 'By next June' (bitiş referansı) hem de 'for 20 years' (süreç) bir arada.",
              ),
              GrammarExample(
                en: "By midnight, we will have been driving for ten hours nonstop.",
                tr: "Gece yarısı olduğunda on saattir aralıksız araba sürüyor olacağız.",
              ),
            ],
            proTip:
                "İpucu: Formül denklemi çok nettir: 'By (Gelecek)' + 'For (Süre)' + Eylem Fiili = 'will have been V-ing'. Eğer fiil 'know' veya 'be' ise 'will have known / been' seçin.",
          ),
          GrammarSubTopic(
            id: "b2_1_5",
            title: "Future Time Clauses (Zaman Bağlaçları)",
            subtitle: "When, as soon as, until, once, by the time + Present Simple / Perfect",
            readingTime: "4 dk okuma",
            summary:
                "Gelecekte gerçekleşecek iki olayı zaman bağlaçlarıyla birbirine bağlarken, bağlacın bulunduğu yan cümlede (Time Clause) kesinlikle 'will' veya 'be going to' kullanılmaz. Bunun yerine geniş zaman (Present Simple) veya eylemin tamamen bitmesi şartsa Present Perfect kullanılır.",
            formula: "When / As soon as / After / Before / Until / Once + Present Simple (veya Present Perfect), Future (will V1)",
            keyRules: [
              "Zaman bağlacının hemen sağındaki yan cümlede 'will / would' YASAKTIR.",
              "Birinci iş tamamen bitmeden ikinci işe geçilmeyeceği vurgulanmak istenirse bağlaçtan sonra Present Perfect (have/has V3) tercih edilir.",
            ],
            examples: [
              GrammarExample(
                en: "I will let you know as soon as the results are announced.",
                tr: "Sonuçlar açıklanır açıklanmaz sana haber vereceğim.",
                note: "Gelecekten bahsedilse de 'as soon as' sonrasında 'will be announced' değil, 'are announced' kullanıldı.",
              ),
              GrammarExample(
                en: "You can go out once you have finished all your assignments.",
                tr: "Tüm ödevlerini bitirdikten sonra dışarı çıkabilirsin.",
                note: "'once + have finished' ödevin tamamen bitmiş olması şartını vurgular.",
              ),
            ],
            proTip:
                "İpucu: 'When' kelimesi zaman bağlacıysa 'will' almaz ('Call me when he comes'). Ancak 'When' bir bilgi sorusu (Noun Clause - ne zaman geleceğini) ise 'will' ALABİLİR: 'I don't know when he will come.'",
          ),
          GrammarSubTopic(
            id: "b2_1_6",
            title: "Future in the Past & Was/Were to have V3",
            subtitle: "Geçmişin geleceği (was going to / would) ve gerçekleşmemiş planlar",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişteki bir noktadan o anın geleceğine dair yapılan planları, tahminleri veya vaatleri anlatır. Özellikle 'was/were going to V1' ve resmi 'was/were to have V3' yapıları, geçmişte planlanıp bir engel yüzünden GERÇEKLEŞMEMİŞ niyetleri vurgulamak için kullanılır.",
            formula: "Niyet/Plan: was / were going to + V1\nResmi Gerçekleşmemiş Plan: was / were to have + V3",
            keyRules: [
              "'I was going to call you, but...' kalıbı 'Seni arayacaktım ama (bir şey oldu ve arayamadım)' anlamında çok yaygındır.",
              "'Was/were to + V1' geçmişteki resmi programları; 'was/were to have + V3' ise iptal olan resmi planları anlatır.",
            ],
            examples: [
              GrammarExample(
                en: "We were going to have a barbecue, but it started pouring with rain.",
                tr: "Mangal yapacaktık ama sağanak yağmur başladı (Yapamadık).",
              ),
              GrammarExample(
                en: "The summit was to have taken place in Geneva, but it was cancelled.",
                tr: "Zirve Cenevre'de gerçekleşecekti (planlanmıştı) ancak iptal edildi.",
                note: "'was to have + V3' planın suya düştüğünü tek başına kanıtlar.",
              ),
            ],
            proTip:
                "İpucu: Cümlenin ikinci yarısında 'but...' ile başlayan bir aksilik varsa, ilk yarıda mutlaka 'was/were going to V1' veya 'was/were to have V3' arayın.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b2_past_modals",
        title: "2. Past Modals & Speculation (Geçmiş Kipler)",
        description: "Geçmişe yönelik çıkarımlar, eleştiriler, pişmanlıklar ve tercihler",
        icon: Icons.history_edu_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b2_2_1",
            title: "Must have V3 vs. Can't / Couldn't have V3",
            subtitle: "Geçmişteki olaylar hakkında %95 güçlü mantıksal çıkarım",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte yaşanmış bir olay hakkında elimizdeki güçlü kanıtlara bakarak 'kesin öyle olmuş olmalı' derken 'must have V3', 'kesinlikle öyle olmuş olamaz, imkansız' derken ise 'can't / couldn't have V3' kullanılır.",
            formula: "Güçlü Olumlu Çıkarım: S + must have + V3 (been V-ing)\nGüçlü Olumsuz Çıkarım: S + can't / couldn't have + V3",
            keyRules: [
              "'Must have V3' geçmişte bir zorunluluk DEĞİLDİR (geçmiş zorunluluk 'had to'dur); sadece güçlü tahmindir.",
              "Olumsuz geçmiş çıkarımda 'mustn't have V3' diye bir yapı YOKTUR; 'can't have V3' veya 'couldn't have V3' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "The streets are covered in snow; it must have snowed heavily last night.",
                tr: "Sokaklar karla kaplı; dün gece yoğun kar yağmış olmalı.",
                note: "Sokakların karla kaplı olması somut kanıttır -> must have V3.",
              ),
              GrammarExample(
                en: "You can't have seen Alex at the mall yesterday; he is in Berlin!",
                tr: "Dün AVM'de Alex'i görmüş olamazsın; o Berlin'de!",
              ),
            ],
            proTip:
                "İpucu: Geçmişteki çıkarım anlık bir olay değil de bir süreçse 'must have been V-ing' kullanılır: 'He didn't hear the doorbell; he must have been sleeping.' (Uyuyor olmuş olmalı).",
          ),
          GrammarSubTopic(
            id: "b2_2_2",
            title: "May / Might / Could have V3",
            subtitle: "Geçmişteki belirsiz olasılıklar ve gerçekleşmemiş ihtimaller",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişte olmuş bir olayın nedenini kesin olarak bilmediğimizde '%50 ihtimalle öyle olmuş olabilir' demek için kullanılır. Ayrıca 'could have V3' yapısı, geçmişte yapma imkanı/yeteneği varken yapılmamış ('yapabilirdim ama yapmadım') fırsatları da anlatır.",
            formula: "Geçmiş İhtimal: may / might / could + have + V3\nKaçan Fırsat / Ucuz Atlama: could have + V3",
            keyRules: [
              "'May have V3' ve 'Might have V3' olumsuzda 'may not have V3 / might not have V3' (olmamış olabilir) şeklinde kullanılır.",
              "DİKKAT: 'Could have V3' olumlu cümlede iki anlama gelir: 1) Belki olmuştur (%50 tahmin), 2) Olabilirdi ama olmadı (Ucuz atlatılan tehlike veya kaçan fırsat).",
            ],
            examples: [
              GrammarExample(
                en: "She isn't answering her phone; she might have left it in the office.",
                tr: "Telefonuna cevap vermiyor; onu ofiste unutmuş olabilir.",
              ),
              GrammarExample(
                en: "Why did you drive so fast? You could have had a terrible accident!",
                tr: "Neden bu kadar hızlı sürdün? Korkunç bir kaza yapabilirdin! (Ama şans eseri yapmadın).",
                note: "'Could have V3' burada gerçekleşmemiş bir tehlikeyi eleştiriyor.",
              ),
            ],
            proTip:
                "İpucu: 'May not have V3' (%50 yapmamış olabilir - belirsizlik) ile 'Can't have V3' (%99 yapmış olamaz - imkansızlık) arasındaki kesinlik farkına dikkat edin.",
          ),
          GrammarSubTopic(
            id: "b2_2_3",
            title: "Should have V3 / Ought to have V3",
            subtitle: "Geçmişe yönelik eleştiri, sitem ve pişmanlık (-meliydin ama yapmadın)",
            readingTime: "3 dk okuma",
            summary:
                "Geçmişte yapılması doğru veya gerekli olan bir şeyin YAPILMADIĞINI ('yapmalıydın ama yapmadın') veya yapılmaması gereken bir hatanın YAPILDIĞINI ('yapmamalıydın ama yaptın') anlatarak pişmanlık ve eleştiri bildirir.",
            formula: "Yapmalıydın (Yapmadın): should / ought to + have + V3\nYapmamalıydın (Yaptın): shouldn't / ought not to + have + V3",
            keyRules: [
              "Kendimiz için kullanırsak 'pişmanlık', başkası için kullanırsak 'eleştiri/sitem' anlamı taşır.",
              "Gerçekleşen olay her zaman söylenenin tam tersidir.",
            ],
            examples: [
              GrammarExample(
                en: "I should have backed up my code before updating the system.",
                tr: "Sistemi güncellemeden önce kodumu yedeklemeliydim (Ama yedeklemedim, pişmanım).",
              ),
              GrammarExample(
                en: "You shouldn't have spoken to her so rudely in front of everyone.",
                tr: "Herkesin önünde onunla bu kadar kaba konuşmamalıydın (Ama konuştun).",
              ),
            ],
            proTip:
                "İpucu: 'Should have V3' (yapmalıydın) ile 'Must have V3' (yapmış olmalı) Türkçeye çevrilirken çok karıştırılır. Eleştiri/hata varsa 'should have V3', kanıta dayalı tahmin varsa 'must have V3' seçin.",
          ),
          GrammarSubTopic(
            id: "b2_2_4",
            title: "Needn't have V3 vs. Didn't need to V1",
            subtitle: "Boşu boşuna yapıldı vs. Gerek yoktu ve yapılmadı farkı",
            readingTime: "4 dk okuma",
            summary:
                "İkisi de geçmişte bir eylemin gerekli olmadığını anlatır ancak eylemin gerçekleşip gerçekleşmediği konusunda ayrılırlar: 'Needn't have V3' eylemin boşu boşuna YAPILDIĞINI; 'Didn't need to V1' ise gerek olmadığı önceden bilindiği için hiç YAPILMADIĞINI gösterir.",
            formula: "Gereksiz Yere Yapıldı (Boşa Gitti): needn't have + V3\nGerek Yoktu (Yapılmadı): didn't need to + V1 / didn't have to + V1",
            keyRules: [
              "Needn't have V3: Zaman, para veya emek harcandı, eylem yapıldı ama sonradan gereksiz olduğu anlaşıldı.",
              "Didn't need to V1: Gerek olmadığı baştan biliniyordu, bu yüzden eylem hiç yapılmadı.",
            ],
            examples: [
              GrammarExample(
                en: "I needn't have cooked so much food; nobody was hungry.",
                tr: "Bu kadar çok yemek pişirmeme gerek yokmuş (Ama pişirdim, yemekler boşa gitti).",
              ),
              GrammarExample(
                en: "The entrance was free, so we didn't need to buy tickets.",
                tr: "Giriş ücretsizdi, bu yüzden bilet almamıza gerek kalmadı (Almadık).",
              ),
            ],
            proTip:
                "İpucu: Soruda eylemin yapılıp boşa gittiğine dair bir ipucu ('it was a waste of time', 'unfortunately I did') varsa kesinlikle 'needn't have V3' seçilir.",
          ),
          GrammarSubTopic(
            id: "b2_2_5",
            title: "Would rather & Would sooner",
            subtitle: "Özne aynıyken ve farklıyken tercih bildirme (Şimdi ve Geçmiş)",
            readingTime: "4 dk okuma",
            summary:
                "'Tercih ederim' anlamına gelen bu yapılarda en kritik nokta, tercihi yapan kişi ile eylemi yapacak kişinin AYNI mı yoksa FARKLI mı olduğudur. Özneler aynıysa yalın fiil, özneler farklıysa 'Unreal Past' (Past Simple / Past Perfect) kullanılır!",
            formula: "Aynı Özne (Şimdi): S + would rather (not) + V1 (than V1)\nAynı Özne (Geçmiş): S + would rather + have V3\nFarklı Özne (Şimdi): S1 + would rather + S2 + Past Simple (V2)\nFarklı Özne (Geçmiş): S1 + would rather + S2 + Past Perfect (had V3)",
            keyRules: [
              "Ben kendi adıma tercih yapıyorsam ('I'd rather stay home') fiil yalındır (V1). Olumsuzu 'would rather not V1'dir.",
              "Ben BAŞKASININ bir şey yapmasını tercih ediyorsam ('I'd rather YOU...') araya yeni özne girer ve fiil şimdiki zaman için V2, geçmiş zaman için had V3 olur!",
            ],
            examples: [
              GrammarExample(
                en: "I'd rather stay in tonight than go out in this cold.",
                tr: "Bu soğukta dışarı çıkmaktansa bu akşam evde kalmayı tercih ederim.",
                note: "Aynı özne (Ben) -> 'stay' ve 'go' yalın (V1).",
              ),
              GrammarExample(
                en: "I would rather you didn't smoke in the living room.",
                tr: "Oturma odasında sigara içmemeni tercih ederim (Şu an/Genel).",
                note: "Farklı özne ('I' ve 'you') olduğu için şimdiki zamanda 'didn't smoke' (V2) kullanıldı.",
              ),
              GrammarExample(
                en: "I'd rather you hadn't told him my secret yesterday.",
                tr: "Dün ona sırrımı söylememiş olmanı tercih ederdim.",
                note: "Farklı özne + Geçmiş zaman ('yesterday') -> 'hadn't told' (Past Perfect).",
              ),
            ],
            proTip:
                "İpucu: 'Would rather'dan hemen sonra 'you, he, she, they, my brother' gibi ikinci bir özne görüyorsanız yalın fiili unutun; tıpkı 'Wish' cümlesi gibi V2 veya had V3 seçin.",
          ),
          GrammarSubTopic(
            id: "b2_2_6",
            title: "It's (high/about) time + Past Tense",
            subtitle: "Bir şeyin yapılma vaktinin çoktan geldiğini ve geciktiğini vurgulama",
            readingTime: "2 dk okuma",
            summary:
                "'Artık ... yapmanın vakti geldi (hatta geçiyor bile!)' diyerek karşı tarafı hafifçe eleştirmek veya harekete geçirmek için kullanılır. Anlam tamamen şimdiki zamandır ancak gecikmişlik vurgusu için fiil Past Simple (V2) çekimlenir.",
            formula: "It's time / It's high time / It's about time + S + V2 (Past Simple)",
            keyRules: [
              "Kalıptan sonra bir özne (you, we, he) geliyorsa fiil her zaman V2 (Past Simple) olur, ancak anlam ŞU ANDIR.",
              "Eğer özne yoksa doğrudan 'It's time to + V1' kullanılır (Eleştiri içermez, normal zamanı geldi demektir).",
            ],
            examples: [
              GrammarExample(
                en: "It's high time you found a serious job and moved out.",
                tr: "Ciddi bir iş bulmanın ve ayrı eve çıkmanın vakti çoktan geldi.",
                note: "Hala iş bulmadığı için eleştiri var -> 'found' ve 'moved' (V2).",
              ),
              GrammarExample(
                en: "It's about time we bought a new washing machine.",
                tr: "Yeni bir çamaşır makinesi almamızın vakti geldi de geçiyor.",
              ),
            ],
            proTip:
                "İpucu: 'It's high time + Özne' kalıbında asla Past Perfect (had V3) veya Future (will) kullanılmaz; tek doğru cevap Past Simple (V2) formudur.",
          ),
          GrammarSubTopic(
            id: "b2_2_7",
            title: "Be supposed to & Be meant to",
            subtitle: "Beklentiler, kurallar, görevler ve gerçekleşmeyen planlar",
            readingTime: "3 dk okuma",
            summary:
                "Bir kurala, anlaşmaya veya genel beklentiye göre 'yapılması gereken, öyle olması beklenen' durumları anlatır. Geçmiş hali olan 'was/were supposed to V1', genellikle yapılması gereken ama YAPILMAYAN (ihmal edilen) işler için mazeret veya sitem bildirir.",
            formula: "Şimdi: am / is / are + supposed to + V1\nGeçmiş (Yapacaktı ama yapmadı): was / were + supposed to + V1",
            keyRules: [
              "Olumsuz hali ('not supposed to') kibarca yasak bildirir: 'You aren't supposed to park here' (Buraya park etmemeniz gerekiyor).",
              "'Was/were supposed to' %90 ihtimalle beklentinin gerçekleşmediğini ima eder.",
            ],
            examples: [
              GrammarExample(
                en: "The meeting was supposed to start at 10, but the director was late.",
                tr: "Toplantının 10'da başlaması gerekiyordu (bekleniyordu) ama müdür geç kaldı.",
              ),
              GrammarExample(
                en: "This comedy movie is supposed to be hilarious.",
                tr: "Bu komedi filminin çok komik olduğu söyleniyor (genel beklenti öyle).",
              ),
            ],
            proTip:
                "İpucu: 'I suppose so' (Sanırım öyle) aktif bir düşünce fiilidir; ancak pasif yapıdaki 'be supposed to' tamamen 'görev/beklenti/kural' anlamındadır.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b2_mixed_conditionals",
        title: "3. Mixed Conditionals & Unreal Past",
        description: "Zamanların kesiştiği karma koşullar ve geçmiş pişmanlıklar",
        icon: Icons.shuffle_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b2_3_1",
            title: "Mixed Conditional: Past -> Present",
            subtitle: "Geçmişteki bir olayın ŞU ANKİ sonucunu anlatma (If + Type 3, Type 2)",
            readingTime: "4 dk okuma",
            summary:
                "En yaygın karma koşul tipidir. Geçmişte yaptığımız (veya yapmadığımız) bir eylemin, tam şu andaki hayatımızı nasıl etkilediğini anlatır. Şart kısmı geçmişte olduğu için Type 3 (had V3), sonuç kısmı şu anda olduğu için Type 2 (would V1) kullanılır.",
            formula: "If + Past Perfect (had + V3) [Geçmiş], S + would / could + V1 [Şu An - now/today]",
            keyRules: [
              "If cümlesinde 'yesterday, last night, when I was young' gibi geçmiş ipuçları; ana cümlede ise 'now, right now, today, currently' gibi şimdiki zaman ipuçları bulunur.",
            ],
            examples: [
              GrammarExample(
                en: "If I had accepted that job offer in 2022, I would be living in Tokyo now.",
                tr: "2022'de o iş teklifini kabul etmiş olsaydım (Geçmiş), şu anda Tokyo'da yaşıyor olurdum (Şimdi).",
                note: "Şart 2022'de kaldı (had accepted), sonuç ise 'now' kelimesiyle şu ana bağlandı (would be living).",
              ),
              GrammarExample(
                en: "If you had eaten breakfast this morning, you wouldn't be so hungry right now.",
                tr: "Bu sabah kahvaltı yapmış olsaydın, şu anda bu kadar aç olmazdın.",
              ),
            ],
            proTip:
                "İpucu: Bir 'If' sorusunda ilk yarıda 'last year / yesterday', ikinci yarıda 'now / today' görüyorsanız standart Type 2 veya Type 3'ü bırakıp doğrudan bu Mixed yapıyı (had V3 -> would V1) işaretleyin.",
          ),
          GrammarSubTopic(
            id: "b2_3_2",
            title: "Mixed Conditional: Present -> Past",
            subtitle: "Genel bir karakter/durum özelliğinin GEÇMİŞTEKİ bir olaya etkisi (If + Type 2, Type 3)",
            readingTime: "4 dk okuma",
            summary:
                "Değişmeyen genel bir durumumuzun, kişilik özelliğimizin veya yeteneğimizin (Present), geçmişteki spesifik bir olayı nasıl etkilediğini anlatır. Şart kısmı genel bir durum olduğu için Type 2 (V2 / were), sonuç kısmı geçmişte tamamlanmış bir olay olduğu için Type 3 (would have V3) olur.",
            formula: "If + Past Simple (V2 / were) [Genel Durum], S + would / could + have V3 [Geçmiş Olay]",
            keyRules: [
              "Genellikle 'If I weren't so shy', 'If I knew Spanish', 'If he were more careful' gibi kişinin genel karakterini anlatan şartlarla başlar.",
            ],
            examples: [
              GrammarExample(
                en: "If I spoke German fluently, I would have translated the contract for you yesterday.",
                tr: "Almancayı akıcı konuşabilseydim (genelde konuşamıyorum), dün senin için sözleşmeyi çevirirdim.",
                note: "Almanca bilmemek genel durum (spoke - Type 2), dün çevirememiş olmak geçmiş olay (would have translated - Type 3).",
              ),
              GrammarExample(
                en: "If she weren't afraid of flying, she would have come with us to Paris last summer.",
                tr: "Uçmaktan korkmasaydı (genel fobisi), geçen yaz bizimle Paris'e gelirdi.",
              ),
            ],
            proTip:
                "İpucu: Şart kısmında zaman zarfı olmayıp genel bir özellikten ('If I were taller / richer') bahsediliyor ve ana cümlede 'yesterday / last week' geçiyorsa bu yapı kullanılır.",
          ),
          GrammarSubTopic(
            id: "b2_3_3",
            title: "Wish / If only + Past Perfect",
            subtitle: "Geçmişte yaşanmış olaylara duyulan derin pişmanlık (Keşke yapsaydım)",
            readingTime: "3 dk okuma",
            summary:
                "B1 seviyesinde gördüğümüz 'wish + V2' şu anki dilekler içindi. Geçmişte yaptığımız bir hatadan veya kaçırdığımız bir fırsattan dolayı duyduğumuz pişmanlığı ('Keşke öyle yapmasaydım / yapsaydım') anlatmak için ise bir derece daha geçmişe gidilerek 'wish / if only + had V3' kullanılır.",
            formula: "S + wish / If only + S + had (not) + V3 (veya could have V3)",
            keyRules: [
              "Geçmiş zaman zarfları (yesterday, last night, when I was at university) varsa 'wish' sonrasında kesinlikle 'had + V3' kullanılır.",
              "Geçmiş pişmanlıklarda 'wish + would have V3' KULLANILMAZ; 'had V3' zorunludur.",
            ],
            examples: [
              GrammarExample(
                en: "I wish I had listened to your advice before investing my money.",
                tr: "Paramı yatırmadan önce keşke senin tavsiyeni dinleseydim.",
                note: "Geçmişte dinlemedi ve şu an pişman -> had listened.",
              ),
              GrammarExample(
                en: "If only we hadn't left the map at the hotel!",
                tr: "Keşke haritayı otelde unutmasaydık!",
              ),
            ],
            proTip:
                "İpucu: Wish özet tablosu: Şu an için -> V2 (knew) | Gelecek/Şikayet için -> would V1 | Geçmiş pişmanlık için -> had V3.",
          ),
          GrammarSubTopic(
            id: "b2_3_4",
            title: "As if / As though (Sanki / -mış Gibi)",
            subtitle: "Gerçek görünüm ile gerçek dışı benzetme arasındaki zaman farkı",
            readingTime: "4 dk okuma",
            summary:
                "'Sanki / -mış gibi' anlamına gelen bu iki bağlaçta, yapılan benzetme GERÇEK (doğru olma ihtimali yüksek) ise normal zamanlar; benzetme GERÇEK DIŞI (hayali/imkansız) ise 'Unreal Past' (V2 veya had V3) kullanılır.",
            formula: "Gerçek İhtimal: look/sound + as if + Present / Future\nŞu An Gerçek Dışı: talk/act + as if + Past Simple (V2 / were)\nGeçmiş Gerçek Dışı: talk/look + as if + Past Perfect (had V3)",
            keyRules: [
              "Kanıta dayalı gerçekçi gözlem: 'Look at the clouds; it looks as if it is going to rain.' (Gerçekten yağacak gibi).",
              "Şu anki gerçek dışı rol yapma: 'He orders us around as if he were the boss.' (Patronmuş gibi emir veriyor ama patron DEĞİL -> V2/were).",
              "Geçmişteki bir olayı yaşamış gibi davranma: 'She talks about Rome as though she had been there.' (Orada bulunmuş gibi konuşuyor ama gitmedi -> had V3).",
            ],
            examples: [
              GrammarExample(
                en: "He spends money as if he were a billionaire, though he is in debt.",
                tr: "Borç içinde olmasına rağmen sanki milyardermiş gibi para harcıyor.",
                note: "Gerçekte milyarder olmadığı için 'is' değil 'were' (Unreal Past) kullanıldı.",
              ),
              GrammarExample(
                en: "You look pale, as though you had seen a ghost!",
                tr: "Bembeyaz görünüyorsun, sanki hayalet görmüş gibisin!",
                note: "Görmek eylemi bakıştan önce gerçekleştiği (ve hayali olduğu) için 'had seen' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'as if / as though' öncesinde 'act, behave, talk, treat' fiilleri varsa %90 ihtimalle gerçek dışı bir benzetme vardır; şıklarda V2 (were) veya had V3 arayın.",
          ),
          GrammarSubTopic(
            id: "b2_3_5",
            title: "Suppose / Supposing / What if / Imagine",
            subtitle: "Varsayalım ki... / Ya şöyle olursa? kurgusal senaryo kalıpları",
            readingTime: "2 dk okuma",
            summary:
                "Konuşmanın başında karşı tarafa kurgusal bir senaryo sunmak için 'If' yerine kullanılan ifadelerdir. Tıpkı 'If' gibi Type 1 (gerçekçi), Type 2 (şu an hayali) ve Type 3 (geçmiş hayali) kurallarının tamamına birebir uyarlar.",
            formula: "Gerçekçi: What if + Present Simple?\nHayali (Şimdi): Suppose / Imagine + Past Simple (V2)?\nHayali (Geçmiş): Supposing + Past Perfect (had V3)?",
            keyRules: [
              "'What if' genellikle olası bir aksiliği sorarken kullanılır: 'What if the train is late?'",
              "'Suppose / Supposing / Imagine' ise hayali senaryo kurarken V2 veya had V3 ile tercih edilir.",
            ],
            examples: [
              GrammarExample(
                en: "Supposing you won the lottery tomorrow, what would you do first?",
                tr: "Varsayalım ki yarın piyangoyu kazandın, ilk ne yapardın?",
                note: "Type 2 kurgusu -> won (V2), would do.",
              ),
              GrammarExample(
                en: "What if nobody had noticed the fire in time?",
                tr: "Ya kimse yangını zamanında fark etmemiş olsaydı (ne olurdu)?",
              ),
            ],
            proTip:
                "İpucu: Bu kelimeleri gördüğünüzde üzerini çizip yerine 'If' yazın; cümlenin geri kalanındaki 'will / would / would have V3' yapısına göre zamanı seçin.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b2_causatives_passive",
        title: "4. Causatives, Advanced Passive & Reporting",
        description: "İşi başkasına yaptırma, akademik edilgen çatı ve özel aktarım fiilleri",
        icon: Icons.engineering_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b2_4_1",
            title: "Causatives: Have / Get something done",
            subtitle: "Profesyonel hizmet alma ve bir işi başkasına yaptırma",
            readingTime: "4 dk okuma",
            summary:
                "Bir işi kendimiz yapmayıp bir uzmana (berbere, tamirciye, doktora) ücret veya rica karşılığı yaptırdığımızı anlatmak için kullanılır. Ayrıca başımıza gelen talihsiz/istenmeyen olayları (bir şeyini çaldırmak, burnunu kırdırmak) ifade etmek için de bu kalıp kullanılır.",
            formula: "S + have / get (Her zamanda çekimlenebilir) + Nesne (Something) + V3 (Past Participle)",
            keyRules: [
              "Nesne (saç, araba, diş, ev) her zaman have/get ile V3 ARASINA girer!",
              "'Get something done' yapısı 'Have something done' ile aynı anlamdadır; sadece günlük konuşmada biraz daha yaygındır.",
              "'I cut my hair' (Saçımı kendim kestim) vs. 'I had my hair cut' (Saçımı kuaföre kestirdim).",
            ],
            examples: [
              GrammarExample(
                en: "I am going to have my car serviced before the long trip.",
                tr: "Uzun yolculuktan önce arabamı bakıma sokacağım (baktırtacağım).",
                note: "have + my car (nesne) + serviced (V3).",
              ),
              GrammarExample(
                en: "We are getting the roof repaired right now.",
                tr: "Şu anda çatıyı tamir ettiriyoruz.",
              ),
              GrammarExample(
                en: "He had his wallet stolen while travelling on the metro.",
                tr: "Metroda seyahat ederken cüzdanını çaldırdı (İstenmeyen deneyim).",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'have / get' sonrasında cansız bir nesne (the house, my teeth, thewatch) görüyorsanız, boşluğa to V1 veya V1 değil, doğrudan **V3** seçin!",
          ),
          GrammarSubTopic(
            id: "b2_4_2",
            title: "Have sb do vs. Get sb to do",
            subtitle: "İşi yapan kişiyi (ustayı/asistanı) belirterek iş yaptırma",
            readingTime: "3 dk okuma",
            summary:
                "Eğer cümlede yapılan eşyayı değil de, işi yaptırdığımız KİŞİYİ (tamirciyi, sekreteri, kardeşimizi) nesne olarak kullanacaksak 'have' ve 'get' farklı fiil formları alır: 'Have' görevlendirme bildirir ve yalın fiil (V1) alır; 'Get' ise ikna etme bildirir ve 'to + V1' alır!",
            formula: "Görevlendirme: S + have + Kişi (Somebody) + V1 (Yalın!)\nİkna Etme: S + get + Kişi (Somebody) + TO + V1",
            keyRules: [
              "Have + Kişi + V1 (to YOK!): 'I had the mechanic check the brakes.'",
              "Get + Kişi + TO V1 (to VAR!): 'I got my friend to help me move.'",
            ],
            examples: [
              GrammarExample(
                en: "The manager had her assistant book the flight tickets.",
                tr: "Müdür, asistanına uçak biletlerini rezerve ettirdi.",
                note: "had + her assistant (kişi) + book (V1 - yalın).",
              ),
              GrammarExample(
                en: "How did you get the children to go to bed so early?",
                tr: "Çocukları bu kadar erken yatmaya nasıl ikna ettin (yatırdın)?",
                note: "get + the children (kişi) + to go (to V1).",
              ),
            ],
            proTip:
                "İpucu: Altın Ettirgen Tablosu:\n• have/get + Cansız Nesne -> **V3**\n• have + Kişi -> **V1**\n• get + Kişi -> **to V1**",
          ),
          GrammarSubTopic(
            id: "b2_4_3",
            title: "Make / Let / Help / Force / Allow",
            subtitle: "Zorlama ve izin verme yapıları ile Passive dönüşümü (be made to V1)",
            readingTime: "3 dk okuma",
            summary:
                "'Make' birini bir şey yapmaya zorlamak/sebep olmak; 'Let' ise izin vermek demektir. İkisi de aktif cümlede 'to' ALMAZ (yalın V1 alır). Ancak 'Make' yapısı pasif (edilgen) yapıldığında saklanan 'to' ortaya çıkar ve 'be made TO V1' olur!",
            formula: "Aktif: make / let + Kişi + V1 (Yalın)\nPasif: Kişi + be made + TO + V1\nEş Anlamlılar: force / allow / permit + Kişi + TO + V1",
            keyRules: [
              "Make + sb + V1 = Force + sb + to V1 (Zorlamak).",
              "Let + sb + V1 = Allow / Permit + sb + to V1 (İzin vermek).",
              "'Let' fiilinin pasif hali ('be let') kullanılmaz; onun yerine 'be allowed to V1' kullanılır.",
              "'Help' fiili jokerdir; arkasından hem 'V1' hem de 'to V1' alabilir ('help me carry' = 'help me to carry').",
            ],
            examples: [
              GrammarExample(
                en: "Active: The teacher made us rewrite the essay. -> Passive: We were made to rewrite the essay.",
                tr: "Öğretmen bize kompozisyonu yeniden yazdırdı. -> Kompozisyonu yeniden yazmaya mecbur bırakıldık.",
                note: "Aktifte 'made us rewrite' (yalın), pasifte 'were made TO rewrite' (to V1) oldu.",
              ),
              GrammarExample(
                en: "My parents don't let me stay out late. (= I am not allowed to stay out late.)",
                tr: "Ailem geç saate kadar dışarıda kalmama izin vermiyor.",
              ),
            ],
            proTip:
                "İpucu: Sınavların en klasik tuzağı 'was/were made' kalıbıdır. Aktifte 'make' yalın fiil alır diye pasifte de yalın seçmeyin: 'He was made TO wait for hours' her zaman 'to' alır.",
          ),
          GrammarSubTopic(
            id: "b2_4_4",
            title: "Impersonal Passive (Akademik Raporlama)",
            subtitle: "It is said that... / He is believed to be / to have V3",
            readingTime: "4 dk okuma",
            summary:
                "Haber bültenlerinde ve akademik makalelerde kaynağı kesin olmayan veya genel kanıyı yansıtan bilgileri ('söyleniyor, inanılıyor, iddia ediliyor, tahmin ediliyor') aktarmak için kullanılan üst düzey edilgen yapıdır. İki farklı dizilimi vardır.",
            formula: "1. Yol: It + is said/believed/reported + that + S + V\n2. Yol (Özne Başta): S + is said/believed + to V1 (Şimdi) / to have V3 (Geçmiş!)",
            keyRules: [
              "1. Yolda 'It is thought that...' dedikten sonra normal bir cümle kurulur.",
              "2. Yolda ise içerideki özne cümlenin en başına çekilir ve yanına 'to' getirilir:",
              "• Eylem genel/şimdi ise -> **to V1** (Simdiki süreçse -> **to be V-ing**)",
              "• Eylem GEÇMİŞTE olmuşsa -> **to have V3** (Geçmişte pasifse -> **to have been V3**).",
            ],
            examples: [
              GrammarExample(
                en: "It is believed that the suspect is hiding in the woods. -> The suspect is believed to be hiding in the woods.",
                tr: "Şüphelinin ormanda saklandığına inanılıyor.",
                note: "Şu anda saklanıyor (is hiding) olduğu için 'to be hiding' kullanıldı.",
              ),
              GrammarExample(
                en: "It is reported that the company lost millions last year. -> The company is reported to have lost millions last year.",
                tr: "Şirketin geçen yıl milyonlar kaybettiği bildiriliyor.",
                note: "Kayıp olayı GEÇMİŞTE ('last year') olduğu için 'to lose' değil, 'to have lost' (to have V3) kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Cümle 'The ancient temple is thought / believed / known...' diye başlıyorsa ve olay geçmişte gerçekleşmişse şıklarda doğrudan **to have V3** (pasifse **to have been V3**) arayın.",
          ),
          GrammarSubTopic(
            id: "b2_4_5",
            title: "Passive with Gerunds & Infinitives",
            subtitle: "being V3 / to be V3 / having been V3 / to have been V3",
            readingTime: "3 dk okuma",
            summary:
                "Gerund (V-ing) ve Infinitive (to V1) alan fiillerin veya edatların arkasındaki eylem edilgen (başkası tarafından yapılan) bir anlam taşıdığında bu kalıplar devreye girer.",
            formula: "Passive Gerund: being + V3 (Geçmiş: having been + V3)\nPassive Infinitive: to be + V3 (Geçmiş: to have been + V3)",
            keyRules: [
              "Normalde 'enjoy, hate, avoid, mind' ve edatlar (of, about, without) 'V-ing' alır. Eylem pasifse bu **being + V3** olur: 'I hate being told what to do' (Ne yapacağımın söylenmesinden nefret ederim).",
              "Normalde 'want, expect, hope, seem, would like' fiilleri 'to V1' alır. Eylem pasifse bu **to be + V3** olur: 'She expects to be promoted' (Terfi ettirilmeyi bekliyor).",
            ],
            examples: [
              GrammarExample(
                en: "Nobody likes being laughed at in public.",
                tr: "Kimse toplum içinde kendisine gülünmesinden hoşlanmaz.",
                note: "like + V-ing -> Pasif olduğu için 'being laughed at'.",
              ),
              GrammarExample(
                en: "The package seems to have been damaged during shipping.",
                tr: "Paket kargo sırasında hasar görmüş gibi görünüyor.",
                note: "seem + to + Geçmiş Pasif -> 'to have been damaged'.",
              ),
            ],
            proTip:
                "İpucu: Cümlede 'by...' ipucu varsa veya özne cansız olup kendi kendine o işi yapamıyorsa (The project needs to be completed), aktif değil pasif fiilimsi seçin.",
          ),
          GrammarSubTopic(
            id: "b2_4_6",
            title: "Advanced Reporting Verbs (Özel Aktarım Fiilleri)",
            subtitle: "accuse of, deny, admit, insist on, warn, advise, remind, blame",
            readingTime: "4 dk okuma",
            summary:
                "B1'deki 'said/told' yerine konuşmacının niyetini (suçlama, inkar etme, özür dileme, uyarma, ısrar etme) tek kelimede özetleyen ileri düzey aktarım fiilleridir. Her birinin arkasından gelen gramer kalıbı (to V1, V-ing veya edat + V-ing) sabittir.",
            formula: "1) Verb + to V1: agree, offer, refuse, promise, threaten\n2) Verb + sb + to V1: advise, warn, remind, persuade, urge\n3) Verb + (prep) + V-ing: admit, deny, suggest, accuse sb of, insist on, apologize for",
            keyRules: [
              "V-ing alanlar: admit (kabul etmek), deny (inkar etmek), suggest (önermek), recommend (tavsiye etmek).",
              "Edat + V-ing alanlar: accuse sb OF (suçlamak), blame sb FOR (suçlamak), congratulate sb ON (tebrik etmek), apologize FOR (özür dilemek), insist ON (ısrar etmek), discourage sb FROM (caydırmak).",
            ],
            examples: [
              GrammarExample(
                en: "The suspect denied stealing the confidential documents.",
                tr: "Şüpheli gizli belgeleri çaldığını inkar etti.",
                note: "'deny' arkasından 'to steal' değil, 'stealing' (V-ing) alır.",
              ),
              GrammarExample(
                en: "They accused the manager of hiding the financial losses.",
                tr: "Müdürünü mali kayıpları gizlemekle suçladılar.",
                note: "accuse + somebody + OF + V-ing.",
              ),
            ],
            proTip:
                "İpucu: 'Suggest', 'Recommend', 'Admit' ve 'Deny' dörtlüsünün arkasından doğrudan 'to V1' GELMEZ; her zaman 'V-ing' veya 'that + cümle' gelir.",
          ),
        ],
      ),
      GrammarTopic(
        id: "b2_clauses_participles",
        title: "5. Participles, Noun Clauses & Advanced Linkers",
        description: "Sıfat/zarf cümleciklerini kısaltma, isim cümlecikleri ve ileri bağlaçlar",
        icon: Icons.account_tree_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "b2_5_1",
            title: "Gerund/Infinitive Anlam Değiştiren Fiiller",
            subtitle: "remember, forget, regret, stop, try, mean, go on (+V-ing vs. +to V1)",
            readingTime: "5 dk okuma",
            summary:
                "Bu özel fiiller hem '-ing' hem de 'to V1' alabilir ancak hangisini aldığına göre cümlenin anlamı ve eylemin zaman sırası tamamen değişir.",
            formula: "+ V-ing: Geçmişte/Önceden yapılmış eylem\n+ to V1: Geleceğe yönelik görev, amaç veya yeni eylem",
            keyRules: [
              "REMEMBER / FORGET + V-ing: Geçmişte yaptığın bir anıyı hatırlamak / unutmak ('I remember locking the door' = Kapıyı kilitlediğim an gözümün önünde).",
              "REMEMBER / FORGET + to V1: Yapılması gereken bir görevi hatırlayıp yapmak / yapmayı unutmak ('Don't forget to lock the door').",
              "STOP + V-ing: Yaptığın bir işi/alışkanlığı tamamen bırakmak ('He stopped smoking').",
              "STOP + to V1: Yolda giderken veya başka bir iş yaparken '... yapmak amacıyla durmak/mola vermek' ('He stopped to smoke').",
              "TRY + V-ing: Bir sorunu çözmek için yöntem denemek (aspirin içmek vb.). | TRY + to V1: Zor bir şeyi başarmak için çabalamak, uğraşmak.",
              "MEAN + V-ing: Anlamına gelmek, gerektirmek. | MEAN + to V1: Niyet etmek, kastetmek.",
              "NEED + V-ing: Pasif anlam taşır! ('The car needs washing' = 'The car needs to be washed' - Arabanın yıkanmaya ihtiyacı var).",
            ],
            examples: [
              GrammarExample(
                en: "We stopped at a gas station to buy some coffee.",
                tr: "Biraz kahve almak için (amacıyla) bir benzin istasyonunda durduk.",
              ),
              GrammarExample(
                en: "I will never forget seeing the Northern Lights for the first time.",
                tr: "Kuzey Işıklarını ilk kez gördüğümü (o anıyı) asla unutmayacağım.",
              ),
              GrammarExample(
                en: "These plants need watering. (= need to be watered)",
                tr: "Bu bitkilerin sulanmaya ihtiyacı var.",
              ),
            ],
            proTip:
                "İpucu: Cümlenin başında cansız bir özne varsa ve yüklem 'need / want / require' ise, arkasından gelen **V-ing** doğrudan pasif ('to be V3') anlamı verir: 'My shoes need polishing.'",
          ),
          GrammarSubTopic(
            id: "b2_5_2",
            title: "Reduced Relative Clauses (Sıfat Cümleciği Kısaltmaları)",
            subtitle: "Who/Which/That bağlaçlarını atarak V-ing, V3 ve to V1 ile kısaltma",
            readingTime: "4 dk okuma",
            summary:
                "Akademik İngilizcede sıfat cümleciklerini daha akıcı ve kısa yazmak için 'who, which, that + be' kısmı atılarak cümle doğrudan fiilimsiye indirgenir.",
            formula: "Aktif Kısaltma: ... who/which + Aktif Fiil -> V-ing\nPasif Kısaltma: ... who/which + be V3 -> Sadece V3\nSıra Sayısı / Superlative: the first / the only / the best + to V1 (Pasifse: to be V3)",
            keyRules: [
              "İsmi niteleyen eylem AKTİF ise bağlaç atılır ve fiile **-ing** eklenir: 'The man (who is) standing by the door' -> 'The man standing by the door'.",
              "İsmi niteleyen eylem PASİF ise bağlaç ve 'be' atılır, sadece **V3** kalır: 'Cars (which are) produced in Japan' -> 'Cars produced in Japan'.",
              "İsmin önünde 'the first, the second, the last, the only, the best' veya bir Superlative varsa kısaltma **to + V1** (pasifse **to be V3**) ile yapılır!",
            ],
            examples: [
              GrammarExample(
                en: "Anyone wishing to join the tour must register by Friday.",
                tr: "Tura katılmak isteyen herkes cuma gününe kadar kayıt yaptırmalıdır.",
                note: "'Anyone who wishes' aktif olduğu için 'Anyone wishing' olarak kısaltıldı.",
              ),
              GrammarExample(
                en: "Marie Curie was the first woman to win a Nobel Prize.",
                tr: "Marie Curie, Nobel Ödülü kazanan ilk kadındı.",
                note: "'the first' sıra sayısı olduğu için 'winning' değil, 'to win' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Sadece ÖZNE konumundaki Relative Clause'lar kısaltılabilir. Eğer 'who/which' sonrasında yeni bir özne geliyorsa ('The book which I read') bu cümle V-ing veya V3 ile KISALTILAMAZ.",
          ),
          GrammarSubTopic(
            id: "b2_5_3",
            title: "Participle Clauses (Zarf Cümleciği Kısaltmaları)",
            subtitle: "İki cümlenin öznesi aynıyken zaman ve neden bağlaçlarını V-ing / V3 ile kısaltma",
            readingTime: "4 dk okuma",
            summary:
                "Özneleri AYNI olan iki cümlede 'while, when, because, as, after' gibi bağlaçları ve birinci özneyi atarak cümleye doğrudan V-ing (aktifse) veya V3 (pasifse) ile başlama tekniğidir.",
            formula: "Aktif (Yapan): V-ing ..., S + V (Feeling tired, I went to bed)\nPasif (Yapılan): V3 ..., S + V (Built in 1500, the castle is still strong)",
            keyRules: [
              "ALTIN KURAL: Virgülden sonraki ana cümlenin ÖZNESİ kimse, baştaki kısaltılmış eylemi yapan da odur! Özne eylemi kendisi yapıyorsa **V-ing**, eyleme maruz kalıyorsa **V3** seçilir.",
              "Olumsuz kısaltmalar 'Not + V-ing' ile başlar: 'Not knowing what to do, she called her lawyer.'",
            ],
            examples: [
              GrammarExample(
                en: "Walking down the street, I bumped into an old school friend.",
                tr: "Cadde boyunca yürürken eski bir okul arkadaşıma rastladım.",
                note: "Yürüyen kişi virgülden sonraki 'I' (aktif) olduğu için 'Walking' ile başladı.",
              ),
              GrammarExample(
                en: "Written in simple English, the book is ideal for beginners.",
                tr: "Basit bir İngilizceyle yazıldığı için kitap yeni başlayanlar için idealdir.",
                note: "Virgülden sonraki özne 'the book' (kitap kendi kendini yazamaz, pasif) olduğu için 'V3 (Written)' ile başladı.",
              ),
            ],
            proTip:
                "İpucu: Cümle başında boşluk ve ortada virgül varsa hemen virgülden sonraki İLK KELİMEYE (özneye) bakın: Özne işi yapabiliyorsa V-ing, yapamıyorsa (pasifse) V3 işaretleyin.",
          ),
          GrammarSubTopic(
            id: "b2_5_4",
            title: "Noun Clauses & 'The fact that'",
            subtitle: "Cümlede özne veya nesne görevinde kullanılan isim cümlecikleri",
            readingTime: "4 dk okuma",
            summary:
                "Tam bir cümlenin başına 'that, whether, if' veya bir 'Wh-' soru kelimesi (what, where, how, why) getirerek o cümleyi dev bir İSİM haline getirme yapısıdır. Cümlenin en başında özne olarak veya fiillerden/edatlardan sonra nesne olarak kullanılır.",
            formula: "1) That + S + V (... gerçeği / -dığı)\n2) Whether / If + S + V (...-ıp -madığı)\n3) Wh- (What/How/Why) + S + V (DÜZ CÜMLE SIRASI!)",
            keyRules: [
              "Noun Clause içindeki tüm soru kelimeleri (what, where, why) soru sormaz; bu yüzden her zaman **Özne + Fiil** (düz cümle) dizilimindedir.",
              "Cümle başında ÖZNE olarak veya edatlardan (in, on, of, about) sonra 'if' KULLANILAMAZ; sadece **whether** kullanılır ('Whether we will win is uncertain').",
              "İngilizcede edatlardan (in, on, about, despite, due to) sonra doğrudan 'that + cümle' GELEMEZ; araya mutlaka **the fact that** köprüsü konur!",
            ],
            examples: [
              GrammarExample(
                en: "What she said at the meeting shocked everyone in the room.",
                tr: "Toplantıda söylediği şey odadaki herkesi şok etti.",
                note: "'What she said' öbeği cümlenin tamamının öznesidir ve tekil kabul edilir.",
              ),
              GrammarExample(
                en: "We wasn't aware of the fact that the deadline had been changed.",
                tr: "Son teslim tarihinin değiştirildiği gerçeğinin farkında değildik.",
                note: "'of' edatından sonra 'of that' denemeyeceği için 'of the fact that' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Boşluktan hemen önce bir edat (in, of, about, to, despite) varsa ve boşluktan sonra tam bir cümle geliyorsa, 'that' şıkkını eleyip 'the fact that', 'whether' veya 'what/how' seçin.",
          ),
          GrammarSubTopic(
            id: "b2_5_5",
            title: "Contrast Linkers (Zıtlık Bağlaçları)",
            subtitle: "Although, Even though, Despite, In spite of, Whereas, While, However",
            readingTime: "4 dk okuma",
            summary:
                "Beklenmeyen sonuçları ('-e rağmen') veya iki farklı özne arasındaki taban tabana zıtlığı ('oysa, -iken') anlatan bağlaçlardır. Sınavlarda en çok arkasından **Cümle (S+V)** mi yoksa **İsim (Noun/V-ing)** mi aldıkları sorulur.",
            formula: "+ Cümle (S + V): Although / Even though / Though / Much as\n+ İsim / V-ing: Despite / In spite of (+ the fact that + S + V)\nTaban Tabana Kıyas: Whereas / While\nNoktalama ile: However, / Nevertheless, / Nonetheless, / Yet",
            keyRules: [
              "Although / Even though / Though arkasından mutlaka **Özne + Fiil (Tam Cümle)** alır.",
              "Despite / In spite of birer edattır; arkalarından **İsim (Noun), Zamir veya V-ing** alırlar. Cümle alacaklarsa yanlarına 'the fact that' eklenir. (DİKKAT: 'Despite OF' diye bir şey yoktur!).",
              "Whereas ve While, iki farklı şeyi kıyaslarken ('Ali çalışkandır, oysa kardeşi tembeldir') kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Although the traffic was heavy, we arrived at the airport on time.",
                tr: "Trafik yoğun olmasına rağmen havalimanına zamanında vardık.",
                note: "'the traffic was heavy' tam cümle (S+V) olduğu için 'Although' seçildi.",
              ),
              GrammarExample(
                en: "Despite the heavy traffic, we arrived at the airport on time.",
                tr: "Yoğun trafiğe rağmen havalimanına zamanında vardık.",
                note: "'the heavy traffic' bir isim öbeği (fiil yok) olduğu için 'Despite' seçildi.",
              ),
            ],
            proTip:
                "İpucu: 'Though' kelimesi konuşma dilinde cümlenin EN SONUNDA tek başına 'ama / yine de' anlamında çok sık kullanılır: 'The exam was hard. I passed it, though.'",
          ),
          GrammarSubTopic(
            id: "b2_5_6",
            title: "Reason, Result & Purpose Linkers",
            subtitle: "Because of, Due to, Owing to, So that, In order to, Therefore",
            readingTime: "4 dk okuma",
            summary:
                "Neden (Reason), Sonuç (Result) ve Amaç (Purpose) bildiren ileri düzey bağlaçlardır. Tıpkı zıtlık bağlaçlarında olduğu gibi cümle alanlar ve isim alanlar olarak ayrılırlar.",
            formula: "Neden (+Cümle): because / since / as / seeing that / now that\nNeden (+İsim): because of / due to / owing to / thanks to\nAmaç (+Cümle): so that / in order that + S + can/could/will/would V1\nAmaç (+Fiil): to / in order (not) to / so as (not) to + V1\nSonuç: Therefore, / Consequently, / As a result, / Thus,",
            keyRules: [
              "'Since', 'As' ve 'Now that' cümle başında '-dığı için / madem ki' anlamında neden bildirir.",
              "'Due to' ve 'Owing to' (-den dolayı) arkalarından İSİM alır; cümle alacaklarsa 'due to the fact that' olurlar.",
              "'So that' ve 'In order that' (...-sın diye / amacıyla) kendilerinden sonra tam cümle ve genellikle **can, could, will, would** gibi bir modal alırlar.",
              "Bir aletin genel kullanım amacını anlatırken 'for + V-ing' kullanılır; ancak kişinin o anki özel amacını anlatırken 'to / in order to + V1' kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "All flights were cancelled due to the dense fog.",
                tr: "Yoğun sisten dolayı tüm uçuşlar iptal edildi.",
                note: "'the dense fog' isim öbeği olduğu için 'due to' kullanıldı.",
              ),
              GrammarExample(
                en: "I took notes during the lecture so that I wouldn't forget the details.",
                tr: "Detayları unutmayayım diye ders sırasında notlar aldım.",
                note: "'so that' sonrasında tam cümle ve 'wouldn't' (modal) geldi.",
              ),
            ],
            proTip:
                "İpucu: Boşluktan sonraki yan cümlede 'can, could, will, would' kip fiillerinden biri varsa ve anlam 'amacıyla / -sın diye' ise doğru bağlaç %95 **so that** veya **in order that** olur.",
          ),
          GrammarSubTopic(
            id: "b2_5_7",
            title: "So ... that & Such ... that",
            subtitle: "O kadar ... ki ... (Derece ve sonuç bağlaçları)",
            readingTime: "3 dk okuma",
            summary:
                "Bir özelliğin şiddetini ve bunun doğurduğu sonucu ('O kadar yorgundu ki uyuyakaldı') anlatır. Aralarındaki tek fark; 'So'nun sadece sıfat/zarf alması, 'Such'ın ise sıfatla birlikte mutlaka bir İSİM (Noun) almasıdır.",
            formula: "So + Adjective / Adverb + that + S + V\nSuch + (a/an) + Adjective + Noun + that + S + V\nMiktar: So + much / many / little / few + Noun + that",
            keyRules: [
              "Arada İSİM YOKSA -> **so** (so cold that, so fast that).",
              "Arada İSİM VARSA -> **such** (such a cold day that, such expensive cars that, such good weather that).",
              "İSTİSNA: Miktar kelimeleri olan **much, many, little, few** yanlarında isim olsa bile 'such' değil, her zaman **SO** alır! ('so many people that', 'so much money that'). Только 'a lot of' kelimesi 'such a lot of' olarak kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "The problem was so complicated that nobody could solve it.",
                tr: "Sorun o kadar karmaşıktı ki kimse çözemedi.",
                note: "'complicated' tek başına bir sıfat olduğu için 'so' aldı.",
              ),
              GrammarExample(
                en: "It was such a complicated problem that nobody could solve it.",
                tr: "O kadar karmaşık bir sorundu ki kimse çözemedi.",
                note: "Sıfatın yanında 'a ... problem' (isim) geldiği için 'such' seçildi.",
              ),
            ],
            proTip:
                "İpucu: Boşluk ile 'that' arasına bakın: İsim görürseniz 'such', isim görmezseniz 'so' işaretleyin. Ama 'much/many/little/few' görürseniz isim olsa bile 'so' seçin!",
          ),
          GrammarSubTopic(
            id: "b2_5_8",
            title: "Correlative Conjunctions (İkili Bağlaçlar)",
            subtitle: "Both...and, Either...or, Neither...nor, Not only...but also",
            readingTime: "4 dk okuma",
            summary:
                "İki öğeyi simetrik olarak birbirine bağlayan ikili bağlaçlardır. Bu yapılarda en çok dikkat edilen kural, cümlenin başında iki özneyi bağladıklarında FİİLİN TEKİL Mİ ÇOĞUL MU olacağıdır (Özne-Yüklem Uyumu).",
            formula: "Both A and B -> Daima ÇOĞUL Fiil\nEither A or B / Neither A nor B / Not only A but also B -> Fiil B'ye (Yakın Özneye) Uyar!",
            keyRules: [
              "Both ... and ... (Hem ... hem de ...): İki şeyi topladığı için özne konumundayken her zaman ÇOĞUL fiil alır.",
              "Either ... or ... (Ya ... ya da ...).",
              "Neither ... nor ... (Ne ... ne de ...): Cümleye olumsuz anlam katar; bu yüzden fiil OLUMLU çekimlenir.",
              "Not only ... but also ... (Sadece ... değil, aynı zamanda ...).",
              "YAKINLIK KURALI: Either..or, Neither..nor ve Not only..but also özne olduğunda, fiil kendisine EN YAKIN olan ikinci özneye (B'ye) göre tekil veya çoğul olur!",
            ],
            examples: [
              GrammarExample(
                en: "Neither the manager nor the employees were aware of the new policy.",
                tr: "Ne müdür ne de çalışanlar yeni politikadan haberdardı.",
                note: "Fiile yakın olan ikinci özne ('the employees') çoğul olduğu için 'were' kullanıldı.",
              ),
              GrammarExample(
                en: "Neither the employees nor the manager was aware of the new policy.",
                tr: "Ne çalışanlar ne de müdür yeni politikadan haberdardı.",
                note: "İkinci özne ('the manager') tekil olduğu için fiil 'was' oldu.",
              ),
            ],
            proTip:
                "İpucu: Bağlaç çiftlerini asla birbiriyle karıştırmayın: 'Neither' her zaman 'nor' ile, 'Either' her zaman 'or' ile, 'Both' her zaman 'and' ile eşleşir ('Neither...or' veya 'Both...as well as' yanlıştır).",
          ),
          GrammarSubTopic(
            id: "b2_5_9",
            title: "The ... the ... Comparatives (Orantılı Karşılaştırma)",
            subtitle: "Ne kadar ... o kadar ... (The more you read, the more you learn)",
            readingTime: "3 dk okuma",
            summary:
                "İki durumun birbirine paralel olarak arttığını veya azaldığını ('Ne kadar ekmek, o kadar köfte') anlatmak için iki cümlenin de başına 'The + Comparative (-er / more / less)' getirilerek kurulan özel simetrik yapıdır.",
            formula: "The + Comparative + S + V, the + Comparative + S + V",
            keyRules: [
              "Her iki cümlenin de en başında mutlaka 'The + Comparative' bulunmak zorundadır.",
              "'To Be' fiili kullanılıyorsa genellikle düşürülebilir: 'The sooner (it is), the better (it is)' (Ne kadar erken, o kadar iyi).",
            ],
            examples: [
              GrammarExample(
                en: "The higher we climbed up the mountain, the colder the weather became.",
                tr: "Dağa ne kadar yükseğe tırmandıysak, hava o kadar soğudu.",
              ),
              GrammarExample(
                en: "The more you practice speaking, the more confident you will feel.",
                tr: "Konuşma pratiğini ne kadar çok yaparsan, kendini o kadar özgüvenli hissedeceksin.",
              ),
            ],
            proTip:
                "İpucu: Normalde Comparative sıfatlar 'the' almaz; ancak bu paralel orantı kalıbında her iki karşılaştırma sıfatının önünde de 'The' bulunması zorunludur.",
          ),
          GrammarSubTopic(
            id: "b2_5_10",
            title: "Dependent Prepositions (Bağımlı Edatlar)",
            subtitle: "Sıfat, fiil ve isimlerin ayrılmaz edat eşleşmeleri (Collocations)",
            readingTime: "4 dk okuma",
            summary:
                "Üst orta seviyede akıcılığı ve sınav başarısını belirleyen en önemli unsurlardan biri, hangi fiilin veya sıfatın hangi edatla (preposition) kalıplaştığını bilmektir. Bu edatlardan sonra bir fiil gelirse her zaman **V-ing** alır.",
            formula: "Adjective / Verb / Noun + Fixed Preposition + Noun / V-ing",
            keyRules: [
              "OF alanlar: afraid of, capable of, aware of, proud of, tired of, fond of, approve of, consist of, accuse of.",
              "ON alanlar: depend on, rely on, insist on, keen on, concentrate on, focus on, congratulate on, based on.",
              "IN alanlar: interested in, succeed in, believe in, result in, participate in, specialize in, increase/decrease in.",
              "TO alanlar (Edat olanlar!): accustomed to, addicted to, allergic to, similar to, married to, object to, lead to, contribute to.",
              "WITH / FOR / FROM: satisfied with,fed up with, deal with | responsible for, famous for, apologize for | prevent from, suffer from, abstain from.",
            ],
            examples: [
              GrammarExample(
                en: "Our team finally succeeded in developing a cross-platform engine.",
                tr: "Ekibimiz nihayet çapraz platformlu bir motor geliştirmeyi başardı.",
                note: "'succeed' fiili 'to V1' almaz; her zaman 'in + V-ing' alır!",
              ),
              GrammarExample(
                en: "She is married to a civil engineer and they are very fond of travelling.",
                tr: "Bir inşaat mühendisiyle evli ve seyahat etmeye çok düşkünler.",
                note: "Türkçede 'biriyle evli' dense de İngilizcede 'married WITH' değil, 'married TO' kullanılır.",
              ),
            ],
            proTip:
                "İpucu: 'Succeed in V-ing' (başarmak) ile 'Manage to V1' (başarmak) eş anlamlıdır ama gramerleri farklıdır. Aynı şekilde 'Prevent/Stop sb FROM V-ing' (engellemek) kalıbındaki 'from' edatını asla unutmayın.",
          ),
        ],
      ),
    ],
  ),

  // ==========================================================================
  // 4. KLASÖR: C1 (İLERİ VE AKADEMİK SEVİYE - FAZ 4 TAM DOLU)
  // ==========================================================================
  GrammarLevelFolder(
    levelCode: "C1",
    title: "C1 İleri & Akademik Seviye",
    subtitle: "Devrik cümleler, vurgu yapıları, dilek kipi ve üst düzey üslup",
    primaryColor: Color(0xFFE11D48),
    secondaryColor: Color(0xFF9F1239),
    topics: [
      GrammarTopic(
        id: "c1_inversion",
        title: "1. Inversion (Devrik Cümle Yapıları)",
        description: "Vurgu ve edebi/akademik etki için soru formunda devrik cümleler",
        icon: Icons.swap_vert_circle_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "c1_1_1",
            title: "Negative Adverbials Inversion",
            subtitle: "Never, Rarely, Seldom, Little, Under no circumstances, On no account",
            readingTime: "4 dk okuma",
            summary:
                "İngilizcede olumsuz veya kısıtlayıcı anlam taşıyan zarflar (Asla, Nadiren, Hiçbir koşulda) vurgu amacıyla cümlenin EN BAŞINA çekildiğinde, cümle düz sırasını kaybeder ve tıpkı bir soru cümlesiymiş gibi **Yardımcı Fiil + Özne + Ana Fiil** (Devrik/Inversion) dizilimine geçer.",
            formula: "Negative Adverbial + Auxiliary (do/does/did/have/had/can/will) + S + Main Verb",
            keyRules: [
              "Sıklık zarfları: Never (before), Rarely, Seldom, Hardly ever, Scarcely ever.",
              "Kısıtlayıcı zarflar: Little (hiç bilmiyordu ki / farkında değildi ki — genellikle 'know, realize, suspect, imagine' ile kullanılır).",
              "Yasak/Kesinlik öbekleri: Under no circumstances, On no account, In no way, At no time, Nowhere.",
              "Cümlede 'have, had, can, will, is' varsa doğrudan öznenin önüne geçer; Present Simple veya Past Simple varsa dışarıdan **do / does / did** yardıma çağrılır!",
            ],
            examples: [
              GrammarExample(
                en: "Normal: I have never seen such a chaotic code. -> Inverted: Never have I seen such a chaotic code.",
                tr: "Hayatımda asla bu kadar kaotik bir kod görmedim.",
                note: "'Never' başa gelince 'I have seen' yapısı 'have I seen' olarak devrildi.",
              ),
              GrammarExample(
                en: "Little did she know that the company was about to go bankrupt.",
                tr: "Şirketin iflas etmek üzere olduğundan haberi bile yoktu (hiç bilmiyordu).",
                note: "'knew' (V2) fiili devrilirken 'did + she + know (V1)' formuna dönüştü.",
              ),
              GrammarExample(
                en: "Under no circumstances should you share your root password.",
                tr: "Hiçbir koşul altında kök şifrenizi paylaşmamalısınız.",
                note: "Cümle kendinden olumsuz olduğu için 'shouldn't' değil, olumlu 'should' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Olumsuz zarflar başa geldiğinde cümle zaten olumsuz olmuştur; bu yüzden yardımcı fiile tekrar 'not' eklenmez ('Never haven't I seen' YANLIŞ -> 'Never have I seen' DOĞRU).",
          ),
          GrammarSubTopic(
            id: "c1_1_2",
            title: "Time Relationship Inversion",
            subtitle: "Hardly / Scarcely / Barely ... when & No sooner ... than",
            readingTime: "4 dk okuma",
            summary:
                "Geçmişte bir olay biter bitmez hemen arkasından ikinci bir olayın patlak verdiğini ('Tam ... yapmıştı ki ... oldu' / '... yapmasıyla ... olması bir oldu') anlatan çok güçlü edebi kalıplardır. İlk olay daha önce gerçekleştiği için kural olarak **Past Perfect (had + S + V3)** ile devrilir.",
            formula: "Hardly / Scarcely / Barely + had + S + V3 + WHEN + S + V2\nNo sooner + had + S + V3 + THAN + S + V2",
            keyRules: [
              "ALTIN EŞLEŞME: **Hardly / Scarcely / Barely** her zaman **WHEN** (veya before) ile; **No sooner** ise içinde '-er' (comparative) olduğu için her zaman **THAN** ile eşleşir!",
              "Birinci kısım 'had + Özne + V3' şeklinde devrilir; bağlaçtan sonraki ikinci kısım ise düz Past Simple (S + V2) olarak kalır.",
            ],
            examples: [
              GrammarExample(
                en: "No sooner had we sat down at the table than the fire alarm went off.",
                tr: "Masaya oturmamızla yangın alarmının çalması bir oldu.",
                note: "No sooner + had we sat (Devrik Past Perfect) ... than + V2.",
              ),
              GrammarExample(
                en: "Hardly had the plane taken off when the engine started making strange noises.",
                tr: "Uçak henüz yeni havalanmıştı ki motor tuhaf sesler çıkarmaya başladı.",
                note: "Hardly + had the plane taken off ... when + V2.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'No sooner' gördüğünüzde devamındaki bağlaç boşluğunda 'when' şıkkını anında eleyip **than** arayın; 'Hardly/Scarcely' gördüğünüzde ise **when** seçin.",
          ),
          GrammarSubTopic(
            id: "c1_1_3",
            title: "Only + Time/Condition Inversion",
            subtitle: "Only after, Only when, Only if, Only by, Not only ... but also",
            readingTime: "4 dk okuma",
            summary:
                "'Only' kelimesi zaman, şart veya yöntem bildiren bir ifadeyle cümle başına geldiğinde devrik yapı oluşturur. Ancak burada çok kritik bir ayrım vardır: Eğer 'Only' yan cümlecik bağlacıyla (when, after, if) birleşmişse ilk cümle DEĞİL, virgülden sonraki **ANA CÜMLE** devrilir!",
            formula: "Tek Kelime/Edat: Only then / Only by V-ing + Aux + S + V\nYan Cümleli: Only when / Only after / Only if + S + V (Düz), Aux + S + V (DEVRİK ANA CÜMLE!)",
            keyRules: [
              "Only then, Only later, Only in this way, Only by working hard gibi yan cümle içermeyen ifadelerden hemen sonra devrik yapı gelir.",
              "DİKKAT: **Only when, Only after, Only if** arkasından tam bir yan cümle aldığında, o yan cümle DÜZ kalır; asıl devrilme ikinci kısımdaki **ana cümlede** gerçekleşir!",
              "**Not only** cümle başına geldiğinde ise hemen kendisinden sonraki ilk cümleyi devirir ('Not only did he lose his keys, but he also...').",
            ],
            examples: [
              GrammarExample(
                en: "Only by investing in renewable energy can we prevent a climate crisis.",
                tr: "Ancak yenilenebilir enerjiye yatırım yaparak iklim krizini önleyebiliriz.",
                note: "'Only by + V-ing' sonrasında ana cümle 'can we prevent' olarak devrildi.",
              ),
              GrammarExample(
                en: "Only when the project failed did the board realize the fatal mistake.",
                tr: "Yönetim kurulu ölümcül hatayı ancak proje başarısız olduğunda fark etti.",
                note: "'Only when the project failed' düz kaldı; ana cümle 'did the board realize' olarak devrildi!",
              ),
              GrammarExample(
                en: "Not only does she speak Japanese fluently, but she also writes kanji.",
                tr: "Japoncayı sadece akıcı konuşmakla kalmıyor, aynı zamanda kanji de yazıyor.",
              ),
            ],
            proTip:
                "İpucu: 'Only when did I arrive...' YANLIŞTIR! Doğrusu: 'Only when I arrived (Düz) did I see (Devrik) the truth.' — Yan cümleyi değil, ana cümleyi devirin.",
          ),
          GrammarSubTopic(
            id: "c1_1_4",
            title: "Not until / Not since Inversion",
            subtitle: "Gecikmeli gerçekleşen eylemlerde ikinci cümlede yapılan devrik yapı",
            readingTime: "3 dk okuma",
            summary:
                "Tıpkı 'Only when' kuralında olduğu gibi, cümle 'Not until' (...-e kadar) veya 'Not since' (...-den beri) ile başladığında ilk yan cümle düz kalır, ikinci kısımdaki **ANA CÜMLE** soru formunda devrilir.",
            formula: "Not until + S + V (Düz) + Aux + S + V (Devrik Ana Cümle)\nNot since + İsim/Cümle + have/has + S + V3 (Devrik)",
            keyRules: [
              "'Not until' yanındaki cümleyi değil, uzaktaki ana cümleyi devirir.",
              "Eş anlamlısı olan 'It wasn't until ... that ...' yapısı ise bir Cleft (Vurgu) cümlesidir ve devrik DEĞİLDİR (Düz cümle alır).",
            ],
            examples: [
              GrammarExample(
                en: "Not until I read the official report did I believe the news.",
                tr: "Resmi raporu okuyana kadar haberlere inanmadım.",
                note: "1. kısım düz ('I read'), 2. kısım devrik ('did I believe').",
              ),
              GrammarExample(
                en: "Not since the 1990s has the company experienced such rapid growth.",
                tr: "Şirket 1990'lardan beri böylesine hızlı bir büyüme yaşamamıştı.",
              ),
            ],
            proTip:
                "İpucu: 'Not until I saw him did I remember' (Devrik) ile 'It wasn't until I saw him THAT I remembered' (Düz) ikilisini karıştırmayın; arada 'that' varsa devrik yapı bozulur.",
          ),
          GrammarSubTopic(
            id: "c1_1_5",
            title: "So + Adj & Such + Be Inversion",
            subtitle: "So devastating was the storm that... / Such was the force that...",
            readingTime: "3 dk okuma",
            summary:
                "B2 seviyesindeki 'So ... that' ve 'Such ... that' yapılarında sıfatı veya 'Such' kelimesini vurgulamak için cümlenin en başına çektiğimizde özne ile yardımcı fiil yer değiştirir.",
            formula: "So + Adjective / Adverb + Aux (be/do/have) + S + that + S + V\nSuch + be (is/was/were) + Noun + that + S + V",
            keyRules: [
              "Cümle 'So + Sıfat' ile başlıyorsa hemen arkasından 'was/is/did' + Özne gelir.",
              "Cümle 'Such' ile başlıyorsa hemen arkasından 'was/were/is' + İsim gelir ('Such a...' kullanılmaz, doğrudan 'Such + be + the noun' olur).",
            ],
            examples: [
              GrammarExample(
                en: "So complicated was the algorithm that even senior engineers struggled.",
                tr: "Algoritma o kadar karmaşıktı ki kıdemli mühendisler bile zorlandı.",
                note: "Normali: 'The algorithm was so complicated that...'",
              ),
              GrammarExample(
                en: "Such was the intensity of the heat that the asphalt began to melt.",
                tr: "Sıcaklığın şiddeti öyle bir boyuttaydı ki asfalt erimeye başladı.",
              ),
            ],
            proTip:
                "İpucu: Cümle başında 'So + Sıfat' gördüğünüzde bunun 'Bu yüzden' anlamındaki 'So' olmadığını, devamındaki 'that' bağlacından ve devrik fiilden anlayabilirsiniz.",
          ),
          GrammarSubTopic(
            id: "c1_1_6",
            title: "Conditional Inversion (If'siz Koşul Devrikleri)",
            subtitle: "Should you need... (Type 1), Were I you... (Type 2), Had I known... (Type 3)",
            readingTime: "4 dk okuma",
            summary:
                "Resmi yazışmalarda ve akademik metinlerde koşul cümlelerindeki **'If'** bağlacı tamamen atılarak yardımcı fiiller (Should, Were, Had) cümlenin en başına çekilir. Anlam 'If' ile birebir aynıdır ancak üslup çok daha üst düzeydir.",
            formula: "Type 1: Should + S + V1 (= If + S + should V1)\nType 2: Were + S + Sıfat/İsim / to V1 (= If + S + were / V2)\nType 3: Had + S + V3 (= If + S + had V3)",
            keyRules: [
              "Type 1 Devriği: 'If you need help' -> **Should you need help** (Resmi e-postalarda çok yaygındır).",
              "Type 2 Devriği: 'If I were rich' -> **Were I rich** | Eylem fiili varsa araya 'to' girer: 'If he won' -> **Were he to win**.",
              "Type 3 Devriği: 'If they had arrived earlier' -> **Had they arrived earlier**.",
              "DİKKAT: Olumsuz devriklerde 'not' asla yardımcı fiile bitişmez ('Hadn't I known' YANLIŞ); özneden SONRA ayrı yazılır: **Had I not known** / **Were it not for**.",
            ],
            examples: [
              GrammarExample(
                en: "Should you require any further information, please do not hesitate to contact us.",
                tr: "Daha fazla bilgiye ihtiyaç duyarsanız, lütfen bizimle iletişime geçmekten çekinmeyin.",
                note: "Type 1 'If'siz devrik yapı (İş İngilizcesinin altın kalıbıdır).",
              ),
              GrammarExample(
                en: "Were the negotiations to fail, both countries would suffer economically.",
                tr: "Müzakereler başarısız olacak olsa, her iki ülke de ekonomik olarak zarar görürdü.",
                note: "Type 2 eylem fiili devriği -> 'Were + S + to V1'.",
              ),
              GrammarExample(
                en: "Had the firewall not blocked the attack, all user data would have been leaked.",
                tr: "Güvenlik duvarı saldırıyı engellememiş olsaydı, tüm kullanıcı verileri sızdırılırdı.",
                note: "Olumsuz Type 3 devriğinde 'not' özneden sonra ('Had the firewall NOT blocked') geldi.",
              ),
            ],
            proTip:
                "İpucu: Başında soru işareti olmayan bir cümle 'Should / Were / Had + Özne' ile başlıyorsa, o cümlenin başında gizli bir **'If'** olduğunu hemen hatırlayın.",
          ),
          GrammarSubTopic(
            id: "c1_1_7",
            title: "Place, Direction & 'Neither/Nor' Inversion",
            subtitle: "On the hill stood a castle / Here comes the bus / Neither do we",
            readingTime: "3 dk okuma",
            summary:
                "Edebi tasvirlerde cümlenin başına bir yer veya yön zarfı (On the hill, In the corner, Out, Up, Here, There) çekildiğinde, cümlenin tamamındaki **Ana Fiil** doğrudan öznenin önüne geçer (Bu yapıda 'do/does/did' kullanılmaz!).",
            formula: "Place/Direction + TAM FİİL (stood/came/went/lies) + İsim Özne!\n(Özne zamirse: Here it comes - Devrilmez!)",
            keyRules: [
              "Yer devriğinde yardımcı fiil değil, ana fiilin kendisi (walked, sat, stood, came, lies) başa geçer: 'In the center of the room stood a giant statue.'",
              "İSTİSNA: Eğer cümlenin öznesi bir isim değil de **ZAMİR (I, he, she, it, they)** ise cümle DEVRİLMEZ! ('Here comes the train' vs. 'Here it comes').",
              "Olumsuz bir cümleye katılan 'Neither / Nor / No more' bağlaçlarından sonra ise standart yardımcı fiil devriği yapılır.",
            ],
            examples: [
              GrammarExample(
                en: "At the top of the mountain stood an ancient monastery.",
                tr: "Dağın zirvesinde antik bir manastır duruyordu.",
                note: "'did stand' DEĞİL! Yer zarfı devriklerinde doğrudan 'stood' öznenin önüne geçti.",
              ),
              GrammarExample(
                en: "The company did not make a profit this quarter, nor did it expand its market.",
                tr: "Şirket bu çeyrekte kâr etmedi, pazarını da genişletmedi.",
              ),
            ],
            proTip:
                "İpucu: 'Here comes the bus!' (Özne isim -> devrik) ancak 'Here it comes!' (Özne zamir -> düz) ayrımı konuşma dilinde çok sık kullanılır.",
          ),
        ],
      ),
      GrammarTopic(
        id: "c1_cleft_emphasis",
        title: "2. Cleft Sentences & Emphasis (Vurgu Yapıları)",
        description: "Cümledeki belirli bir öğeyi odak noktası haline getirme teknikleri",
        icon: Icons.center_focus_strong_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "c1_2_1",
            title: "It-Cleft Sentences (Bölünmüş Vurgu Cümleleri)",
            subtitle: "It is/was + Vurgulanan Öğe + that/who + Geri Kalan Cümle",
            readingTime: "4 dk okuma",
            summary:
                "Normal bir cümledeki tek bir öğeyi (özneyi, nesneyi, zamanı veya yeri) spot ışığı altına alıp 'Bunu yapan başkası değil, bizzat X idi!' şeklinde vurgulamak için cümleyi ikiye bölme (cleft) tekniğidir.",
            formula: "It + is / was + [VURGULANAN ÖĞE] + that / who + Cümlenin Kalanı",
            keyRules: [
              "Ana cümlenin zamanı şimdiki/gelecek ise **It is**, geçmiş ise **It was** ile başlanır.",
              "Vurgulanan öğe insan ise bağlaç olarak **who** veya **that**; cansız, zaman veya yer ise **that** kullanılır ('when' veya 'where' yerine 'that' tercih edilir).",
              "Vurgulanan öğe çoğul olsa bile ('the managers'), cümle her zaman tekil **It is / It was** ile başlar!",
            ],
            examples: [
              GrammarExample(
                en: "Normal: Mike fixed the server yesterday. -> Özne Vurgusu: It was Mike who fixed the server yesterday.",
                tr: "Dün sunucuyu tamir eden kişi (başkası değil) Mike'tı.",
              ),
              GrammarExample(
                en: "Zaman Vurgusu: It was yesterday that Mike fixed the server.",
                tr: "Mike'ın sunucuyu tamir ettiği zaman dün idi.",
              ),
              GrammarExample(
                en: "It was because of the storm that the match was postponed.",
                tr: "Maçın ertelenmesi fırtına yüzündendi.",
                note: "Neden zarfı ('because of the storm') odak noktasına alındı.",
              ),
            ],
            proTip:
                "İpucu: 'It was I who...' yerine modern İngilizcede 'It was me who...' da kullanılır; ancak akademik sınavlarda özne vurgulanıyorsa 'who' sonrasında fiilin özneye uyumuna dikkat edin: 'It is I who AM responsible.'",
          ),
          GrammarSubTopic(
            id: "c1_2_2",
            title: "Wh-Cleft (Pseudo-Cleft) Sentences",
            subtitle: "What + S + V + is/was + Vurgulanan Öğe / (to) V1",
            readingTime: "4 dk okuma",
            summary:
                "Dinleyicide merak uyandırmak için cümleye **'What...'** ('İhtiyacım olan şey...', 'Onun yaptığı şey...') ile başlayıp, asıl önemli bilgiyi 'is/was' sonrasında cümlenin sonuna bırakma tekniğidir.",
            formula: "Nesne Vurgusu: What + S + V + is/was + Noun / Clause\nEylem Vurgusu: What + S + do/does/did + is/was + (to) V1",
            keyRules: [
              "'What...' ile başlayan özne öbeği her zaman TEKİL kabul edilir ve **is / was** alır.",
              "Eğer bir EYLEMİ vurguluyorsak ('Onun yaptığı şey kaçmaktı'), sol tarafta **do/does/did** kullanılır, sağ tarafta ise fiil **V1** veya **to V1** olur.",
              "Eğer sol tarafta 'what we are doing' (Continuous) varsa, sağ taraftaki fiil de **V-ing** olur!",
            ],
            examples: [
              GrammarExample(
                en: "What our startup really needs right now is angel investment.",
                tr: "Girişimimizin şu anda gerçekten ihtiyaç duyduğu şey melek yatırımdır.",
              ),
              GrammarExample(
                en: "What the hacker did was (to) bypass the two-factor authentication.",
                tr: "Bilgisayar korsanının yaptığı şey iki faktörlü doğrulamayı aşmaktı.",
                note: "'What ... did was' sonrasında 'to' parantez içinde opsiyoneldir; yalın fiil ('bypass') çok yaygındır.",
              ),
            ],
            proTip:
                "İpucu: İnsanları vurgularken 'What' kullanılamaz! İnsanlar için 'The person who...', yerler için 'The place where...', zaman için 'The day when...' kullanılır.",
          ),
          GrammarSubTopic(
            id: "c1_2_3",
            title: "All-Cleft & Inferential Clefts",
            subtitle: "All I want is..., The reason why..., The last thing I need is...",
            readingTime: "3 dk okuma",
            summary:
                "'What' yerine 'All' (Tek / Bütün ... şey) veya 'The thing / The only thing / The last thing / The reason why' ifadeleriyle kurulan güçlü odaklama cümleleridir.",
            formula: "All + (that) + S + V + is/was + (to) V1 / Noun\nThe reason why + S + V + is/was + that + S + V",
            keyRules: [
              "'All I did was...' kalıbı yapılan işin ne kadar basit veya az olduğunu vurgular ('Tek yaptığım şey düğmeye basmaktı').",
              "ALTIN KURAL: 'The reason why... is...' kalıbının devamında 'because' KULLANILMAZ; **that** kullanılır! ('The reason why I'm late is THAT I missed the bus').",
            ],
            examples: [
              GrammarExample(
                en: "All I want for my birthday is a quiet weekend away from the city.",
                tr: "Doğum günüm için tek istediğim şey şehirden uzakta sakin bir hafta sonu.",
              ),
              GrammarExample(
                en: "The main reason why the project failed was that the budget was insufficient.",
                tr: "Projenin başarısız olmasının ana nedeni bütçenin yetersiz olmasıydı.",
                note: "'The reason ... was because' tekrara düştüğü için akademik dilde 'was THAT' zorunludur.",
              ),
            ],
            proTip:
                "İpucu: 'All' kelimesi 'Her şey / Tek şey' anlamında Cleft cümle kurduğunda ('All that glitters is not gold'), çoğul değil TEKİL fiil (is/was) alır.",
          ),
          GrammarSubTopic(
            id: "c1_2_4",
            title: "Emphatic Do / Does / Did",
            subtitle: "Olumlu cümlelerde duyguyu ve zıtlığı güçlendirmek için yardımcı fiil kullanımı",
            readingTime: "3 dk okuma",
            summary:
                "Normalde Present Simple ve Past Simple OLUMLU cümlelerde 'do, does, did' kullanılmaz. Ancak bir iddiayı çürütmek, karşı tarafı ikna etmek veya duyguyu vurgulamak ('Gerçekten de / Kesinlikle öyle yaptım!') istediğimizde, olumlu cümlede fiilin önüne **do / does / did + V1** getiririz.",
            formula: "Present Olumlu Vurgu: S + do / does + V1 (Yalın!)\nPast Olumlu Vurgu: S + did + V1 (Yalın!)\nEmir Vurgusu: Do + V1! (Do sit down!)",
            keyRules: [
              "'Does' veya 'Did' cümleye girdiği an ana fiildeki '-s' veya '-ed (V2)' eki düşer, fiil YALIN (V1) hale döner.",
              "Emir cümlelerinin başına gelen 'Do' ('Do be quiet!', 'Do come in!'), kibar bir ısrar veya güçlü bir rica anlamı katar.",
            ],
            examples: [
              GrammarExample(
                en: "You think I don't care, but I do care about your future!",
                tr: "Umursamadığımı sanıyorsun ama geleceğini gerçekten umursuyorum!",
              ),
              GrammarExample(
                en: "She didn't win the first prize, but she did finish in the top three.",
                tr: "Birincilik ödülünü kazanamadı ama gerçekten de ilk üçte bitirdi.",
                note: "Olumlu cümlede 'finished' yerine vurgu için 'did finish' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: Akademik metinlerde 'While the study has limitations, it DOES provide valuable insights' (değerli içgörüler sağlamaktadır) şeklinde zıtlık bağlaçlarıyla kullanımı çok popülerdir.",
          ),
          GrammarSubTopic(
            id: "c1_2_5",
            title: "Fronting & Preparatory Object 'It'",
            subtitle: "Öne çekme ve 'find it hard to / owe it to sb to / take it for granted'",
            readingTime: "4 dk okuma",
            summary:
                "**Fronting**, cümlenin sonundaki bir sıfatı veya tümleci vurgu için en başa çekmektir. **Preparatory Object 'It'** ise, fiilden hemen sonra 'to V1' veya 'that cümlesi' gelemeyen özel fiillerde araya sahte bir **'it'** nesnesi koyma zorunluluğudur.",
            formula: "Preparatory 'It': find / think / make / consider + IT + Adj/Noun + to V1 / that...\nIdiomatic 'It': owe it to sb to V1 | take it for granted that | leave it to sb to V1",
            keyRules: [
              "find, think, believe, consider, make fiillerinden sonra 'sıfat + to V1' gelecekse araya mutlaka **it** konur: 'I find IT difficult to sleep' ('I find difficult to sleep' YANLIŞTIR!).",
              "have, love, hate, appreciate, take fiilleri kendilerinden sonra 'when/if/that' cümlesi alırken araya **it** ister: 'I hate IT when you lie', 'I would appreciate IT if you replied'.",
              "take it for granted that... (çantada keklik görmek / doğal saymak), owe it to someone to... (birine ... yapmayı borçlu olmak).",
            ],
            examples: [
              GrammarExample(
                en: "High-speed internet has made it possible for engineers to work remotely.",
                tr: "Yüksek hızlı internet, mühendislerin uzaktan çalışmasını mümkün kıldı.",
                note: "'made possible' değil -> 'made IT possible ... to work'.",
              ),
              GrammarExample(
                en: "I would really appreciate it if you could review my pull request today.",
                tr: "Çekme isteğimi (kodumu) bugün inceleyebilirseniz gerçekten çok memnun olurum.",
                note: "'appreciate if' YANLIŞ -> 'appreciate IT if' DOĞRU.",
              ),
            ],
            proTip:
                "İpucu: Sınavlarda 'make, find, consider, think' fiilleriyle 'possible, easy, hard, clear, a rule' sıfat/isimleri arasında boşluk varsa, arkadaki 'to V1 / that' yapısını tutacak olan **it** zamirini seçin.",
          ),
        ],
      ),
      GrammarTopic(
        id: "c1_subjunctive_unreal",
        title: "3. The Subjunctive & Advanced Conditionals",
        description: "Resmi dilek kipi, diplomatik dil ve üst düzey koşul kalıpları",
        icon: Icons.gavel_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "c1_3_1",
            title: "The Mandative Subjunctive (Resmi Dilek/Gereklilik Kipi)",
            subtitle: "insist, demand, suggest, vital, essential + that + Özne + YALIN FİİL (V1 / be)",
            readingTime: "4 dk okuma",
            summary:
                "C1 seviyesinin en ayırt edici gramer kuralıdır. Öneri, talep, ısrar veya hayati önem bildiren belirli fiil ve sıfatlardan sonra gelen **'that'** cümleciğinin içindeki fiil; özne tekil (he/she/it) veya cümle geçmiş zaman olsa bile hiçbir ek (-s, -ed, am/is/are) ALMAZ, tamamen **yalın (V1 / be)** kullanılır!",
            formula: "Suggest / Insist / Demand / It is vital + THAT + S + (should) + V1 / BE\nOlumsuz: ... THAT + S + NOT + V1 / BE (don't/doesn't YOK!)",
            keyRules: [
              "Tetikleyici Fiiller: suggest, recommend, insist, demand, request, propose, urge, ask, order, command.",
              "Tetikleyici Sıfatlar (It is ... that): essential, vital, imperative, crucial, important, necessary, urgent, advisable.",
              "Bu kelimelerden sonraki 'that' cümlesinde He/She/It öznesi olsa bile fiil **-s ALMAZ**; 'To Be' fiili ise tüm öznelerle **BE** olarak kalır (veya alternatif olarak 'should + V1' kullanılır).",
              "Olumsuz yaparken 'don't / doesn't / didn't' KULLANILMAZ; doğrudan **not + V1** konur!",
            ],
            examples: [
              GrammarExample(
                en: "The doctor insisted that the patient stay in hospital for another week.",
                tr: "Doktor, hastanın bir hafta daha hastanede kalmasında ısrar etti.",
                note: "Cümle geçmiş ('insisted') ve özne tekil ('the patient') olmasına rağmen fiil 'stayed' veya 'stays' DEĞİL, yalın **stay** oldu!",
              ),
              GrammarExample(
                en: "It is vital that every employee be informed about the security breach.",
                tr: "Her çalışanın güvenlik ihlali hakkında bilgilendirilmesi hayati önem taşımaktadır.",
                note: "'is informed' yerine pasif Subjunctive olan **be informed** kullanıldı.",
              ),
              GrammarExample(
                en: "The lawyer recommended that she not sign the contract immediately.",
                tr: "Avukat, onun sözleşmeyi hemen imzalamamasını tavsiye etti.",
                note: "Olumsuz Subjunctive -> 'didn't sign' değil, **not sign**.",
              ),
            ],
            proTip:
                "İpucu: Sınavda 'insisted / suggested / essential / vital + that + he...' kalıbından sonra boşluk varsa, gramer hatası gibi görünse bile tereddüt etmeden yalın **V1**, **be** veya **not V1** (ya da **should V1**) şıkkını işaretleyin!",
          ),
          GrammarSubTopic(
            id: "c1_3_2",
            title: "Fixed Subjunctive & 'Lest'",
            subtitle: "Be that as it may, Come what may, Suffice it to say, Lest + S + (should) V1",
            readingTime: "3 dk okuma",
            summary:
                "Eski İngilizceden günümüz akademik ve edebi diline miras kalmış kalıplaşmış dilek kipi ifadeleri ile '... korkusuyla / olmasın diye' anlamına gelen **Lest** bağlacıdır.",
            formula: "Lest + S + (should) + V1 / be (... olmasın diye / korkusuyla)",
            keyRules: [
              "**Lest** bağlacı kendi içinde olumsuz amaç ('for fear that / in order that ... not') barındırır ve devamında Subjunctive (**yalın V1** veya **should V1**) alır.",
              "**Be that as it may**: 'Her ne kadar öyle olsa da / Öyle olsa bile' (= Nevertheless).",
              "**Come what may**: 'Ne olursa olsun' (= Whatever happens).",
              "**Suffice it to say (that)...**: 'Şunu söylemek yeterli olur ki...'",
              "**Far be it from me to...**: '... yapmak bana düşmez ama / haddime değil ama...'",
            ],
            examples: [
              GrammarExample(
                en: "He spoke in a whisper lest anyone overhear his plans.",
                tr: "Biri planlarını duyar korkusuyla (duymasın diye) fısıltıyla konuştu.",
                note: "'lest' sonrasında 'anyone' tekil olmasına rağmen yalın 'overhear' (veya 'should overhear') kullanıldı.",
              ),
              GrammarExample(
                en: "The project is expensive; be that as it may, we must complete it.",
                tr: "Proje pahalı; her ne kadar öyle olsa da onu tamamlamalıyız.",
              ),
            ],
            proTip:
                "İpucu: 'Lest' kelimesini gördüğünüzde devamında asla 'not' kullanmayın (çünkü kendisi olumsuzdur) ve şıklarda **should + V1** veya **yalın V1** arayın.",
          ),
          GrammarSubTopic(
            id: "c1_3_3",
            title: "But for / If it weren't for / Had it not been for",
            subtitle: "... olmasa / ... olmasaydı (İsim öbeği alan ileri düzey koşullar)",
            readingTime: "4 dk okuma",
            summary:
                "'Senin yardımın olmasaydı başaramazdım' gibi bir varlığın veya olayın yokluğunu şart koşan ('Without') yapılardır. Arkalarından tam cümle değil, doğrudan bir **İsim Öbeği (Noun Phrase / V-ing)** alırlar.",
            formula: "Type 2 (Şu An): If it weren't for / Were it not for / But for + Noun, S + would V1\nType 3 (Geçmiş): If it hadn't been for / Had it not been for / But for + Noun, S + would have V3",
            keyRules: [
              "**But for + Noun** jokerdir; hem Type 2 (would V1) hem de Type 3 (would have V3) ile kullanılabilir.",
              "**If it weren't for** (Devriği: **Were it not for**) sadece Type 2 (şu anki durum) içindir.",
              "**If it hadn't been for** (Devriği: **Had it not been for**) sadece Type 3 (geçmişteki olay) içindir.",
            ],
            examples: [
              GrammarExample(
                en: "Had it not been for the goalkeeper's brilliant save, we would have lost the match.",
                tr: "Kalecinin muhteşem kurtarışı olmasaydı maçı kaybederdik.",
                note: "Geçmiş olay (would have lost) -> 'Had it not been for + Noun'.",
              ),
              GrammarExample(
                en: "But for your constant support, I couldn't handle this stressful job.",
                tr: "Senin sürekli desteğin olmasa bu stresli işin altından kalkamazdım (Şu an).",
              ),
            ],
            proTip:
                "İpucu: Boşluktan sonra tam bir cümle (S+V) değil de sadece bir İSİM ('the rain', 'his help', 'seatbelts') varsa ve ana cümlede 'would / would have V3' duruyorsa doğru cevap bu kalıplardan biridir.",
          ),
          GrammarSubTopic(
            id: "c1_3_4",
            title: "If so / If not / If anything / Happen to",
            subtitle: "Kısaltılmış (Elliptical) şartlar ve nezaket/düşük ihtimal kalıpları",
            readingTime: "3 dk okuma",
            summary:
                "Önceki cümleyi tekrar etmemek için kullanılan kısaltılmış şart ifadeleri ve şart cümlesine 'tesadüfen / şans eseri' anlamı katan yapılardır.",
            formula: "Olumlu Kısa Şart: If so, ... | Olumsuz Kısa Şart: If not, ...\nAksine / Bilakis: If anything, ...\nDüşük İhtimal: If + S + happen to V1 / should happen to V1",
            keyRules: [
              "**If so**: 'Eğer öyleyse' (Önceki cümledeki durumu onaylar).",
              "**If not**: 'Eğer öyle değilse / Aksi takdirde' (= Otherwise).",
              "**If anything**: 'Bilakis / Tam aksine' (Önceki olumsuz görüşü düzeltip tersini vurgularken kullanılır).",
              "**If + S + happen to V1**: 'Şans eseri / olur da ... yaparsan' diyerek ihtimali küçültür ve ricayı kibarlaştırır.",
            ],
            examples: [
              GrammarExample(
                en: "Are you looking for a remote software job? If so, send us your CV.",
                tr: "Uzaktan bir yazılım işi mi arıyorsunuz? Eğer öyleyse CV'nizi bize gönderin.",
              ),
              GrammarExample(
                en: "The new update didn't make the app faster; if anything, it made it slower.",
                tr: "Yeni güncelleme uygulamayı hızlandırmadı; bilakis (tam aksine) daha da yavaşlattı.",
              ),
            ],
            proTip:
                "İpucu: 'If + Adjective' (If necessary = gerekirse, If possible = mümkünse, If in doubt = şüpheniz varsa) yapılarında aradaki 'it is / you are' kısmı yutulmuştur.",
          ),
          GrammarSubTopic(
            id: "c1_3_5",
            title: "Whatever, Whenever, Whoever, However + Adj",
            subtitle: "No matter how hard you try -> However hard you try",
            readingTime: "3 dk okuma",
            summary:
                "'Her ne, her kim, her ne zaman, ne kadar ... olursa olsun' anlamında koşulsuz taviz (concession) bildiren yapılardır. Özellikle **However + Sıfat/Zarf** dizilimi sınavlarda çok sık test edilir.",
            formula: "However + Adjective/Adverb + S + V (= No matter how + Adj/Adv + S + V)\nWhatever (+ Noun) + S + V (= No matter what...)",
            keyRules: [
              "**However** kelimesi 'Ne kadar ... olursa olsun' anlamında kullanıldığında hemen arkasına mutlaka bir **Sıfat veya Zarf** çeker! ('However rich he is', 'However fast you run').",
              "Eğer boşluktan sonra sıfat değil de bir **İsim (Noun)** veya doğrudan Özne+Fiil geliyorsa 'However' DEĞİL, **Whatever** seçilir ('Whatever reasons you have').",
            ],
            examples: [
              GrammarExample(
                en: "However difficult the algorithm seems, we can optimize it.",
                tr: "Algoritma ne kadar zor görünürse görünsün, onu optimize edebiliriz.",
                note: "However + difficult (sıfat) + S + V (= No matter how difficult).",
              ),
              GrammarExample(
                en: "Whatever decision you make, the team will support you.",
                tr: "Hangi kararı alırsan al, ekip seni destekleyecektir.",
                note: "Boşluktan sonra 'decision' (isim) geldiği için 'Whatever' kullanıldı.",
              ),
            ],
            proTip:
                "İpucu: 'However' sonrasında virgül varsa 'Ancak/Fakat' demektir. Virgül yoksa ve yanında bir sıfat/zarf varsa 'Ne kadar ... olursa olsun' (= No matter how) demektir.",
          ),
        ],
      ),
      GrammarTopic(
        id: "c1_advanced_participles",
        title: "4. Absolute Constructions & Complex Clauses",
        description: "Farklı özneli ulaçlar ve edatlı karmaşık sıfat cümlecikleri",
        icon: Icons.hub_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "c1_4_1",
            title: "Perfect Participles (Zaman Öncelikli Kısaltmalar)",
            subtitle: "Having V3 (Aktif) & Having been V3 (Pasif) ile önce biten eylemi kısaltma",
            readingTime: "4 dk okuma",
            summary:
                "B2'de gördüğümüz 'V-ing' kısaltması aynı anda olan eylemler içindi. Eğer birinci eylem tamamen BİTTİKTEN SONRA ikinci eyleme geçilmişse (arada belirgin bir zaman farkı varsa veya 1. cümle Past Perfect ise), kısaltma **Having + V3** (pasifse **Having been + V3**) ile yapılır.",
            formula: "Aktif Öncelik: Having + V3 ..., S + V\nPasif Öncelik: Having been + V3 (veya sadece V3) ..., S + V",
            keyRules: [
              "'After he had finished his master's degree, he moved abroad' -> **Having finished** his master's degree, he moved abroad.",
              "Eğer özne birinci eyleme maruz kalmışsa (pasifse) ve öncelik vurgulanıyorsa **Having been + V3** kullanılır.",
            ],
            examples: [
              GrammarExample(
                en: "Having backed up all the database files, the admin restarted the server.",
                tr: "Tüm veritabanı dosyalarını yedekledikten sonra (yedeklemiş olarak), yönetici sunucuyu yeniden başlattı.",
                note: "Önce yedekleme tamamen bitti, sonra yeniden başlatma yapıldı -> Having + V3.",
              ),
              GrammarExample(
                en: "Having been warned about the storm, the sailors stayed in the harbor.",
                tr: "Fırtına hakkında önceden uyarılmış olan denizciler limanda kaldılar.",
                note: "Denizciler uyarıldı (pasif + öncelik) -> Having been warned.",
              ),
            ],
            proTip:
                "İpucu: Bir kısaltma sorusunda eylemler arasında 'önce o bitti, sonra bu oldu' sırası varsa veya 'already, for years, three times' gibi bitmişlik/süreç ipuçları varsa **Having V3 / Having been V3** seçin.",
          ),
          GrammarSubTopic(
            id: "c1_4_2",
            title: "Absolute Participle Clauses (Farklı Özneli Kısaltmalar)",
            subtitle: "Weather permitting..., All things considered..., His hands shaking...",
            readingTime: "4 dk okuma",
            summary:
                "Normalde kısaltmalarda iki cümlenin öznesi aynı olmak zorundadır. Ancak C1 seviyesindeki **Absolute Construction** yapısında iki cümlenin özneleri FARKLIDIR; bu yüzden kısaltılan ilk cümlenin öznesi atılmaz, fiilimsinin (V-ing / V3) hemen önünde bırakılır!",
            formula: "(With) + Özne 1 + V-ing / V3, Özne 2 + Fiil",
            keyRules: [
              "'Because the weather was fine, we went out' -> Özneler farklı (the weather vs. we). Kısaltması: **The weather being fine, we went out.**",
              "**Weather permitting** (Hava izin verirse), **Time permitting** (Zaman kalırsa), **God willing** (Allah izin verirse) kalıplaşmış aktif yapılardır.",
              "**All things considered** (Her şey hesaba katıldığında), **That being said** (Bununla birlikte) kalıplaşmış pasif/durum yapılarıdır.",
            ],
            examples: [
              GrammarExample(
                en: "The outdoor concert will be held tomorrow night, weather permitting.",
                tr: "Hava koşulları elverirse (izin verirse), açık hava konseri yarın gece yapılacak.",
              ),
              GrammarExample(
                en: "With prices rising so rapidly, many families are struggling to save money.",
                tr: "Fiyatlar bu kadar hızlı yükselirken, birçok aile para biriktirmekte zorlanıyor.",
                note: "With + Özne 1 (prices) + V-ing (rising), Özne 2 (many families)...",
              ),
            ],
            proTip:
                "İpucu: Virgülden önceki kısaltmanın başında 'The weather, Nobody, All flights, With + İsim' gibi kendi öznesi duruyorsa, o öznenin aktif mi (V-ing) pasif mi (V3) olduğuna bakarak fiilimsiyi seçin.",
          ),
          GrammarSubTopic(
            id: "c1_4_3",
            title: "Complex Prepositions in Relative Clauses",
            subtitle: "of which, to whom, in which, most of whom, neither of which, whereby",
            readingTime: "4 dk okuma",
            summary:
                "Resmi ve akademik İngilizcede sıfat cümleciğinin ait olduğu edat (in, on, of, to, with, without) cümlenin sonunda bırakılmaz; bağlacın (which / whom) hemen ÖNÜNE çekilir. Ayrıca bir grubun bir kısmını anlatırken 'some of whom, both of which' gibi nicelik yapıları kullanılır.",
            formula: "Preposition + whom (İnsan) / which (Cansız) [THAT veya WHO YASAK!]\nQuantifier (some/most/both/neither/none) + of + whom / which",
            keyRules: [
              "ALTIN KURAL: Bir edatın (in, of, to, for, with) hemen arkasından ASLA **that** veya **who** gelemez! İnsanlar için sadece **whom**, cansızlar için sadece **which** gelir.",
              "'in which / at which / on which' yapıları yer ve zaman nitelerken **where** veya **when** yerine kullanılır.",
              "**Whereby** (... yoluyla / vasıtasıyla): 'by which / through which' anlamına gelir ve genellikle 'system, method, process, agreement, arrangement' kelimelerini niteler.",
            ],
            examples: [
              GrammarExample(
                en: "She has three brothers, all of whom are software developers.",
                tr: "Üç erkek kardeşi var ki onların hepsi yazılım geliştiricisidir.",
                note: "Virgül olduğu ve ikinci bir bağlaç olmadığı için 'all of them' DEĞİL, cümle bağlayan **all of whom** kullanıldı!",
              ),
              GrammarExample(
                en: "The company introduced a new system whereby employees can work four days a week.",
                tr: "Şirket, çalışanların haftada dört gün çalışabileceği yeni bir sistem (yöntem) tanıttı.",
                note: "system + whereby (= by which).",
              ),
            ],
            proTip:
                "İpucu: Sınavların en sevdiği tuzak: İki cümle arasında sadece VİRGÜL (,) varsa ve 'and' bağlacı YOKSA, 'most of them / both of them' şıklarını kesinlikle eleyin; iki cümleyi bağlamak için **most of whom / both of which** zorunludur!",
          ),
          GrammarSubTopic(
            id: "c1_4_4",
            title: "Concessive Clauses with 'As' & 'Though'",
            subtitle: "Tired as he was..., Much as I respect him..., Try as he might...",
            readingTime: "3 dk okuma",
            summary:
                "'Although' (-e rağmen) anlamını çok daha edebi bir vurguyla vermek için sıfatın, zarfın veya fiilin cümlenin EN BAŞINA çekilip hemen arkasına **as** veya **though** getirilmesiyle kurulan devrik zıtlık yapısıdır.",
            formula: "Adjective / Adverb / Verb + AS (veya THOUGH) + S + Aux/Verb\nMuch as + S + V (Ne kadar ... etsem de)",
            keyRules: [
              "Normali: 'Although he was tired' -> İleri Yapı: **Tired as he was** (veya **Tired though he was**). (DİKKAT: 'Although' bu yapıda ortada kullanılamaz!).",
              "Fiil başta ise: 'Although he tried hard' -> **Try as he might** (Ne kadar çabalasa da).",
              "**Much as** cümle başında kullanıldığında 'Although ... very much' demektir: 'Much as I would like to help...' (Ne kadar yardım etmek istesem de...).",
            ],
            examples: [
              GrammarExample(
                en: "Exhausted as she was, she continued debugging the code until dawn.",
                tr: "Çok bitkin olmasına rağmen şafağa kadar kodun hatalarını ayıklamaya devam etti.",
                note: "Sıfat ('Exhausted') başa çekildi ve arkasına 'as + S + V' geldi.",
              ),
              GrammarExample(
                en: "Much as I admire his technical skills, I find it hard to work with him.",
                tr: "Teknik becerilerine ne kadar hayran olsam da onunla çalışmayı zor buluyorum.",
              ),
            ],
            proTip:
                "İpucu: Bir cümle doğrudan bir sıfatla ('Rich ____ he is', 'Hard ____ it seems') başlıyor ve zıtlık anlatıyorsa, boşluğa 'although' değil **as** veya **though** gelir.",
          ),
        ],
      ),
      GrammarTopic(
        id: "c1_academic_style",
        title: "5. Nominalisation, Hedging & Discourse Markers",
        description: "IELTS/TOEFL ve akademik makalelerde kullanılan üst düzey üslup",
        icon: Icons.school_rounded,
        subTopics: [
          GrammarSubTopic(
            id: "c1_5_1",
            title: "Nominalisation (Akademik İsimleştirme)",
            subtitle: "Fiil ve sıfat odaklı cümleleri yoğun akademik isim öbeklerine dönüştürme",
            readingTime: "3 dk okuma",
            summary:
                "Günlük konuşma dilinde insanlar ve fiiller (eylemler) ön plandadır. Akademik makalelerde, raporlarda ve C1 yazılarında ise eylemler isimleştirilerek (Nominalisation) daha nesnel, resmi ve bilgi yoğunluğu yüksek cümleler kurulur.",
            formula: "Spoken (Fiil Odaklı): People protested because taxes increased.\nAcademic (İsim Odaklı): The increase in taxes led to widespread protests.",
            keyRules: [
              "Fiiller isim haline getirilir: analyze -> analysis, fail -> failure, grow -> growth, implement -> implementation.",
              "Zarf + Fiil yerine **Sıfat + İsim** kullanılır: 'changed dramatically' -> 'a dramatic change'.",
              "Bağlaçlar yerine sonuç fiilleri tercih edilir: 'lead to, result in, give rise to, stem from, account for'.",
            ],
            examples: [
              GrammarExample(
                en: "Spoken: The company decided to close the factory, and this made workers angry. -> C1 Academic: The company's decision to close the factory provoked considerable anger among workers.",
                tr: "Şirketin fabrikayı kapatma kararı işçiler arasında büyük öfkeye yol açtı.",
              ),
              GrammarExample(
                en: "The rapid expansion of cloud computing has transformed data storage.",
                tr: "Bulut bilişimin hızlı genişlemesi veri depolamayı dönüştürdü.",
              ),
            ],
            proTip:
                "İpucu: IELTS Writing veya akademik sunumlarda 'I think / We did' gibi kişisel özneler yerine, eylemi isimleştirip ('The implementation of the algorithm...') cümlenin öznesi yapmak puanınızı doğrudan C1 bandına taşır.",
          ),
          GrammarSubTopic(
            id: "c1_5_2",
            title: "Ellipsis & Substitution (Eksilti ve Yerine Koyma)",
            subtitle: "Kelime tekrarından kaçınma: do so, if so, one/ones, think so / hope not",
            readingTime: "3 dk okuma",
            summary:
                "Üst düzey İngilizcede aynı fiili, ismi veya cümleyi ikinci kez tekrar etmek anlatım bozukluğu (redundancy) sayılır. Bunun yerine kelimeler yutulur (Ellipsis) veya yerlerine **do so, one, ones, so, not** gibi vekil kelimeler (Substitution) konur.",
            formula: "Fiil Öbeği Yerine: do so / doing so / done so\nCümle Yerine: I think so / I suppose so / I hope not / I'm afraid not\nTo V1 Kısaltması: I'd love to (go) / I don't want to (stay)",
            keyRules: [
              "**Do so**: Daha önce bahsedilen 'fiil + nesne' öbeğinin tamamını karşılar ('He promised to help, and he did so').",
              "**So / Not ile Kısa Cevaplar**: believe, expect, hope, imagine, suppose, think, be afraid kelimeleriyle olumluda 'so', olumsuzda 'not' kullanılır.",
              "DİKKAT: **Hope** ve **Be afraid** kelimelerinin olumsuzu 'I don't hope so' DEĞİLDİR; her zaman **I hope not** ve **I'm afraid not** şeklindedir!",
            ],
            examples: [
              GrammarExample(
                en: "Users can opt out of data tracking at any time, and those who do so will not lose access.",
                tr: "Kullanıcılar istedikleri zaman veri takibinden çıkabilirler ve bunu yapanlar erişimlerini kaybetmezler.",
                note: "'do so' ifadesi 'opt out of data tracking' öbeğinin tekrarı yerine kullanıldı.",
              ),
              GrammarExample(
                en: "A: 'Will the server maintenance take long?' — B: 'I hope not, but I'm afraid so.'",
                tr: "A: 'Sunucu bakımı uzun sürecek mi?' — B: 'Umarım sürmez ama korkarım ki öyle (sürecek).'",
              ),
            ],
            proTip:
                "İpucu: Sayılamayan isimlerin veya soyut kavramların yerine asla 'one / ones' kullanılmaz. Sayılabilen tekil için 'one', çoğul için 'ones' kullanılır.",
          ),
          GrammarSubTopic(
            id: "c1_5_3",
            title: "Hedging & Distancing (Akademik İhtiyat Dili)",
            subtitle: "It appears that, tends to, arguably, allegedly, seemingly, purportedly",
            readingTime: "3 dk okuma",
            summary:
                "Bilimsel ve akademik metinlerde '%100 böyledir' gibi aşırı kesin ve saldırgan genellemelerden kaçınılır. Yazarı olası eleştirilerden koruyan, iddiayı yumuşatan ve mesafe koyan bu üsluba **Hedging (İhtiyatlı Dil)** denir.",
            formula: "Fiiller: tend to, appear to, seem to, suggest that, indicate that\nZarflar: arguably, apparently, allegedly, seemingly, relatively, predominantly",
            keyRules: [
              "**Tend to + V1**: 'Genellikle ... eğilimindedir' (Kesinlikten kaçınmanın en doğal yoludur).",
              "**Arguably**: 'Tartışmaya açık olmakla birlikte / Muhtemelen denebilir ki' (Superlative sıfatları yumuşatmak için çok kullanılır: 'arguably the best').",
              "**Allegedly / Purportedly / Ostensibly**: 'İddiaya göre / Söylendiğine göre / Görünüşte' (Doğruluğu kanıtlanmamış haberlerde sorumluluk almamak için kullanılır).",
            ],
            examples: [
              GrammarExample(
                en: "The findings suggest that remote workers tend to be more productive when given flexible hours.",
                tr: "Bulgular, esnek saatler verildiğinde uzaktan çalışanların daha verimli olma eğiliminde olduğunu göstermektedir.",
                note: "'proves that they are' gibi sert bir ifade yerine 'suggest that ... tend to be' ihtiyatlı dili seçildi.",
              ),
              GrammarExample(
                en: "Rust is arguably one of the safest systems programming languages available today.",
                tr: "Rust, savunulabilir ki bugün mevcut olan en güvenli sistem programlama dillerinden biridir.",
              ),
            ],
            proTip:
                "İpucu: Akademik okuma (IELTS/TOEFL/YDS) sorularında içinde 'always, never, completely, undoubtedly, prove' geçen şıklar genellikle çeldiricidir; doğru şıklar 'may, tend to, suggest, likely' gibi Hedging ifadeleri barındırır.",
          ),
          GrammarSubTopic(
            id: "c1_5_4",
            title: "Advanced Discourse Markers (Üst Düzey Söylem Belirleyiciler)",
            subtitle: "Notwithstanding, Albeit, Nonetheless, By the same token, Conversely",
            readingTime: "4 dk okuma",
            summary:
                "C1 seviyesinde argümanları birbirine bağlarken basit bağlaçlar yerine kullanılan, metne felsefi ve akademik derinlik katan üst düzey geçiş ifadeleridir.",
            formula: "Notwithstanding + Noun (= Despite)\nAlbeit + Sıfat / Zarf / Edat Öbeği (= Although it is...)\nBy the same token (= Similarly / In the same way)",
            keyRules: [
              "**Albeit** (...-e rağmen / gerçi öyle olsa da): Kendisinden sonra tam bir cümle (S+V) ALMAZ! Doğrudan sıfat, zarf veya kısa bir öbek alır ('He accepted the job, albeit reluctantly' = isteksizce de olsa).",
              "**Notwithstanding** (-e rağmen): 'Despite' ile eş anlamlıdır; hem ismin ÖNÜNDE hem de ismin SONUNDA kullanılabilir ('Notwithstanding the difficulties' = 'The difficulties notwithstanding').",
              "**Nonetheless / Nevertheless**: 'Buna rağmen / Yine de' (= However).",
              "**By the same token**: 'Aynı şekilde / Aynı mantıkla' (Önceki cümleyle paralel bir argüman sunarken kullanılır).",
              "**Conversely**: 'Tam tersine / Karşıt olarak' (Önceki fikrin zıt yönünü ele alırken kullanılır).",
            ],
            examples: [
              GrammarExample(
                en: "The new engine is making steady, albeit slow, progress.",
                tr: "Yeni motor yavaş da olsa istikrarlı bir ilerleme kaydediyor.",
                note: "'albeit' sonrasında fiil gelmedi, sadece sıfat ('slow') geldi.",
              ),
              GrammarExample(
                en: "Notwithstanding some initial bugs, the software launch was a major success.",
                tr: "Başlangıçtaki bazı hatalara rağmen, yazılım lansmanı büyük bir başarıydı.",
                note: "'Notwithstanding + Noun' = 'Despite + Noun'.",
              ),
              GrammarExample(
                en: "If you expect honesty from your team, by the same token, you must be transparent with them.",
                tr: "Ekibinizden dürüstlük bekliyorsanız, aynı mantıkla (aynı şekilde) siz de onlara karşı şeffaf olmalısınız.",
              ),
            ],
            proTip:
                "İpucu: Sınavda virgülden hemen sonra boşluk ve yanında tek bir sıfat/zarf ('..., ____ slowly', '..., ____ temporary') varsa ve anlam '-e rağmen' ise; tam cümle isteyen 'although' yerine doğrudan **albeit** seçin!",
          ),
        ],
      ),
    ],
  ),
];
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'services/news_provider.dart';
import 'models/article.dart';
import 'views/detail_page.dart';

void main() => runApp(
  MultiProvider(
    providers: [ChangeNotifierProvider(create: (_) => NewsProvider())],
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const HomePage(),
    ),
  ),
);

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<NewsProvider>().fetchNews());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<NewsProvider>();

    return Scaffold(
      // --- MENU DRAWER ---
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.black87),
              accountName: Text("Trần Anh Cả", style: TextStyle(fontSize: 20)),
              accountEmail: Text("22T1020032"),
              currentAccountPicture: CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.newspaper, size: 40)),
            ),
            _menuItem(context, "Mới nhất", Icons.auto_awesome, "general"),
            _menuItem(context, "Công nghệ", Icons.biotech, "technology"),
            _menuItem(context, "Kinh doanh", Icons.attach_money, "business"),
            _menuItem(context, "Thể thao", Icons.sports_soccer, "sports"),
            _menuItem(context, "Sức khỏe", Icons.health_and_safety, "health"),
          ],
        ),
      ),
      appBar: AppBar(
        title: Text("NEWS 24H", style: GoogleFonts.bebasNeue(fontSize: 30, letterSpacing: 2)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, size: 28),
            onPressed: () => showSearch(context: context, delegate: NewsSearchDelegate()),
          ),
        ],
      ),
      body: provider.isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.articles.length,
            itemBuilder: (context, index) => _newsCard(context, provider.articles[index]),
          ),
    );
  }

  Widget _menuItem(BuildContext context, String title, IconData icon, String cat) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: () {
        context.read<NewsProvider>().fetchNews(category: cat);
        Navigator.pop(context);
      },
    );
  }

  Widget _newsCard(BuildContext context, Article art) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => DetailPage(article: art))),
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        margin: const EdgeInsets.only(bottom: 16),
        child: Column(
          children: [
            Image.network(art.urlToImage, height: 200, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(art.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class NewsSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = "")
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null)
  );

  @override
  Widget buildResults(BuildContext context) {
    Future.microtask(() => context.read<NewsProvider>().fetchNews(search: query));
    return const Center(child: Text("Đang tải kết quả tìm kiếm..."));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return ListView(
      children: ["AI", "Crypto", "Tesla", "Stock"].where((t) => t.toLowerCase().contains(query.toLowerCase())).map((t) => ListTile(
        title: Text(t),
        onTap: () { query = t; showResults(context); },
      )).toList(),
    );
  }
}
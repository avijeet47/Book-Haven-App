import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class User {
  final String name;
  final String email;
  final String password;
  User({required this.name, required this.email, required this.password});
}

class Book {
  final String id;
  final String title;
  final String author;
  final String coverImage;
  final String description;
  final double price;
  final String genre;
  final int pages;
  final double rating;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverImage,
    required this.price,
    required this.description,
    this.genre = 'Fiction',
    this.pages = 300,
    this.rating = 4.0,
  });
}

enum ReadingStatus { toRead, finished }

class BookshelfItem {
  final Book book;
  ReadingStatus status;

  BookshelfItem({required this.book, this.status = ReadingStatus.toRead});
}

class MockDatabase {
  static final MockDatabase _instance = MockDatabase._internal();
  factory MockDatabase() => _instance;

  late List<Book> _books;
  late List<User> _users;
  late List<BookshelfItem> _bookshelf;
  int _readingChallengeGoal = 10;

  MockDatabase._internal() {
    _books = [
      Book(
        id: '1',
        title: 'The Alchemist',
        author: 'Paulo Coelho',
        coverImage: 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
        price: 15.99,
        description: 'A philosophical book that tells the magical story of Santiago, an Andalusian shepherd boy who dreams of traveling the world in search of a worldly treasure.',
        genre: 'Adventure',
        pages: 163,
        rating: 4.8,
      ),
      Book(
        id: '2',
        title: 'To Kill a Mockingbird',
        author: 'Harper Lee',
        coverImage: 'https://images.unsplash.com/photo-1589998059171-988d887df646?w=500',
        price: 18.50,
        description: 'A novel by Harper Lee published in 1960. Instantly successful, it is a classic of modern American literature, winning the Pulitzer Prize.',
        genre: 'Classic',
        pages: 281,
        rating: 4.9,
      ),
      Book(
        id: '3',
        title: '1984',
        author: 'George Orwell',
        coverImage: 'https://images.unsplash.com/photo-1544716278-e513176f20b5?w=500',
        price: 12.00,
        description: 'A dystopian social science fiction novel and cautionary tale. Thematically, it centers on the consequences of totalitarianism, mass surveillance, and repressive regimentation of persons and behaviors within society.',
        genre: 'Dystopian',
        pages: 328,
        rating: 4.7,
      ),
      Book(
        id: '4',
        title: 'The Great Gatsby',
        author: 'F. Scott Fitzgerald',
        coverImage: 'https://images.unsplash.com/photo-1592496431122-2349e0fbc666?w=500',
        price: 10.25,
        description: 'Set in the Jazz Age on Long Island, the novel depicts narrator Nick Carraway\'s interactions with mysterious millionaire Jay Gatsby and Gatsby\'s obsession to reunite with his former lover, Daisy Buchanan.',
        genre: 'Classic',
        pages: 180,
        rating: 4.6,
      ),
      Book(
        id: '5',
        title: 'Atomic Habits',
        author: 'James Clear',
        coverImage: 'https://m.media-amazon.com/images/I/81wgcld4wxL._AC_UF1000,1000_QL80_.jpg',
        price: 20.00,
        description: 'An easy & proven way to build good habits & break bad ones. It offers a practical framework for improving--every day.',
        genre: 'Self-Help',
        pages: 320,
        rating: 4.9,
      ),
    ];
    _users = [User(name: 'Test User', email: 'test@test.com', password: 'password')];
    _bookshelf = [
      BookshelfItem(book: _books[2], status: ReadingStatus.toRead),
      BookshelfItem(book: _books[4], status: ReadingStatus.finished),
    ];
  }

  List<Book> getBooks() => _books;
  void addBook(Book book) => _books.insert(0, book);
  void deleteBook(String id) => _books.removeWhere((b) => b.id == id);
  void addUser(User user) => _users.add(user);
  User? findUser(String email, String password) {
    try {
      return _users.firstWhere((user) => user.email == email && user.password == password);
    } catch (e) {
      return null;
    }
  }

  bool doesUserExist(String email) => _users.any((user) => user.email == email);

  List<BookshelfItem> getBookshelf() => _bookshelf;
  bool isBookOnBookshelf(String bookId) => _bookshelf.any((item) => item.book.id == bookId);

  void addToBookshelf(Book book) {
    if (!isBookOnBookshelf(book.id)) {
      _bookshelf.add(BookshelfItem(book: book));
    }
  }

  void removeFromBookshelf(String bookId) {
    _bookshelf.removeWhere((item) => item.book.id == bookId);
  }

  void updateBookStatus(String bookId, ReadingStatus status) {
    try {
      final item = _bookshelf.firstWhere((item) => item.book.id == bookId);
      item.status = status;
    } catch (e) {
      // Book not found
    }
  }

  int getReadingChallengeGoal() => _readingChallengeGoal;
  void setReadingChallengeGoal(int goal) => _readingChallengeGoal = goal;
}

void main() {
  runApp(const BookStoreApp());
}

class BookStoreApp extends StatelessWidget {
  const BookStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bookTheme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF5D4037),
        primary: const Color(0xFF5D4037),
        secondary: Colors.orange.shade800,
        background: const Color(0xFFF5F5F5),
      ),
      textTheme: GoogleFonts.ralewayTextTheme(textTheme).copyWith(
        headlineMedium: GoogleFonts.playfairDisplay(textStyle: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        headlineSmall: GoogleFonts.playfairDisplay(textStyle: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        titleLarge: GoogleFonts.playfairDisplay(textStyle: textTheme.titleLarge),
      ),
      useMaterial3: true,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFF5D4037), width: 2)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF5D4037),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Haven',
      theme: bookTheme,
      home: const SignInPage(),
    );
  }
}

class AuthPageContainer extends StatelessWidget {
  final Widget child;
  const AuthPageContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1532012197267-da84d127e765?w=800&q=80'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.6),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Card(
                  elevation: 12,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(padding: const EdgeInsets.all(24.0), child: child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final MockDatabase _db = MockDatabase();
  late Map<String, String> _randomQuote;

  final List<Map<String, String>> _quotes = const [
    {'quote': 'A room without books is like a body without a soul.', 'author': 'Marcus Tullius Cicero'},
    {'quote': 'The person, be it gentleman or lady, who has not pleasure in a good novel, must be intolerably stupid.', 'author': 'Jane Austen'},
    {'quote': 'So many books, so little time.', 'author': 'Frank Zappa'},
  ];

  @override
  void initState() {
    super.initState();
    _randomQuote = _quotes[Random().nextInt(_quotes.length)];
  }

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      final user = _db.findUser(_emailController.text, _passwordController.text);
      if (user != null) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid email or password.'), backgroundColor: Colors.redAccent));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPageContainer(
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.local_library_outlined, size: 60, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text('Unlock a World of Stories', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 12),
            Column(
              children: [
                Text('"${_randomQuote['quote']!}"', textAlign: TextAlign.center, style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey.shade600)),
                Text('- ${_randomQuote['author']!}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
              ],
            ),
            const SizedBox(height: 24),
            TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), validator: (v) => v == null || !v.contains('@') ? 'Enter a valid email' : null),
            const SizedBox(height: 15),
            TextFormField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)), validator: (v) => v == null || v.length < 6 ? 'Minimum 6 characters' : null),
            const SizedBox(height: 25),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _signIn, child: const Text('Sign In'))),
            TextButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage())),
              child: const Text('Don\'t have an account? Sign Up'),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final MockDatabase _db = MockDatabase();

  void _register() {
    if (_formKey.currentState!.validate()) {
      if (_db.doesUserExist(_emailController.text)) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('An account with this email already exists.'),
          backgroundColor: Colors.redAccent,
        ));
      } else {
        _db.addUser(User(name: _nameController.text, email: _emailController.text, password: _passwordController.text));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Account created successfully! Please sign in.'),
          backgroundColor: Colors.green,
        ));
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPageContainer(
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.person_add_alt_1, size: 60, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 16),
            Text('Become a Member', style: Theme.of(context).textTheme.headlineMedium),
            Text('Start your literary adventure today', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600)),
            const SizedBox(height: 30),
            TextFormField(controller: _nameController, decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline)), validator: (v) => v == null || v.isEmpty ? 'Enter name' : null),
            const SizedBox(height: 15),
            TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)), validator: (v) => v == null || !v.contains('@') ? 'Enter a valid email' : null),
            const SizedBox(height: 15),
            TextFormField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock_outline)), validator: (v) => v == null || v.length < 6 ? 'Minimum 6 characters' : null),
            const SizedBox(height: 15),
            TextFormField(
              controller: _confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm Password', prefixIcon: Icon(Icons.lock_person_outlined)),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Please confirm password';
                if (v != _passwordController.text) return 'Passwords do not match';
                return null;
              },
            ),
            const SizedBox(height: 25),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _register, child: const Text('Register'))),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Already have an account? Sign In'),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _cartItems = [];
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addToCart(Book book) {
    setState(() => _cartItems.add(book));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added "${book.title}" to cart'), duration: const Duration(seconds: 2), backgroundColor: Theme.of(context).colorScheme.secondary));
  }

  void _clearCart() => setState(() => _cartItems.clear());
  double _calculateTotal() => _cartItems.fold(0, (sum, item) => sum + item.price);

  void _showCartDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('My Reading List'),
        content: SizedBox(
          width: double.maxFinite,
          child: _cartItems.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24.0),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.shopping_cart_outlined, size: 40, color: Colors.grey.shade400), const SizedBox(height: 16), Text('Your cart is empty.', style: TextStyle(color: Colors.grey.shade600))]),
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _cartItems.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (ctx, i) => ListTile(
                          leading: ClipRRect(borderRadius: BorderRadius.circular(4), child: Image.network(_cartItems[i].coverImage, width: 40, fit: BoxFit.cover)),
                          title: Text(_cartItems[i].title, maxLines: 1, overflow: TextOverflow.ellipsis),
                          subtitle: Text('\$${_cartItems[i].price.toStringAsFixed(2)}'),
                        ),
                      ),
                    ),
                    const Divider(height: 1, thickness: 2),
                    Padding(padding: const EdgeInsets.only(top: 16.0), child: Text('Total: \$${_calculateTotal().toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleLarge)),
                  ],
                ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          if (_cartItems.isNotEmpty)
            FilledButton(
              onPressed: () async {
                Navigator.pop(context);
                final paymentSuccessful = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => CheckoutPage(books: _cartItems)));
                if (paymentSuccessful == true && mounted) {
                  _clearCart();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!'), backgroundColor: Colors.green));
                }
              },
              child: const Text('Checkout'),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allBooks = MockDatabase().getBooks();
    final filteredBooks = _searchQuery.isEmpty
        ? allBooks
        : allBooks.where((book) {
            final titleLower = book.title.toLowerCase();
            final authorLower = book.author.toLowerCase();
            final searchLower = _searchQuery.toLowerCase();
            return titleLower.contains(searchLower) || authorLower.contains(searchLower);
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Book Haven', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_border_outlined),
            onPressed: () async {
              await Navigator.push(context, MaterialPageRoute(builder: (_) => const BookshelfScreen()));
              setState(() {});
            },
          ),
          Stack(
            children: [
              IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: _showCartDialog),
              if (_cartItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Theme.of(context).colorScheme.secondary, borderRadius: BorderRadius.circular(10)),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(_cartItems.length.toString(), style: const TextStyle(color: Colors.white, fontSize: 10), textAlign: TextAlign.center),
                  ),
                ),
            ],
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'admin') {
                await Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminPanel()));
                setState(() {});
              } else if (value == 'logout') {
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const SignInPage()), (route) => false);
              }
            },
            itemBuilder: (_) => [const PopupMenuItem(value: 'admin', child: Text('Admin Panel')), const PopupMenuItem(value: 'logout', child: Text('Logout'))],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _FeaturedBookBanner(book: MockDatabase().getBooks().first, onAddToCart: _addToCart),
            _BookRecommendationsByMood(onAddToCart: _addToCart),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search by title or author...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                          },
                        )
                      : null,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text("Explore Our Collection", style: Theme.of(context).textTheme.headlineSmall),
            ),
            BookCatalog(onAddToCart: _addToCart, books: filteredBooks),
          ],
        ),
      ),
    );
  }
}

class _FeaturedBookBanner extends StatelessWidget {
  final Book book;
  final void Function(Book) onAddToCart;

  const _FeaturedBookBanner({required this.book, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(book.coverImage),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.5), BlendMode.darken),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Book of the Day", style: TextStyle(color: Colors.white70, fontSize: 16)),
          const SizedBox(height: 8),
          Text(book.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
          Text("by ${book.author}", style: const TextStyle(color: Colors.white, fontSize: 14)),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => BookDetails(book: book, onAddToCart: onAddToCart)));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              foregroundColor: Colors.white,
            ),
            child: const Text("Read More"),
          ),
        ],
      ),
    );
  }
}

class _BookRecommendationsByMood extends StatelessWidget {
  final Function(Book) onAddToCart;
  const _BookRecommendationsByMood({required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    final Map<String, String> moodGenreMap = {
      'Adventure': 'Adventure',
      'Classic Read': 'Classic',
      'Mind-Bending': 'Dystopian',
      'Self-Improvement': 'Self-Help',
    };

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Find a Book According To Your Mood", style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: moodGenreMap.entries.map((entry) {
              return ActionChip(
                label: Text(entry.key),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => GenreViewScreen(genre: entry.value, onAddToCart: onAddToCart),
                    ),
                  );
                },
                backgroundColor: Colors.brown.shade100,
                side: BorderSide(color: Colors.brown.shade200),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class GenreViewScreen extends StatelessWidget {
  final String genre;
  final Function(Book) onAddToCart;
  const GenreViewScreen({super.key, required this.genre, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    final genreBooks = MockDatabase().getBooks().where((book) => book.genre == genre).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("$genre Books"),
      ),
      body: BookCatalog(onAddToCart: onAddToCart, books: genreBooks),
    );
  }
}

class BookCatalog extends StatelessWidget {
  final void Function(Book) onAddToCart;
  final List<Book> books;
  const BookCatalog({super.key, required this.onAddToCart, required this.books});

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const Center(child: Padding(padding: EdgeInsets.all(32.0), child: Text("No books found.")));

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.60,
      ),
      itemCount: books.length,
      itemBuilder: (context, index) => _BookItem(book: books[index], onAddToCart: onAddToCart),
    );
  }
}

class _BookItem extends StatelessWidget {
  final Book book;
  final void Function(Book) onAddToCart;
  const _BookItem({required this.book, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookDetails(book: book, onAddToCart: onAddToCart))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Hero(
              tag: 'book-image-${book.id}',
              child: Card(
                elevation: 6,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Image.network(book.coverImage, fit: BoxFit.cover, width: double.infinity),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(book.title, style: const TextStyle(fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(book.author, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$${book.price.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
              IconButton(
                onPressed: () => onAddToCart(book),
                icon: Icon(Icons.add_shopping_cart, color: Theme.of(context).colorScheme.secondary, size: 20),
                visualDensity: VisualDensity.compact,
              )
            ],
          )
        ],
      ),
    );
  }
}

class BookDetails extends StatefulWidget {
  final Book book;
  final void Function(Book) onAddToCart;
  const BookDetails({super.key, required this.book, required this.onAddToCart});

  @override
  State<BookDetails> createState() => _BookDetailsState();
}

class _BookDetailsState extends State<BookDetails> {
  final MockDatabase _db = MockDatabase();
  late bool _isOnBookshelf;

  @override
  void initState() {
    super.initState();
    _isOnBookshelf = _db.isBookOnBookshelf(widget.book.id);
  }

  void _toggleBookshelf() {
    setState(() {
      if (_isOnBookshelf) {
        _db.removeFromBookshelf(widget.book.id);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Removed from your bookshelf'), backgroundColor: Colors.redAccent));
      } else {
        _db.addToBookshelf(widget.book);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to your bookshelf'), backgroundColor: Colors.green));
      }
      _isOnBookshelf = !_isOnBookshelf;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            stretch: true,
            backgroundColor: Theme.of(context).colorScheme.surface,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: Text(widget.book.title, style: const TextStyle(color: Colors.white, shadows: [Shadow(blurRadius: 4, color: Colors.black)])),
              background: Hero(
                tag: 'book-image-${widget.book.id}',
                child: Image.network(widget.book.coverImage, fit: BoxFit.cover, color: Colors.black.withOpacity(0.4), colorBlendMode: BlendMode.darken),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isOnBookshelf ? Icons.bookmark_added : Icons.bookmark_add_outlined,
                  color: Colors.white,
                ),
                onPressed: _toggleBookshelf,
                tooltip: _isOnBookshelf ? 'Remove from Bookshelf' : 'Add to Bookshelf',
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('by ${widget.book.author}', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.grey.shade700)),
                  const SizedBox(height: 8),
                  Text('\$${widget.book.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Card(
                    elevation: 0,
                    color: Colors.brown.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _InfoChip(icon: Icons.category_outlined, label: 'Genre', value: widget.book.genre),
                          _InfoChip(icon: Icons.book_outlined, label: 'Pages', value: widget.book.pages.toString()),
                          _InfoChip(icon: Icons.star_border, label: 'Rating', value: widget.book.rating.toString()),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Description', style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 10),
                  Text(widget.book.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.black54, height: 1.6)),
                  const SizedBox(height: 24),
                  _RelatedBooks(currentBook: widget.book, onAddToCart: widget.onAddToCart),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    side: BorderSide(color: Theme.of(context).colorScheme.primary),
                  ),
                  icon: const Icon(Icons.add_shopping_cart_outlined),
                  label: const Text('Add to Cart'),
                  onPressed: () => widget.onAddToCart(widget.book),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  icon: const Icon(Icons.payment_outlined),
                  label: const Text('Buy Now'),
                  onPressed: () async {
                    final paymentSuccessful = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => CheckoutPage(books: [widget.book])));
                    if (paymentSuccessful == true && context.mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Order placed successfully!'), backgroundColor: Colors.green));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoChip({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _RelatedBooks extends StatelessWidget {
  final Book currentBook;
  final void Function(Book) onAddToCart;
  const _RelatedBooks({required this.currentBook, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    final allBooks = MockDatabase().getBooks();
    final relatedBooks = allBooks.where((book) => book.genre == currentBook.genre && book.id != currentBook.id).toList();

    if (relatedBooks.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('You might also like', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: relatedBooks.length,
            itemBuilder: (context, index) {
              final book = relatedBooks[index];
              return SizedBox(
                width: 140,
                child: Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => BookDetails(book: book, onAddToCart: onAddToCart)));
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Image.network(
                            book.coverImage,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            book.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CheckoutPage extends StatefulWidget {
  final List<Book> books;
  const CheckoutPage({super.key, required this.books});
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedPaymentMethod;
  late final double _totalPrice;

  @override
  void initState() {
    super.initState();
    _totalPrice = widget.books.fold(0, (sum, item) => sum + item.price);
  }

  void _proceedToPayment() {
    if (_formKey.currentState!.validate()) {
      if (_selectedPaymentMethod == null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select a payment method.'), backgroundColor: Colors.orangeAccent));
        return;
      }
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirm Order')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('1. Shipping Details', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 20),
                      TextFormField(decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline)), validator: (v) => v == null || v.isEmpty ? 'Please enter your name' : null),
                      const SizedBox(height: 15),
                      TextFormField(decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined)), keyboardType: TextInputType.phone, validator: (v) => v == null || v.isEmpty ? 'Please enter your phone number' : null),
                      const SizedBox(height: 15),
                      TextFormField(decoration: const InputDecoration(labelText: 'Shipping Address', prefixIcon: Icon(Icons.home_outlined)), maxLines: 3, validator: (v) => v == null || v.isEmpty ? 'Please enter your address' : null),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('2. Payment Method', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 20),
                      PaymentMethodTile(title: 'Cash on Delivery', isSelected: _selectedPaymentMethod == 'Cash on Delivery', onTap: () => setState(() => _selectedPaymentMethod = 'Cash on Delivery')),
                      PaymentMethodTile(title: 'bKash', isSelected: _selectedPaymentMethod == 'bKash', onTap: () => setState(() => _selectedPaymentMethod = 'bKash')),
                      PaymentMethodTile(title: 'Nagad', isSelected: _selectedPaymentMethod == 'Nagad', onTap: () => setState(() => _selectedPaymentMethod = 'Nagad')),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(onPressed: _proceedToPayment, child: Text('Proceed to Pay (\$${_totalPrice.toStringAsFixed(2)})')),
      ),
    );
  }
}

class PaymentMethodTile extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const PaymentMethodTile({super.key, required this.title, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 0,
      color: isSelected ? Theme.of(context).colorScheme.primary.withOpacity(0.1) : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade300, width: isSelected ? 2 : 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600))),
              if (isSelected) Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});
  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _priceController = TextEditingController();
  final _imageController = TextEditingController();
  final _descController = TextEditingController();
  final _genreController = TextEditingController();
  final _pagesController = TextEditingController();
  final _ratingController = TextEditingController();
  final MockDatabase _db = MockDatabase();

  void _createBook() {
    if (!_formKey.currentState!.validate()) return;
    _db.addBook(Book(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text,
      author: _authorController.text,
      price: double.parse(_priceController.text),
      coverImage: _imageController.text,
      description: _descController.text,
      genre: _genreController.text,
      pages: int.parse(_pagesController.text),
      rating: double.parse(_ratingController.text),
    ));

    for (var controller in [_titleController, _authorController, _priceController, _imageController, _descController, _genreController, _pagesController, _ratingController]) {
      controller.clear();
    }
    _formKey.currentState?.reset();
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Book added successfully'), backgroundColor: Colors.green));
  }

  void _deleteBook(String id) async {
    bool? confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Book'),
        content: const Text('Are you sure you want to delete this book?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );
    if (confirm == true) {
      _db.deleteBook(id);
      setState(() {});
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Book deleted successfully'), backgroundColor: Colors.redAccent));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Add New Book', style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 20),
                      TextFormField(controller: _titleController, decoration: const InputDecoration(labelText: 'Book Title'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _authorController, decoration: const InputDecoration(labelText: 'Author'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _priceController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Price'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _genreController, decoration: const InputDecoration(labelText: 'Genre'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _pagesController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Pages'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _ratingController, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Rating (e.g., 4.5)'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _imageController, decoration: const InputDecoration(labelText: 'Cover Image URL'), validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 15),
                      TextFormField(controller: _descController, decoration: const InputDecoration(labelText: 'Description'), maxLines: 3, validator: (v) => v == null || v.isEmpty ? 'Required' : null),
                      const SizedBox(height: 20),
                      SizedBox(width: double.infinity, child: ElevatedButton(onPressed: _createBook, child: const Text('Add Book'))),
                    ],
                  ),
                ),
              ),
            ),
            const Divider(height: 40),
            Text('Existing Books', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _db.getBooks().length,
              itemBuilder: (context, index) {
                final book = _db.getBooks()[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: Image.network(book.coverImage, width: 50, height: 50, fit: BoxFit.cover),
                    title: Text(book.title),
                    subtitle: Text(book.author),
                    trailing: IconButton(icon: const Icon(Icons.delete_outline, color: Colors.red), onPressed: () => _deleteBook(book.id)),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BookshelfScreen extends StatefulWidget {
  const BookshelfScreen({super.key});

  @override
  State<BookshelfScreen> createState() => _BookshelfScreenState();
}

class _BookshelfScreenState extends State<BookshelfScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final MockDatabase _db = MockDatabase();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _updateBookStatus(BookshelfItem item, ReadingStatus status) {
    setState(() {
      _db.updateBookStatus(item.book.id, status);
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookshelf = _db.getBookshelf();
    final toReadList = bookshelf.where((item) => item.status == ReadingStatus.toRead).toList();
    final finishedList = bookshelf.where((item) => item.status == ReadingStatus.finished).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookshelf'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'To Read (${toReadList.length})'),
            Tab(text: 'Finished (${finishedList.length})'),
          ],
        ),
      ),
      body: Column(
        children: [
          ReadingChallengeWidget(finishedCount: finishedList.length),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _BookshelfList(items: toReadList, onStatusChange: (item) => _updateBookStatus(item, ReadingStatus.finished), actionText: 'Mark as Finished'),
                _BookshelfList(items: finishedList, onStatusChange: (item) => _updateBookStatus(item, ReadingStatus.toRead), actionText: 'Move to "To Read"'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BookshelfList extends StatelessWidget {
  final List<BookshelfItem> items;
  final Function(BookshelfItem) onStatusChange;
  final String actionText;

  const _BookshelfList({required this.items, required this.onStatusChange, required this.actionText});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('No books in this list.'));
    }
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            leading: Image.network(item.book.coverImage, width: 50, fit: BoxFit.cover),
            title: Text(item.book.title),
            subtitle: Text(item.book.author),
            trailing: TextButton(
              onPressed: () => onStatusChange(item),
              child: Text(actionText),
            ),
          ),
        );
      },
    );
  }
}

class ReadingChallengeWidget extends StatefulWidget {
  final int finishedCount;
  const ReadingChallengeWidget({super.key, required this.finishedCount});

  @override
  State<ReadingChallengeWidget> createState() => _ReadingChallengeWidgetState();
}

class _ReadingChallengeWidgetState extends State<ReadingChallengeWidget> {
  final MockDatabase _db = MockDatabase();
  late int _goal;

  @override
  void initState() {
    super.initState();
    _goal = _db.getReadingChallengeGoal();
  }

  void _editGoal() {
    final controller = TextEditingController(text: _goal.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Set Reading Goal'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Number of books'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final newGoal = int.tryParse(controller.text) ?? _goal;
              setState(() {
                _goal = newGoal > 0 ? newGoal : 1;
                _db.setReadingChallengeGoal(_goal);
              });
              Navigator.pop(context);
            },
            child: const Text('Set'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _goal > 0 ? widget.finishedCount / _goal : 0.0;
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('2025 Reading Challenge', style: Theme.of(context).textTheme.titleLarge),
                IconButton(icon: const Icon(Icons.edit_outlined), onPressed: _editGoal)
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(width: 16),
                Text('${widget.finishedCount} / $_goal', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
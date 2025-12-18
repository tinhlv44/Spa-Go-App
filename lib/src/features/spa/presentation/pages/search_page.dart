import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:spa_time_app/theme/app_colors.dart';
import '../../../../../widgets/search.dart';
import '../../../service/domain/entities/service.dart';
import '../../../service/presentation/bloc/search/search_bloc.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late TabController _tabController;
  List<String> _searchHistory = [];
  bool _isSearching = false; // flag kiểm soát đang search

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadSearchHistory();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(_focusNode);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadSearchHistory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _searchHistory = prefs.getStringList('search_history') ?? [];
    });
  }

  Future<void> _addToSearchHistory(String query) async {
    final prefs = await SharedPreferences.getInstance();
    if (!_searchHistory.contains(query)) {
      _searchHistory.insert(0, query); // thêm lên đầu
      if (_searchHistory.length > 10) {
        _searchHistory = _searchHistory.sublist(0, 10); // giới hạn 10 mục
      }
      await prefs.setStringList('search_history', _searchHistory);
      setState(() {});
    }
  }

  void _onSearchSubmitted(String query) {
    if (query.trim().length < 2) return;

    _addToSearchHistory(query);
    context.read<SearchBloc>().add(SearchTextChangedEvent(query));
    setState(() {
      _isSearching = true;
    });
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SearchBarWidget(
          controller: _searchController,
          focusNode: _focusNode,
          onChanged: (_) {
            // Nếu xóa text hoặc query <2 ký tự -> không search, show lịch sử
            if (_searchController.text.trim().length < 2 && _isSearching) {
              setState(() {
                _isSearching = false;
              });
              context.read<SearchBloc>().add(ClearSearchEvent());
            }
          },
          onSubmitted: _onSearchSubmitted,
          onClear: () {
            _searchController.clear();
            setState(() {
              _isSearching = false;
            });
            context.read<SearchBloc>().add(ClearSearchEvent());
          },
          onSearchTap: () => _onSearchSubmitted(_searchController.text),
        ),
        // TabBar chỉ hiện khi đang search
        bottom: _isSearching
            ? TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(
                    child: Text(
                      'Tìm kiếm từ khóa',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                  Tab(
                    child: Text(
                      'Dịch vụ gợi ý',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
                labelColor: Colors.white,
              )
            : null,
        backgroundColor: AppColors.primary,
      ),
      body: _isSearching ? _buildSearchResults() : _buildSearchHistory(),
    );
  }

  Widget _buildSearchResults() {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is SearchLoaded) {
          return TabBarView(
            controller: _tabController,
            children: [
              _buildServiceList(state.services, "Không tìm thấy dịch vụ nào"),
              _buildServiceList(state.recommended, "Không có gợi ý cho bạn"),
            ],
          );
        }

        if (state is SearchError) {
          return Center(child: Text("Không tìm thấy dịch vụ nào"));
        }

        return const Center(child: Text('Nhập từ khóa để tìm kiếm'));
      },
    );
  }

  Widget _buildSearchHistory() {
    if (_searchHistory.isEmpty) {
      return const Center(child: Text("Chưa có lịch sử tìm kiếm"));
    }

    return ListView(
      padding: const EdgeInsets.all(12),
      children: _searchHistory.map((item) {
        return ListTile(
          leading: const Icon(Icons.history),
          title: Text(item),
          onTap: () {
            _searchController.text = item;
            _searchController.selection = TextSelection.fromPosition(
              TextPosition(offset: _searchController.text.length),
            );
            _onSearchSubmitted(item);
          },
        );
      }).toList(),
    );
  }

  Widget _buildServiceList(List<Service> list, String emptyMessage) {
    if (list.isEmpty) {
      return Center(child: Text(emptyMessage));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final s = list[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: s.image != null && s.image!.isNotEmpty
                ? Image.network(
                    s.image!,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  )
                : Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image, size: 40),
                  ),
            title: Text(
              s.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (s.shortDescription != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      s.shortDescription!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    children: [
                      Text(
                        '${s.price.toStringAsFixed(0)} đ',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (s.ratingAverage != null)
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 4),
                            Text(s.ratingAverage!.toStringAsFixed(1)),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
            onTap: () {
              Navigator.pushNamed(context, '/service', arguments: s);
            },
          ),
        );
      },
    );
  }
}

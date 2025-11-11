import 'package:flutter/material.dart';

class IntegerList extends StatefulWidget {
  const IntegerList({super.key});

  @override
  State<IntegerList> createState() => _IntegerListState();
}

class _IntegerListState extends State<IntegerList> {
  // scroll controller to listen to scrolling events.
  final ScrollController _scrollController = ScrollController();

  // list of items (here a simple list of integers)
  final List<int> items = [];

  // a boolean to prevent duplicate simultaneous loads
  bool isLoading = false;

  // a limit variable which tells how many number of items to load per batch
  final int limit = 20;

  @override
  void initState() {
    super.initState();

    // start by loading first batch
    loadMore();

    // add the scroll listener so we can detect when user reaches bottom
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  // function to check if user reached the bottom (max scroll extent)
  void _scrollListener() {
    // if pixels == maxscrollextent -> user is at bottom
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      loadMore();
    }
  }

  // function to load more (next batch of items)
  Future<void> loadMore() async {
    // prevent loading if alreading loading
    if (isLoading) return;

    // mark is loading true
    setState(() {
      isLoading = true;
    });

    // simulate network delay for 1 second so user can see the loader
    await Future.delayed(Duration(seconds: 1));

    // calculate new range (e.g., if items.length == 20 , start = 20 , end = 40)
    final int nextStart = items.length;
    final int nextEnd = items.length + limit;

    // append the next batch of numbers
    for (int i = nextStart; i < nextEnd; i++) {
      items.add(i + 1);
    }

    // after loading set isloading to false
    setState(() {
      isLoading = false;
    });
  }

  // optional - refresh function to reload from start
  Future<void> _refresh() async {
    // simulate refresh delay
    await Future.delayed(Duration(milliseconds: 500));

    // clear items from screen and load first batch
    setState(() {
      items.clear();
    });
    await loadMore();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagination Demo')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(
          controller: _scrollController,
          itemCount: items.length + 1, // +1 for bottom loader widget
          itemBuilder: (context, index) {
            //if index is equal to items.length we are at the extra widget
            if (index == items.length) {
              // show loader
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: isLoading
                      ? const CircularProgressIndicator()
                      : const SizedBox.shrink(),
                ),
              );
            }

            // display list
            final itemNumber = items[index];
            return ListTile(
              leading: CircleAvatar(child: Text('$itemNumber')),
              title: Text('Item $itemNumber'),
              subtitle: Text('This is the description for item $itemNumber'),
            );
          },
        ),
      ),
    );
  }
}

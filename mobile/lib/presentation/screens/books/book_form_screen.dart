import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:go_router/go_router.dart';

import '../../../data/models/book/book_create_update_dto.dart';
import '../../notifiers/book_notifier.dart';

class BookFormScreen extends ConsumerStatefulWidget {
  final int? bookId;

  const BookFormScreen({
    super.key,
    this.bookId,
  });

  @override
  ConsumerState<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends ConsumerState<BookFormScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  bool _isLoading = false;

  bool get isEditing => widget.bookId != null;

  @override
  Widget build(BuildContext context) {
    final bookState = isEditing
        ? ref.watch(bookDetailProvider(widget.bookId!))
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Chỉnh sửa sách' : 'Thêm sách mới'),
      ),
      body: bookState != null
          ? bookState.when(
              data: (book) => _buildForm(context, book),
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stack) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Lỗi: $error'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => ref
                          .read(bookDetailProvider(widget.bookId!).notifier)
                          .refresh(widget.bookId!),
                      child: const Text('Thử lại'),
                    ),
                  ],
                ),
              ),
            )
          : _buildForm(context, null),
    );
  }

  Widget _buildForm(BuildContext context, dynamic book) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: FormBuilder(
        key: _formKey,
        initialValue: book != null
            ? {
                'title': book.title,
                'author': book.author ?? '',
                'description': book.description ?? '',
                'publisher': book.publisher ?? '',
                'published_date': book.publishedDate ?? '',
                'isbn': book.isbn ?? '',
                'pages': book.pages?.toString() ?? '',
                'language': book.language ?? '',
                'price': book.price?.toString() ?? '',
                'cover_image': book.coverImage ?? '',
                'stock': book.stock?.toString() ?? '',
              }
            : {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FormBuilderTextField(
              name: 'title',
              decoration: const InputDecoration(
                labelText: 'Tên sách *',
                border: OutlineInputBorder(),
              ),
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.required(
                  errorText: 'Vui lòng nhập tên sách',
                ),
              ]),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'author',
              decoration: const InputDecoration(
                labelText: 'Tác giả',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'description',
              decoration: const InputDecoration(
                labelText: 'Mô tả',
                border: OutlineInputBorder(),
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'publisher',
              decoration: const InputDecoration(
                labelText: 'Nhà xuất bản',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'published_date',
              decoration: const InputDecoration(
                labelText: 'Ngày xuất bản (YYYY-MM-DD)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'isbn',
              decoration: const InputDecoration(
                labelText: 'ISBN',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'pages',
              decoration: const InputDecoration(
                labelText: 'Số trang',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.integer(
                  errorText: 'Vui lòng nhập số nguyên',
                ),
              ]),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'language',
              decoration: const InputDecoration(
                labelText: 'Ngôn ngữ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'price',
              decoration: const InputDecoration(
                labelText: 'Giá',
                border: OutlineInputBorder(),
                suffixText: 'đ',
              ),
              keyboardType: TextInputType.number,
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.numeric(
                  errorText: 'Vui lòng nhập số',
                ),
              ]),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'cover_image',
              decoration: const InputDecoration(
                labelText: 'URL ảnh bìa',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FormBuilderTextField(
              name: 'stock',
              decoration: const InputDecoration(
                labelText: 'Số lượng tồn kho',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: FormBuilderValidators.compose([
                FormBuilderValidators.integer(
                  errorText: 'Vui lòng nhập số nguyên',
                ),
              ]),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _onSubmit,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    )
                  : Text(isEditing ? 'Cập nhật' : 'Thêm mới'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onSubmit() async {
    if (!_formKey.currentState!.saveAndValidate()) {
      return;
    }

    final formData = _formKey.currentState!.value;

    final dto = BookCreateUpdateDto(
      title: formData['title'],
      author: formData['author']?.isNotEmpty == true
          ? formData['author']
          : null,
      description: formData['description']?.isNotEmpty == true
          ? formData['description']
          : null,
      publisher: formData['publisher']?.isNotEmpty == true
          ? formData['publisher']
          : null,
      publishedDate: formData['published_date']?.isNotEmpty == true
          ? formData['published_date']
          : null,
      isbn: formData['isbn']?.isNotEmpty == true ? formData['isbn'] : null,
      pages: formData['pages']?.isNotEmpty == true
          ? int.tryParse(formData['pages'])
          : null,
      language: formData['language']?.isNotEmpty == true
          ? formData['language']
          : null,
      price: formData['price']?.isNotEmpty == true
          ? double.tryParse(formData['price'])
          : null,
      coverImage: formData['cover_image']?.isNotEmpty == true
          ? formData['cover_image']
          : null,
      stock: formData['stock']?.isNotEmpty == true
          ? int.tryParse(formData['stock'])
          : null,
    );

    setState(() => _isLoading = true);

    try {
      if (isEditing) {
        await ref
            .read(bookFormProvider.notifier)
            .updateBook(widget.bookId!, dto);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã cập nhật sách thành công'),
              backgroundColor: Colors.green,
            ),
          );
          context.pop();
        }
      } else {
        await ref.read(bookFormProvider.notifier).createBook(dto);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã thêm sách thành công'),
              backgroundColor: Colors.green,
            ),
          );
          context.pop();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}

part of '../../menu.dart';

class TicketingPage extends GetView<TicketingController> {
  const TicketingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticketing'),
        backgroundColor: AppColors.secondary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: controller.refreshData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCreateTicketForm(context),
        backgroundColor: AppColors.secondary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(
            child: LoadingWidget(message: 'Memuat tiket...'),
          );
        }

        return Column(
          children: [
            _buildFilterTabs(),
            
            _buildTicketStats(),
            
            Expanded(child: _buildTicketList()),
          ],
        );
      }),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: controller.filterOptions.map((filter) {
            final isSelected = filter == controller.selectedFilter;
            return GestureDetector(
              onTap: () => controller.selectFilter(filter),
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.secondary : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppColors.secondary : AppColors.border,
                  ),
                ),
                child: Text(
                  filter,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildTicketStats() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              title: 'Open',
              count: controller.openTicketCount,
              color: AppColors.info,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              title: 'In Progress',
              count: controller.inProgressTicketCount,
              color: AppColors.warning,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildStatCard(
              title: 'Resolved',
              count: controller.resolvedTicketCount,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required int count,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            count.toString(),
            style: Get.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: Get.textTheme.bodySmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketList() {
    final filteredTickets = controller.filteredTickets;
    
    if (filteredTickets.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.confirmation_number_outlined,
              size: 64,
              color: AppColors.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Tidak ada tiket',
              style: Get.textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: controller.refreshData,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: filteredTickets.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final ticket = filteredTickets[index];
          return TicketItemWidget(
            ticket: ticket,
            onTap: () => controller.viewTicketDetail(ticket.id),
          );
        },
      ),
    );
  }

  void _showCreateTicketForm(BuildContext context) {
    controller.clearForm();
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Buat Tiket Baru',
              style: Get.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Judul',
              controller: controller.judulController,
              hint: 'Masukkan judul tiket',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Deskripsi',
              controller: controller.deskripsiController,
              hint: 'Jelaskan masalah atau permintaan Anda',
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Obx(() => DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Kategori',
                border: OutlineInputBorder(),
              ),
              initialValue: controller.selectedKategori.isEmpty ? null : controller.selectedKategori,
              items: controller.kategoriOptions.map((kategori) {
                return DropdownMenuItem(
                  value: kategori,
                  child: Text(kategori),
                );
              }).toList(),
              onChanged: (value) => controller.selectKategori(value ?? ''),
            )),
            const SizedBox(height: 16),
            Obx(() => DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Prioritas',
                border: OutlineInputBorder(),
              ),
              initialValue: controller.selectedPrioritas.isEmpty ? null : controller.selectedPrioritas,
              items: controller.prioritasOptions.map((prioritas) {
                return DropdownMenuItem(
                  value: prioritas,
                  child: Text(prioritas),
                );
              }).toList(),
              onChanged: (value) => controller.selectPrioritas(value ?? ''),
            )),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Obx(() => CustomButton(
                    text: 'Buat Tiket',
                    onPressed: controller.formValid ? controller.createTicket : null,
                    isLoading: controller.isSubmitting,
                  )),
                ),
              ],
            ),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }
}
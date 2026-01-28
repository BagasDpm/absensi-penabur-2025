part of '../../menu.dart';

class CutiFormWidget extends StatelessWidget {
  CutiFormWidget({super.key});

  final CutiController controller = Get.find<CutiController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * 0.9,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          Text(
            'Ajukan Cuti',
            style: Get.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Obx(() => DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Jenis Cuti',
                      border: OutlineInputBorder(),
                    ),
                    initialValue: controller.selectedJenisCuti.isEmpty ? null : controller.selectedJenisCuti,
                    items: controller.jenisCutiOptions.map((jenis) {
                      final sisaSaldo = controller.getSisaSaldo(jenis);
                      return DropdownMenuItem(
                        value: jenis,
                        child: Row(
                          children: [
                            Expanded(child: Text(jenis)),
                            Text(
                              '$sisaSaldo hari',
                              style: Get.textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (value) => controller.selectJenisCuti(value ?? ''),
                  )),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.pickDate(context, true),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.border),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanggal Mulai',
                                  style: Get.textTheme.bodySmall,
                                ),
                                Obx(() => Text(
                                  controller.selectedTanggalMulai != null
                                      ? AppUtils.formatDate(controller.selectedTanggalMulai!)
                                      : 'Pilih tanggal',
                                  style: Get.textTheme.bodyMedium,
                                )),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => controller.pickDate(context, false),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.border),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanggal Selesai',
                                  style: Get.textTheme.bodySmall,
                                ),
                                Obx(() => Text(
                                  controller.selectedTanggalSelesai != null
                                      ? AppUtils.formatDate(controller.selectedTanggalSelesai!)
                                      : 'Pilih tanggal',
                                  style: Get.textTheme.bodyMedium,
                                )),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Obx(() => Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Jumlah Hari',
                          style: Get.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          '${controller.calculatedDays} hari',
                          style: Get.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  )),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: 'Alasan Cuti',
                    controller: controller.alasanController,
                    hint: 'Jelaskan alasan pengajuan cuti',
                    maxLines: 3,
                  ),
                  if (!controller.isSufficientSaldo()) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Saldo cuti tidak mencukupi',
                        style: Get.textTheme.bodySmall?.copyWith(
                          color: AppColors.error,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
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
                  text: 'Ajukan Cuti',
                  onPressed: controller.formValid && controller.isSufficientSaldo() 
                      ? controller.submitCutiRequest 
                      : null,
                  isLoading: controller.isSubmitting,
                )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
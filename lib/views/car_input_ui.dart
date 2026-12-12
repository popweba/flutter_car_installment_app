import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/car_installment_calculator.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  static const List<int> _monthOptions = [24, 36, 48, 60, 72, 84];

  final TextEditingController _carPriceController = TextEditingController();
  final TextEditingController _downPaymentController = TextEditingController();
  final TextEditingController _interestRateController = TextEditingController();

  int _selectedMonths = 24;
  double? _monthlyInstallment;

  @override
  void dispose() {
    _carPriceController.dispose();
    _downPaymentController.dispose();
    _interestRateController.dispose();
    super.dispose();
  }

  void _showWarning(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFF44336),
        content: Text(
          message,
          style: GoogleFonts.kanit(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }

  void _calculate() {
    final String priceText = _carPriceController.text.trim();
    final String downText = _downPaymentController.text.trim();
    final String interestText = _interestRateController.text.trim();

    final double? carPrice = double.tryParse(priceText);
    if (priceText.isEmpty || carPrice == null || carPrice <= 0) {
      _showWarning('กรุณาป้อนราคารถ');
      return;
    }

    final double? downPaymentPercent = double.tryParse(downText);
    if (downText.isEmpty ||
        downPaymentPercent == null ||
        downPaymentPercent < 0 ||
        downPaymentPercent >= 100) {
      _showWarning('กรุณาป้อนจำนวนเงินดาวน์ (%)');
      return;
    }

    final double? annualInterestRate = double.tryParse(interestText);
    if (interestText.isEmpty ||
        annualInterestRate == null ||
        annualInterestRate < 0) {
      _showWarning('กรุณาป้อนดอกเบี้ย (ร้อยละต่อปี)');
      return;
    }

    final double result = CarInstallmentCalculator.calculateMonthlyInstallment(
      carPrice: carPrice,
      downPaymentPercent: downPaymentPercent,
      loanMonths: _selectedMonths,
      annualInterestRate: annualInterestRate,
    );

    setState(() {
      _monthlyInstallment = result;
    });
  }

  void _resetForm() {
    _carPriceController.clear();
    _downPaymentController.clear();
    _interestRateController.clear();
    setState(() {
      _selectedMonths = 24;
      _monthlyInstallment = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF031927),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'คำนวณงวดรถ',
          style: GoogleFonts.kanit(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: GoogleFonts.kanit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 14),
            Center(
              child: Image.asset(
                'assets/images/car_installment_banner.png',
                width: 140,
                height: 140,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'ราคารถ (บาท)',
              style: GoogleFonts.kanit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _carPriceController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.kanit(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'เช่น 1,299,990.00 879,000.00',
                hintStyle: GoogleFonts.kanit(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'จำนวนเงินดาวน์ (%)',
              style: GoogleFonts.kanit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _downPaymentController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.kanit(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'เช่น 15, 20',
                hintStyle: GoogleFonts.kanit(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'ระยะเวลาผ่อน (เดือน)',
              style: GoogleFonts.kanit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.5,
              children: _monthOptions.map((months) {
                final bool isSelected = _selectedMonths == months;
                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedMonths = months;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: isSelected
                        ? const Color(0xFF031927)
                        : const Color(0xFFECECEC),
                    foregroundColor: isSelected ? Colors.white : Colors.black54,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '$months',
                    style: GoogleFonts.kanit(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
            Text(
              'ดอกเบี้ย (ร้อยละต่อปี)',
              style: GoogleFonts.kanit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _interestRateController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: GoogleFonts.kanit(fontSize: 15),
              decoration: InputDecoration(
                hintText: 'เช่น 1.99, 2.89',
                hintStyle: GoogleFonts.kanit(color: Colors.grey),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF031927),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'คำนวณ',
                style: GoogleFonts.kanit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _resetForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'ยกเลิก',
                style: GoogleFonts.kanit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (_monthlyInstallment != null) ...[
              const SizedBox(height: 22),
              Text(
                'ผลค่างวดรถ',
                textAlign: TextAlign.center,
                style: GoogleFonts.kanit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF031927),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'ค่างวดรถ',
                      style: GoogleFonts.kanit(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _monthlyInstallment!.toStringAsFixed(2),
                      style: GoogleFonts.kanit(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'บาท/เดือน',
                      style: GoogleFonts.kanit(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

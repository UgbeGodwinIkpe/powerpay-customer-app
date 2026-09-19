import 'dart:typed_data';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:file_saver/file_saver.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../features/payments/domain/entities/payment_receipt.dart';

class PdfService {
  static Future<void> downloadReceipt(
      PaymentReceipt receipt) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {
          return pw.Column(
            children: [

              _header(),

              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(14),

                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border: pw.Border.all(
                    color: PdfColors.grey300,
                  ),
                  borderRadius: const pw.BorderRadius.only(
                    bottomLeft: pw.Radius.circular(12),
                    bottomRight: pw.Radius.circular(12),
                  ),
                ),

                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [

                    _status(),

                    pw.SizedBox(height: 10),

                    _customerSection(receipt),

                    pw.SizedBox(height: 10),

                    _paymentSection(receipt),

                    pw.SizedBox(height: 12),

                    _footer(receipt),

                  ],
                ),
              ),
            ],
          );
        },
      ),
    );

    final Uint8List bytes = await pdf.save();

    await FileSaver.instance.saveFile(
      name: "PowerPay_Receipt_${receipt.receiptNo}",
      bytes: bytes,
      ext: "pdf",
      mimeType: MimeType.pdf,
    );
  }

  static pw.Widget _header() {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex("#16A34A"),
        borderRadius: const pw.BorderRadius.only(
          topLeft: pw.Radius.circular(12),
          topRight: pw.Radius.circular(12),
        ),
      ),
      child: pw.Column(
        children: [

          pw.Text(
            "⚡",
            style: const pw.TextStyle(
              fontSize: 32,
            ),
          ),
          
          pw.SizedBox(height: 4),

          pw.Text(
            "PowerPay",
            style: pw.TextStyle(
              color: PdfColors.white,
              fontSize: 26,
              fontWeight: pw.FontWeight.bold,
            ),
          ),

          pw.SizedBox(height: 5),

          pw.Text(
            "Smarter. Easier. Reliable.",
            style: const pw.TextStyle(
              color: PdfColors.white,
              fontSize: 12,
            ),
          ),

          pw.SizedBox(height: 6),

          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.symmetric(
              vertical: 10,
            ),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex("#12803D"),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Center(
              child: pw.Text(
                "PAYMENT RECEIPT",
                style: pw.TextStyle(
                  color: PdfColors.white,
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 18,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _status() {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex("#DCFCE7"),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [

          pw.Text(
            "Payment Status",
            style: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 10,
            ),
          ),

          pw.Container(
            padding: const pw.EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 2,
            ),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex("#16A34A"),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Text(
              "SUCCESSFUL",
              style: pw.TextStyle(
                color: PdfColors.white,
                fontWeight: pw.FontWeight.bold,
                fontSize: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static pw.Widget _customerSection(
      PaymentReceipt receipt) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          "CUSTOMER INFORMATION",
          style: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 16,
          ),
        ),
        pw.Divider(),

        _row("Customer", receipt.customerName),
        _row("Account Number", receipt.accountNumber),
        _row("Distribution Company", receipt.discoName),
        _row("Tariff", receipt.tariff),
        _row("Bill Month", receipt.billMonth),
      ],
    );
  }

  static pw.Widget _paymentSection(
      PaymentReceipt receipt) {
    final formatter =
        NumberFormat.currency(symbol: "₦");

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          "PAYMENT DETAILS",
          style: pw.TextStyle(
            fontSize: 16,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.Divider(),

        _row(
            "Energy Charge",
            formatter.format(
                receipt.energyCharge)),

        _row(
            "Fixed Charge",
            formatter.format(
                receipt.fixedCharge)),

        _row(
            "VAT",
            formatter.format(
                receipt.vat)),

        _row(
            "Arrears",
            formatter.format(
                receipt.arrears)),

        pw.Divider(),

        _row(
          "TOTAL",
          formatter.format(receipt.totalAmount),
        ),

        pw.SizedBox(height: 20),

        _row(
            "Payment Method",
            receipt.paymentMethod),

        _row(
            "Receipt No",
            receipt.receiptNo),

        _row(
            "Reference",
            receipt.transactionReference),

        _row(
          "Payment Date",
          DateFormat(
                  "dd MMM yyyy, hh:mm a")
              .format(receipt.paymentDate),
        ),
      ],
    );
  }

  static pw.Widget _footer(
      PaymentReceipt receipt) {
    return pw.Center(
      child: pw.Column(
        children: [
          pw.Text(
            "Generated electronically by PowerPay.",
          ),
          pw.Text(
            "No signature required.",
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            "support@powerpay.ng",
          ),
          pw.Text(
            "www.powerpay.ng",
          ),
        ],
      ),
    );
  }

  static pw.Widget _row(
      String title,
      String value) {
    return pw.Padding(
      padding:
          const pw.EdgeInsets.symmetric(vertical: 5),
      child: pw.Row(
        children: [
          pw.Expanded(
            child: pw.Text(
              title,
              style: pw.TextStyle(
                fontWeight:
                    pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Text(value),
        ],
      ),
    );
  }

  static Future<void> shareReceipt(PaymentReceipt receipt,) async {
      final pdf = pw.Document();

      pdf.addPage(
        _buildReceiptPage(receipt),
      );

      final bytes = await pdf.save();

      final tempDir = await getTemporaryDirectory();

      final file = File(
        '${tempDir.path}/PowerPay_Receipt_${receipt.receiptNo}.pdf',
      );

      await file.writeAsBytes(bytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'PowerPay Payment Receipt',
        subject: 'PowerPay Receipt',
      );
    }


    static pw.Page _buildReceiptPage(PaymentReceipt receipt,) {
      return pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (context) {

          return pw.Column(
            children: [

              _header(),

              // White receipt card
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(14),

                decoration: pw.BoxDecoration(
                  color: PdfColors.white,
                  border: pw.Border.all(
                    color: PdfColors.grey300,
                  ),
                  borderRadius: const pw.BorderRadius.only(
                    bottomLeft: pw.Radius.circular(12),
                    bottomRight: pw.Radius.circular(12),
                  ),
                ),

                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [

                    _status(),

                    pw.SizedBox(height: 10),

                    _customerSection(receipt),

                    pw.SizedBox(height: 10),

                    _paymentSection(receipt),

                    pw.SizedBox(height: 12),

                    _footer(receipt),

                  ],
                ),
              ),

            ],
          );

        },
      );
    }
}
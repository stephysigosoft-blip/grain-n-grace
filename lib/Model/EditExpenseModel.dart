class EditExpense {
  final String? name;
  final String? creation;
  final String? modified;
  final String? modifiedBy;
  final String? owner;
  final int? docstatus;
  final String? namingSeries;
  final String? employee;
  final String? employeeName;
  final String? department;
  final String? expenseApprover;
  final String? approvalStatus;
  final bool? isPaid;
  final double? totalSanctionedAmount;
  final double? totalTaxesAndCharges;
  final double? totalAdvanceAmount;
  final double? grandTotal;
  final double? totalClaimedAmount;
  final double? totalAmountReimbursed;
  final String? postingDate;
  final String? payableAccount;
  final String? company;
  final String? costCenter;
  final String? status;
  final String? companyGstin;
  final bool? isOfficeVisit;
  String? route;
  String? mode;
  String? customer;
  final List<Expense>? expenses;

  EditExpense({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.namingSeries,
    this.employee,
    this.employeeName,
    this.department,
    this.expenseApprover,
    this.approvalStatus,
    this.isPaid,
    this.totalSanctionedAmount,
    this.totalTaxesAndCharges,
    this.totalAdvanceAmount,
    this.grandTotal,
    this.totalClaimedAmount,
    this.totalAmountReimbursed,
    this.postingDate,
    this.payableAccount,
    this.company,
    this.costCenter,
    this.status,
    this.companyGstin,
    this.isOfficeVisit,
    this.route,
    this.mode,
    this.customer,
    this.expenses,
  });

  factory EditExpense.fromJson(Map<String, dynamic> json) {
    var expensesList = json['expenses'] as List?;
    List<Expense>? expenses = expensesList != null
        ? expensesList.map((i) => Expense.fromJson(i)).toList()
        : null;

    return EditExpense(
      name: json['name'],
      creation: json['creation'],
      modified: json['modified'],
      modifiedBy: json['modified_by'],
      owner: json['owner'],
      docstatus: json['docstatus'],
      namingSeries: json['naming_series'],
      employee: json['employee'],
      employeeName: json['employee_name'],
      department: json['department'],
      expenseApprover: json['expense_approver'],
      approvalStatus: json['approval_status'],
      isPaid: json['is_paid'] == 1,
      totalSanctionedAmount: (json['total_sanctioned_amount'] as num?)?.toDouble(),
      totalTaxesAndCharges: (json['total_taxes_and_charges'] as num?)?.toDouble(),
      totalAdvanceAmount: (json['total_advance_amount'] as num?)?.toDouble(),
      grandTotal: (json['grand_total'] as num?)?.toDouble(),
      totalClaimedAmount: (json['total_claimed_amount'] as num?)?.toDouble(),
      totalAmountReimbursed: (json['total_amount_reimbursed'] as num?)?.toDouble(),
      postingDate: json['posting_date'],
      payableAccount: json['payable_account'],
      company: json['company'],
      costCenter: json['cost_center'],
      status: json['status'],
      companyGstin: json['company_gstin'],
      isOfficeVisit: json['is_office_visit'] == 1,
      route: json['route'],
      mode: json['mode'],
      customer:json['customer'] ,
      expenses: expenses,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'creation': creation,
      'modified': modified,
      'modified_by': modifiedBy,
      'owner': owner,
      'docstatus': docstatus,
      'naming_series': namingSeries,
      'employee': employee,
      'employee_name': employeeName,
      'department': department,
      'expense_approver': expenseApprover,
      'approval_status': approvalStatus,
      'is_paid': isPaid == true ? 1 : 0,
      'total_sanctioned_amount': totalSanctionedAmount,
      'total_taxes_and_charges': totalTaxesAndCharges,
      'total_advance_amount': totalAdvanceAmount,
      'grand_total': grandTotal,
      'total_claimed_amount': totalClaimedAmount,
      'total_amount_reimbursed': totalAmountReimbursed,
      'posting_date': postingDate,
      'payable_account': payableAccount,
      'company': company,
      'cost_center': costCenter,
      'status': status,
      'company_gstin': companyGstin,
      'is_office_visit': isOfficeVisit == true ? 1 : 0,
      "route":route,
      "mode":mode,
      "customer":customer,
      'expenses': expenses?.map((e) => e.toJson()).toList(),

    };
  }
}

class Expense {
  final String? name;
  final String? creation;
  final String? modified;
  final String? modifiedBy;
  final String? owner;
  final int? docstatus;
  final String? parent;
  final String? expenseDate;
  final String? expenseType;
  final String? defaultAccount;
  final double? amount;
  final double? sanctionedAmount;
  final String? costCenter;
  final String? from;
  final String? to;
  final double? kilometer;
  final double? fare;
  final String? attatch;

  Expense({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.parent,
    this.expenseDate,
    this.expenseType,
    this.defaultAccount,
    this.amount,
    this.sanctionedAmount,
    this.costCenter,
    this.from,
    this.to,
    this.kilometer,
    this.fare,
    this.attatch
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      name: json['name'],
      creation: json['creation'],
      modified: json['modified'],
      modifiedBy: json['modified_by'],
      owner: json['owner'],
      docstatus: json['docstatus'],
      parent: json['parent'],
      expenseDate: json['expense_date'],
      expenseType: json['expense_type'],
      defaultAccount: json['default_account'],
      amount: (json['amount'] as num?)?.toDouble(),
      sanctionedAmount: (json['sanctioned_amount'] as num?)?.toDouble(),
      costCenter: json['cost_center'],
      from: json['from'],
      to: json['to'],
      kilometer: json['kilometer'],
      fare: json['fare_per_kilometer'],
      attatch: json['attach'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'creation': creation,
      'modified': modified,
      'modified_by': modifiedBy,
      'owner': owner,
      'docstatus': docstatus,
      'parent': parent,
      'expense_date': expenseDate,
      'expense_type': expenseType,
      'default_account': defaultAccount,
      'amount': amount,
      'sanctioned_amount': sanctionedAmount,
      'cost_center': costCenter,
      'from': from,
      'to': to,
      'kilometer':kilometer,
      "fare_per_kilometer":fare,
      "attach":attatch
    };
  }
}

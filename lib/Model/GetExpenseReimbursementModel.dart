class GetExpenseClaim {
  String? name;
  String? creation;
  String? modified;
  String? modifiedBy;
  String? owner;
  int? docstatus;
  String? parent;
  String? parentfield;
  String? parenttype;
  int? idx;
  String? namingSeries;
  String? employee;
  String? employeeName;
  String? department;
  String? expenseApprover;
  String? approvalStatus;
  int? isPaid;
  double? totalSanctionedAmount;
  double? totalTaxesAndCharges;
  double? totalAdvanceAmount;
  double? grandTotal;
  double? totalClaimedAmount;
  double? totalAmountReimbursed;
  String? postingDate;
  String? vehicleLog;
  String? task;
  String? remark;
  String? title;
  String? emailId;
  String? company;
  String? modeOfPayment;
  String? clearanceDate;
  String? payableAccount;
  String? project;
  String? costCenter;
  String? status;
  String? amendedFrom;
  String? userTags;
  String? comments;
  String? assign;
  String? likedBy;
  String? deliveryTrip;
  String? companyGstin;
  int? isOfficeVisit;
  String? designation;
  String? route;
  String? customer;
  String? customTown;
  String? mode;

  GetExpenseClaim({
    this.name,
    this.creation,
    this.modified,
    this.modifiedBy,
    this.owner,
    this.docstatus,
    this.parent,
    this.parentfield,
    this.parenttype,
    this.idx,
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
    this.vehicleLog,
    this.task,
    this.remark,
    this.title,
    this.emailId,
    this.company,
    this.modeOfPayment,
    this.clearanceDate,
    this.payableAccount,
    this.project,
    this.costCenter,
    this.status,
    this.amendedFrom,
    this.userTags,
    this.comments,
    this.assign,
    this.likedBy,
    this.deliveryTrip,
    this.companyGstin,
    this.isOfficeVisit,
    this.designation,
    this.route,
    this.customer,
    this.customTown,
    this.mode,
  });

  factory GetExpenseClaim.fromJson(Map<String, dynamic> json) {
    return GetExpenseClaim(
      name: json['name'],
      creation: json['creation'],
      modified: json['modified'],
      modifiedBy: json['modified_by'],
      owner: json['owner'],
      docstatus: json['docstatus'],
      parent: json['parent'],
      parentfield: json['parentfield'],
      parenttype: json['parenttype'],
      idx: json['idx'],
      namingSeries: json['naming_series'],
      employee: json['employee'],
      employeeName: json['employee_name'],
      department: json['department'],
      expenseApprover: json['expense_approver'],
      approvalStatus: json['approval_status'],
      isPaid: json['is_paid'],
      totalSanctionedAmount: json['total_sanctioned_amount'],
      totalTaxesAndCharges: json['total_taxes_and_charges'],
      totalAdvanceAmount: json['total_advance_amount'],
      grandTotal: json['grand_total'],
      totalClaimedAmount: json['total_claimed_amount'],
      totalAmountReimbursed: json['total_amount_reimbursed'],
      postingDate: json['posting_date'],
      vehicleLog: json['vehicle_log'],
      task: json['task'],
      remark: json['remark'],
      title: json['title'],
      emailId: json['email_id'],
      company: json['company'],
      modeOfPayment: json['mode_of_payment'],
      clearanceDate: json['clearance_date'],
      payableAccount: json['payable_account'],
      project: json['project'],
      costCenter: json['cost_center'],
      status: json['status'],
      amendedFrom: json['amended_from'],
      userTags: json['_user_tags'],
      comments: json['_comments'],
      assign: json['_assign'],
      likedBy: json['_liked_by'],
      deliveryTrip: json['delivery_trip'],
      companyGstin: json['company_gstin'],
      isOfficeVisit: json['is_office_visit'],
      designation: json['designation'],
      route: json['route'],
      customer: json['customer'],
      customTown: json['custom_town'],
      mode: json['mode'],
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
      'parentfield': parentfield,
      'parenttype': parenttype,
      'idx': idx,
      'naming_series': namingSeries,
      'employee': employee,
      'employee_name': employeeName,
      'department': department,
      'expense_approver': expenseApprover,
      'approval_status': approvalStatus,
      'is_paid': isPaid,
      'total_sanctioned_amount': totalSanctionedAmount,
      'total_taxes_and_charges': totalTaxesAndCharges,
      'total_advance_amount': totalAdvanceAmount,
      'grand_total': grandTotal,
      'total_claimed_amount': totalClaimedAmount,
      'total_amount_reimbursed': totalAmountReimbursed,
      'posting_date': postingDate,
      'vehicle_log': vehicleLog,
      'task': task,
      'remark': remark,
      'title': title,
      'email_id': emailId,
      'company': company,
      'mode_of_payment': modeOfPayment,
      'clearance_date': clearanceDate,
      'payable_account': payableAccount,
      'project': project,
      'cost_center': costCenter,
      'status': status,
      'amended_from': amendedFrom,
      '_user_tags': userTags,
      '_comments': comments,
      '_assign': assign,
      '_liked_by': likedBy,
      'delivery_trip': deliveryTrip,
      'company_gstin': companyGstin,
      'is_office_visit': isOfficeVisit,
      'designation': designation,
      'route': route,
      'customer': customer,
      'custom_town': customTown,
      'mode': mode,
    };
  }
}

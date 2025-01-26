class CheckOrderResponseDto {
  String status;

  CheckOrderResponseDto({required this.status});

  factory CheckOrderResponseDto.fromJson(Map<String, dynamic> json) {
    return CheckOrderResponseDto(status: json['status']);
  }
}

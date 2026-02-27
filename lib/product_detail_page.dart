// 받아올 이미지
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

// 두번째 화면 위젯의 본체
// 직접 ui를 그리지 않고 자신의 (상태)를 넘겨 준다.
class ProductDetailPage extends StatefulWidget{

  /// 전달받을 값을 저장할 변수
  final String name;
  final String price;
  final String image;
  final String desc;

  ProductDetailPage({/// 생성자 - 값ㅇ,ㄹ 빋이사 뱐수에 저장
    required this.name,
    required this.price,
    required this.image,
    required this.desc,
});
  @override
  // 상태는 _ProductDetailPageState가 관리한다고 선언하는 과정
  State<ProductDetailPage> createState() =>_ProductDetailPageState();
}

// 실제 ui와 상태를 관리하는 곳
class _ProductDetailPageState extends State<ProductDetailPage>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: Text('상품 상세'),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 상품 이미지
            Image.network(
              widget.image,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),

            ///  상품 정보 영역
            Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ///상품명
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8,),

                    //가격
                    Text(
                      widget.price,
                      style: TextStyle(
                        fontSize: 20
                      ),
                    ),

                    SizedBox(height: 8,),
                    Divider(),
                    SizedBox(height: 8,),

                    Text(
                      widget.desc,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        height: 1.5,
                      ),
                    ),

                ]
              )
            )
          ]
        )
      )
    );
  }
}

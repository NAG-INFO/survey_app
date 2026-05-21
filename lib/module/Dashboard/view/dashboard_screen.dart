import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:survey_app/module/Dashboard/controller/dashboard_controller.dart';
import 'package:survey_app/module/MenuScreen/view/side_menu_screen.dart';
import 'package:survey_app/navigations/route_navigation.dart';
import 'package:survey_app/utils/globals.dart';


class dashboardView extends StatelessWidget {
  const dashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(
      builder: (controller) {
        return WillPopScope(
          onWillPop: () async {
            return true;
          },
          child: Container(
            color: Colors.white,
            padding: const EdgeInsets.only(top: 10),
            child: SafeArea(
              child: Scaffold(
                key: controller.scaffoldKey,
                backgroundColor: Colors.white,
                drawerEnableOpenDragGesture: false,
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      controller.surveryor_id == null || (controller.surveryor_id != null && controller.surveryor_id.toString() == nativeUserId.toString()) ? Text(
                        'Welcome',
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ) : Container(),
                      Text(
                        controller.userName,
                        style: const TextStyle(
                          fontSize: 25,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  leading: IconButton(
                    icon: const Icon(Icons.menu, color: Colors.black, size: 40),
                    onPressed: () {
                      controller.scaffoldKey.currentState!.openDrawer();
                    },
                  ),
                ),
                drawer: MenuScreen(),
                body: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0,horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 7),
                        Card(
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30.0),
                            child: SizedBox(
                              width: 340,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: Get.width,
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(10),
                                    child: const Text(
                                      'Assigned Constituencies',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    alignment: Alignment.topLeft,
                                    padding: const EdgeInsets.only(bottom: 30),
                                    child: Wrap(
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      alignment: WrapAlignment.start,
                                      spacing:10,
                                      runSpacing: 10,
                                      children: List.generate(
                                        controller.constituencies.length,
                                            (index) => Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: controller.getRandomLightColor(),
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            controller.constituencies[index],
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 180,
                                child: Card(
                                  elevation: 2,
                                  color: const Color(0xFFE6E9F9), // Light blue
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.dashboardDetailsResponse.data?.completedToday.toString() ?? "0",
                                          style: const TextStyle(
                                            fontSize: 50,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        const Text(
                                          'Completed\nToday',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SizedBox(
                                height: 180,
                                child: Card(
                                  elevation: 2,
                                  color: const Color(0xFFE5F9E0), // Light blue
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 10),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.dashboardDetailsResponse.data?.totalSurveys.toString() ?? "0",
                                          style: const TextStyle(
                                            fontSize: 50,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                        const Text(
                                          'Total Surveys Completed has on Today',
                                          style: TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 13),
                        SurveyBarChart(controller),
                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),
                bottomNavigationBar: controller.surveryor_id == null || (controller.surveryor_id != null && controller.surveryor_id.toString() == nativeUserId.toString()) ? Container(
                  width: double.infinity,
                  height: 50,
                  margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 10),
                  child: ElevatedButton(
                    onPressed: (){
                      Get.toNamed(RouteName.SURVEY_SELECT_ROUTE);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'Start Survey',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ) : null,
              ),
            ),
          ),
        );
      }
    );
  }

  Widget SurveyBarChart (DashboardController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0XFFF8F8F8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Survey Daily Report',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.6,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barChartHeight = constraints.maxHeight;
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 130,
                        barTouchData: BarTouchData(
                          enabled: false,
                          touchTooltipData: BarTouchTooltipData(
                            tooltipBgColor: Colors.transparent,
                            tooltipPadding: EdgeInsets.zero,
                            tooltipMargin: 0,
                            getTooltipItem: (group, groupIndex, rod, rodIndex) => null,
                          ),
                        ),
                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                final index = value.toInt();
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  space: 6,
                                  child: Text(controller.dateKeys[index], style: const TextStyle(fontSize: 10)),
                                );
                              },
                            ),
                          ),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: List.generate(controller.surveyValues.length, (index) {
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: controller.surveyValues[index].toDouble(),
                                color: Colors.blue[100],
                                width: 24,
                                rodStackItems: [],
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ],
                            showingTooltipIndicators: [0],
                            barsSpace: 4,
                          );
                        }),
                      ),
                    ),
                    // Position values inside bars
                    // Custom Positioned labels over bars
                   /*   ...List.generate(controller.surveyValues.length, (index) {
                        final value = controller.surveyValues[index];
                        if (value == 0) return const SizedBox();

                        final barHeight = (value / 130) * barChartHeight;

                        final totalBars = controller.surveyValues.length;
                        final barWidth = 24.0;
                        final spacing = (constraints.maxWidth - (totalBars * barWidth)) / (totalBars + 1);

                        final leftPosition =
                            spacing + index * (barWidth + spacing) + (barWidth / 2) - 5;

                        return Positioned(
                          bottom: barHeight + 20, // slightly above bar
                          left: leftPosition,
                          child: RotatedBox(
                            quarterTurns: 3,
                            child: Text(
                              '$value',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        );
                      }),*/
                    ...List.generate(controller.surveyValues.length, (index) {
                final value = controller.surveyValues[index];
                if (value == 0) return const SizedBox();

                final barHeight = ((value + 2) / 130) * (barChartHeight);

                final totalBars = controller.surveyValues.length;
                final barWidth = 24.0;

                final spacing =
                (constraints.maxWidth - (totalBars * barWidth)) / (totalBars + 1);

                final leftPosition =
                spacing + index * (barWidth + spacing);

                return Positioned(
                bottom: barHeight + 20,
                left: leftPosition,
                width: barWidth, // 👈 IMPORTANT
                child: RotatedBox(
                quarterTurns: 3,
                child: Center( // 👈 ensures perfect centering
                child: Text(
                '$value',
                style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
                ),
                ),
                ),
                ),
                );
                })
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

Widget timeWidget () {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Container(
          width: Get.width *0.3,
          height: Get.height *0.095,
          decoration: BoxDecoration(
            color: Color(0xFFE6EBFF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '15:30',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.access_time, size: 20, color: Colors.black54),
                  SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Average \n Time', style: TextStyle(fontSize: 14, color: Colors.black87)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // Lowest Time Card
        Container(
          width: Get.width *0.3,
          height: Get.height *0.095,
//        padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFE6EBFF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '11:10',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.timer_outlined, size: 20, color: Colors.black54),
                  SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Lowest\nTime', style: TextStyle(fontSize: 14, color: Colors.black87)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // Highest Time Card
        Container(
          width: Get.width *0.3,
          height: Get.height *0.095,
          // padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Color(0xFFE6EBFF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '25:30',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.schedule, size: 20, color: Colors.black54),
                  SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Highest\nTime', style: TextStyle(fontSize: 14, color: Colors.black87)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/*class SurveyBarChart extends StatelessWidget {

  // final List<int> values = [119, 119, 79, 37, 92, 90, 79, 25, 119];
  // final List<String> labels = [
  //   'Mar 1', 'Mar 2', 'Mar 3', 'Mar 4', 'Mar 5', 'Mar 6', 'Mar 7', 'Mar 8', 'Mar 9'
  // ];

  SurveyBarChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0XFFF8F8F8),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Survey Daily Report',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          AspectRatio(
            aspectRatio: 1.6,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final barChartHeight = constraints.maxHeight;
                return Stack(
                  children: [
                    BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 130,
                        barTouchData: BarTouchData(
                          enabled: false,
                          touchTooltipData: BarTouchTooltipData(
                            tooltipBgColor: Colors.transparent,
                            tooltipPadding: EdgeInsets.zero,
                            tooltipMargin: 0,
                            getTooltipItem: (group, groupIndex, rod, rodIndex) => null,
                          ),
                        ),
                        titlesData: FlTitlesData(
                          leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                final index = value.toInt();
                                return SideTitleWidget(
                                  axisSide: meta.axisSide,
                                  space: 6,
                                  child: Text(labels[index], style: const TextStyle(fontSize: 12)),
                                );
                              },
                            ),
                          ),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: List.generate(values.length, (index) {
                          return BarChartGroupData(
                            x: index,
                            barRods: [
                              BarChartRodData(
                                toY: values[index].toDouble(),
                                color: Colors.blue[100],
                                width: 24,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ],
                            showingTooltipIndicators: [0],
                            barsSpace: 4,
                          );
                        }),
                      ),
                    ),
                    // Position values inside bars
                    Positioned.fill(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(values.length, (index) {
                          final barHeight = (values[index] / 130) * barChartHeight;
                          return Container(
                            width: 24,
                            alignment: Alignment.bottomCenter,
                            margin: const EdgeInsets.only(bottom: 6),
                            child: Padding(
                              padding: EdgeInsets.only(bottom: barHeight * 0.5),
                              child: RotatedBox(
                                quarterTurns: 3,
                                child: Text(
                                  values[index].toString(),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}*/



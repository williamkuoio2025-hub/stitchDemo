
@Component
struct StatisticsScreen {
  build() {
    Column() {
      // Header
      Row() {
        Image($r('app.media.ic_back'))
          .width(24)
          .height(24)
        Text('Statistics')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Image($r('app.media.ic_calendar'))
          .width(24)
          .height(24)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ left: 16, right: 16, top: 10, bottom: 10 })

      // Total Balance
      Column() {
        Text('Total Balance')
          .fontSize(16)
          .fontColor('#999')
        Text('$14,235.80')
          .fontSize(36)
          .fontWeight(FontWeight.Bold)
        Row() {
          Image($r('app.media.ic_trending_up'))
            .width(16)
            .height(16)
          Text('+2.4%')
            .fontSize(14)
            .fontColor('#00C853')
        }
        .backgroundColor('#E0F2F1')
        .padding({ left: 8, right: 8, top: 4, bottom: 4 })
        .borderRadius(12)
      }
      .alignItems(HorizontalAlign.Center)
      .margin({ top: 20 })

      // Chart
      Column() {
        // Placeholder for the chart
        Text('Chart will be here')
          .fontSize(16)
      }
      .height(150)
      .width('100%')
      .backgroundColor('#F5F5F5')
      .justifyContent(FlexAlign.Center)
      .margin({ top: 20 })

      // Spending
      Column() {
        Row() {
          Text('Spending')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
          Text('Weekly')
            .fontSize(14)
            .fontColor('#359EFF')
            .padding({ left: 12, right: 12, top: 6, bottom: 6 })
            .backgroundColor('#F0F4FF')
            .borderRadius(12)
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .padding(16)

        // Placeholder for the donut chart and legend
        Row() {
          Text('Donut chart and legend here')
            .fontSize(16)
        }
        .width('100%')
        .height(150)
        .backgroundColor('#F5F5F5')
        .justifyContent(FlexAlign.Center)
        .margin({ top: 10 })
      }
      .backgroundColor('#FFFFFF')
      .borderRadius(20)
      .margin({ top: 20, left: 16, right: 16 })

      // Categories
      Column() {
        Row() {
          Text('Categories')
            .fontSize(20)
            .fontWeight(FontWeight.Bold)
          Text('See All')
            .fontSize(14)
            .fontColor('#359EFF')
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
        .padding(16)

        // Placeholder for category list
        Column() {
          Text('Category list will be here')
            .fontSize(16)
        }
        .width('100%')
        .height(200)
        .backgroundColor('#F5F5F5')
        .justifyContent(FlexAlign.Center)
        .margin({ top: 10 })
      }
      .backgroundColor('#FFFFFF')
      .borderRadius(20)
      .margin({ top: 20, left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F7F8')
  }
}

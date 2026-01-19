
@Component
struct AccountsWalletScreen {
  build() {
    Column() {
      // Header
      Row() {
        Column() {
          Text('Wallet')
            .fontSize(34)
            .fontWeight(FontWeight.Bold)
          Text('Total Liquidity')
            .fontSize(16)
            .fontColor('#999')
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)

        // Profile Image Placeholder
        Circle({ width: 48, height: 48 })
          .fill('#E0E0E0')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ left: 24, right: 24, top: 50, bottom: 20 })

      // Balance
      Column() {
        Text('$42,593.00')
          .fontSize(40)
          .fontWeight(FontWeight.Bold)
        Row() {
          // Placeholder for trending up icon
          Circle({width: 16, height: 16}).fill('#4CAF50').margin({right: 8})
          Text('+2.4% this month')
            .fontSize(14)
            .fontColor('#4CAF50')
        }
        .backgroundColor('#DCEDC8')
        .padding({ left: 12, right: 12, top: 6, bottom: 6 })
        .borderRadius(16)
        .margin({ top: 8 })
      }
      .alignItems(HorizontalAlign.Start)
      .width('100%')
      .padding({ left: 24, right: 24 })

      Scroll() {
        Column({space: 20}) {
          // My Cards
          this.MyCards()

          // Accounts
          this.Accounts()
        }.padding({top: 30, bottom: 120, left: 24, right: 24})
      }
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f7f8')
  }

  @Builder
  MyCards() {
    Column() {
      Row() {
        Text('My Cards')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
        Text('See All')
          .fontSize(14)
          .fontColor('#999')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 16 })

      // Cards Row
      Scroll() {
        Row({ space: 16 }) {
          // Card 1
          Column() {
            Text('VISA').fontSize(18).fontWeight(FontWeight.Bold).fontColor(Color.White)
            Text('**** 4829').fontSize(14).fontColor(Color.White).opacity(0.7)
            Text('$12,450.00').fontSize(22).fontWeight(FontWeight.Bold).fontColor(Color.White).margin({top: 10})
          }
          .width(280)
          .height(160)
          .backgroundColor('#8B7E6F')
          .borderRadius(20)
          .padding(24)
          .alignItems(HorizontalAlign.Start)

          // Card 2
          Column() {
            Text('Mastercard').fontSize(18).fontWeight(FontWeight.Bold).fontColor('#333')
             Text('**** 8821').fontSize(14).fontColor('#333').opacity(0.7)
            Text('$3,143.50').fontSize(22).fontWeight(FontWeight.Bold).fontColor('#333').margin({top: 10})
          }
          .width(280)
          .height(160)
          .backgroundColor('#D6CDC2')
          .borderRadius(20)
          .padding(24)
          .alignItems(HorizontalAlign.Start)
        }
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
    }
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  Accounts() {
    Column() {
      Text('Accounts')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .margin({ bottom: 16 })
        .alignSelf(ItemAlign.Start)

      Column({ space: 12 }) {
        this.AccountItem({
          iconPlaceholder: true,
          title: 'Main Savings',
          subtitle: 'Chase Bank • Savings',
          amount: '$24,500.00',
          change: '+ $150.00',
          changeColor: '#4CAF50'
        })
        this.AccountItem({
          iconPlaceholder: true,
          title: 'Travel Fund',
          subtitle: 'Ally Bank • Checking',
          amount: '$2,500.00',
          change: 'Last updated 2h ago',
          changeColor: '#999'
        })
        this.AccountItem({
          iconPlaceholder: true,
          title: 'Crypto Wallet',
          subtitle: 'Coinbase • BTC',
          amount: '$8,240.50',
          change: '- 1.2%',
          changeColor: '#F44336'
        })
         this.AccountItem({
          iconPlaceholder: true,
          title: 'Euro Account',
          subtitle: 'Revolut • EUR',
          amount: '€1,200.00',
          change: '',
          changeColor: ''
        })
      }
    }
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  AccountItem(params: {
    iconPlaceholder: boolean,
    title: string,
    subtitle: string,
    amount: string,
    change: string,
    changeColor: string
  }) {
    Row() {
      Row({ space: 16 }) {
        Circle({ width: 48, height: 48 }).fill('#E0E0E0')
        Column({ space: 4 }) {
          Text(params.title).fontWeight(FontWeight.Bold)
          Text(params.subtitle).fontSize(12).fontColor('#999')
        }
        .alignItems(HorizontalAlign.Start)
      }
      .layoutWeight(1)

      Column({ space: 4 }) {
        Text(params.amount).fontWeight(FontWeight.Bold)
        if(params.change) {
           Text(params.change).fontSize(12).fontColor(params.changeColor)
        }
      }
      .alignItems(HorizontalAlign.End)
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(20)
  }
}

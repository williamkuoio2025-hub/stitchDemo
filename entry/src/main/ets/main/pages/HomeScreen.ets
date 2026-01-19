
@Component
struct HomeScreen {
  build() {
    Column() {
      // Header
      Row() {
        Column({ space: 4 }) {
          Text('Welcome back,')
            .fontSize(14)
            .fontColor('#8C7F70')
          Text('Isabella')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
        }
        .alignItems(HorizontalAlign.Start)

        // Profile image placeholder
        Circle({ width: 44, height: 44 }).fill('#B8AFA3')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .padding({ left: 24, right: 24, top: 50, bottom: 20 })

      Scroll() {
        Column({ space: 30 }) {
          // Balance Card
          this.BalanceCard()

          // Today's Transactions
          this.TodaysTransactions()
        }
        .padding({ left: 24, right: 24, bottom: 120 })
      }
      .scrollBar(BarState.Off)

    }
    .width('100%')
    .height('100%')
    .backgroundColor('#f5f7f8')
  }

  @Builder
  BalanceCard() {
    Column() {
      Row() {
        Text('Total Balance')
          .fontSize(14)
          .fontColor(Color.White)
          .opacity(0.8)
        Text('...').fontColor(Color.White)
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 8 })

      Text('$12,450.80')
        .fontSize(36)
        .fontWeight(FontWeight.Bold)
        .fontColor(Color.White)
        .margin({ bottom: 24 })
        .alignSelf(ItemAlign.Start)

      Row({ space: 16 }) {
        this.IncomeExpenseRow({ type: 'Income', amount: '$4,250' })
        this.IncomeExpenseRow({ type: 'Expense', amount: '$1,120' })
      }
    }
    .padding(24)
    .backgroundColor('#B8AFA3')
    .borderRadius(30)
  }

  @Builder
  IncomeExpenseRow(params: { type: string, amount: string }) {
    Row({ space: 12 }) {
      Row() {
        // Arrow icon placeholder
        Text(params.type === 'Income' ? '^' : 'v').fontColor(Color.White)
      }
      .width(32)
      .height(32)
      .borderRadius(16)
      .backgroundColor('rgba(255,255,255,0.2)')
      .justifyContent(FlexAlign.Center)

      Column({ space: 4 }) {
        Text(params.type)
          .fontSize(12)
          .fontColor(Color.White)
          .opacity(0.8)
        Text(params.amount)
          .fontSize(14)
          .fontWeight(FontWeight.Bold)
          .fontColor(Color.White)
      }
      .alignItems(HorizontalAlign.Start)
    }
    .padding(12)
    .backgroundColor('rgba(255,255,255,0.2)')
    .borderRadius(20)
    .layoutWeight(1)
  }

  @Builder
  TodaysTransactions() {
    Column() {
      Row() {
        Text('Today')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
        Text('See all')
          .fontSize(14)
          .fontColor('#8C7F70')
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween)
      .margin({ bottom: 16 })

      Column({ space: 12 }) {
        this.TransactionItem({
          category: 'Grocery Market',
          details: 'Food & Drinks',
          amount: '- $124.50',
          isExpense: true
        })
        this.TransactionItem({
          category: 'Freelance Project',
          details: 'Design Service',
          amount: '+ $850.00',
          isExpense: false
        })
        this.TransactionItem({
          category: 'Morning Coffee',
          details: 'Food & Drinks',
          amount: '- $4.50',
          isExpense: true
        })
        this.TransactionItem({
          category: 'Cinema Ticket',
          details: 'Entertainment',
          amount: '- $24.00',
          isExpense: true
        })
      }
    }
  }

  @Builder
  TransactionItem(params: { category: string, details: string, amount: string, isExpense: boolean }) {
    Row() {
      Row({ space: 16 }) {
        // Icon placeholder
        Circle({ width: 48, height: 48 }).fill('#F5F5F5')
        Column({ space: 4 }) {
          Text(params.category).fontWeight(FontWeight.Bold)
          Text(params.details).fontSize(12).fontColor('#8C7F70')
        }
        .alignItems(HorizontalAlign.Start)
      }
      .layoutWeight(1)

      Text(params.amount)
        .fontWeight(FontWeight.Bold)
        .fontColor(params.isExpense ? '#A97878' : '#7A9E7E')
    }
    .width('100%')
    .padding(16)
    .backgroundColor(Color.White)
    .borderRadius(20)
  }
}

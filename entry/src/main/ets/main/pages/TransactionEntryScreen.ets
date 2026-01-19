
@Component
struct TransactionEntryScreen {
  @State amount: string = '124.50'
  @State selectedCategory: string = 'Food'

  build() {
    Column() {
      // Top Toggle
      Row() {
        Text('Expense')
          .padding({ left: 30, right: 30, top: 12, bottom: 12 })
          .backgroundColor('#359EFF')
          .fontColor(Color.White)
          .borderRadius(20)
        Text('Income')
          .padding({ left: 30, right: 30, top: 12, bottom: 12 })
          .fontColor('#5D544C')
      }
      .backgroundColor('#FFFFFF')
      .borderRadius(22)
      .padding(4)
      .margin({ top: 60 })

      // Amount Display
      Column() {
        Text('Amount')
          .fontSize(14)
          .fontColor('#A69C92')
          .margin({ bottom: 8 })
          .letterSpacing(2)
        Row() {
          Text('$')
            .fontSize(30)
            .fontColor('#A69C92')
          Text(this.amount)
            .fontSize(60)
            .fontWeight(FontWeight.Bold)
        }
      }
      .margin({ top: 40, bottom: 40 })

      // Categories
      Scroll() {
        Row({ space: 12 }) {
          this.CategoryButton({ label: 'Food', icon: 'lunch_dining', selected: this.selectedCategory === 'Food' })
          this.CategoryButton({ label: 'Transport', icon: 'directions_car', selected: this.selectedCategory === 'Transport' })
          this.CategoryButton({ label: 'Shopping', icon: 'shopping_bag', selected: this.selectedCategory === 'Shopping' })
          this.CategoryButton({ label: 'Fun', icon: 'movie', selected: this.selectedCategory === 'Fun' })
          this.CategoryButton({ label: 'Bills', icon: 'receipt_long', selected: this.selectedCategory === 'Bills' })
        }
        .padding({ left: 24, right: 24 })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)

      // Keypad
      Grid() {
        GridItem() { this.KeypadButton({ text: '1' }) }
        GridItem() { this.KeypadButton({ text: '2' }) }
        GridItem() { this.KeypadButton({ text: '3' }) }
        GridItem() { this.KeypadButton({ text: '4' }) }
        GridItem() { this.KeypadButton({ text: '5' }) }
        GridItem() { this.KeypadButton({ text: '6' }) }
        GridItem() { this.KeypadButton({ text: '7' }) }
        GridItem() { this.KeypadButton({ text: '8' }) }
        GridItem() { this.KeypadButton({ text: '9' }) }
        GridItem() { this.KeypadButton({ text: '.' }) }
        GridItem() { this.KeypadButton({ text: '0' }) }
        GridItem() { this.KeypadButton({ text: 'backspace', isIcon: true }) }
      }
      .columnsTemplate('1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr 1fr 1fr')
      .columnsGap(20)
      .rowsGap(20)
      .padding(24)
      .margin({ top: 20 })
      .flexGrow(1)


    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F0EBE5')
  }

  @Builder
  CategoryButton(params: { label: string, icon: string, selected: boolean }) {
    Column({ space: 8 }) {
      // Icon placeholder
      Text(params.icon)
        .fontSize(10)
      Text(params.label).fontSize(12)
    }
    .width(80)
    .height(96)
    .backgroundColor(params.selected ? '#359EFF' : Color.White)
    .fontColor(params.selected ? Color.White : '#A69C92')
    .borderRadius(20)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      this.selectedCategory = params.label
    })
  }

  @Builder
  KeypadButton(params: { text: string, isIcon?: boolean }) {
    Row() {
      if (params.isIcon) {
        // Icon placeholder
        Text(params.text).fontSize(10)
      } else {
        Text(params.text)
          .fontSize(24)
          .fontWeight(FontWeight.Medium)
      }
    }
    .height(60)
    .borderRadius(30)
    .backgroundColor(Color.White)
    .justifyContent(FlexAlign.Center)
    .onClick(() => {
      if (params.text === 'backspace') {
        this.amount = this.amount.slice(0, -1)
      } else {
        this.amount += params.text
      }
    })
  }
}

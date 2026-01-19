
@Component
struct BottomNavBar {
  @Link selectedIndex: number
  onTabChange: (index: number) => void

  build() {
    Row() {
      this.NavItem({ index: 0, label: 'Home' })
      this.NavItem({ index: 1, label: 'Stats' })
      this.NavItem({ index: 2, label: 'Add' }) // This will be the floating action button
      this.NavItem({ index: 3, label: 'Wallet' })
      this.NavItem({ index: 4, label: 'Profile' })
    }
    .width('100%')
    .height(80)
    .backgroundColor(Color.White)
    .borderRadius({ topLeft: 20, topRight: 20 })
    .position({ x: 0, y: '90%' })
    .shadow({ radius: 10, color: '#00000020' })
    .justifyContent(FlexAlign.SpaceAround)
  }

  @Builder
  NavItem(params: { index: number, label: string }) {
    Column({ space: 4 }) {
      // Icon placeholder
      Text(params.label)
        .fontColor(this.selectedIndex === params.index ? '#359EFF' : '#999')
      if (this.selectedIndex === params.index) {
        Circle({ width: 6, height: 6 }).fill('#359EFF')
      }
    }
    .onClick(() => this.onTabChange(params.index))
  }
}

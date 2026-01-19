
import { HomeScreen } from './HomeScreen'
import { StatisticsScreen } from './StatisticsScreen'
import { AccountsWalletScreen } from './AccountsWalletScreen'
import { TransactionEntryScreen } from './TransactionEntryScreen'
import { SettingsProfileScreen } from './SettingsProfileScreen'
import { BottomNavBar } from './BottomNavBar'

@Component
struct MainContainer {
  @State selectedIndex: number = 0

  build() {
    Column() {
      Stack() {
        if (this.selectedIndex === 0) {
          HomeScreen()
        } else if (this.selectedIndex === 1) {
          StatisticsScreen()
        } else if (this.selectedIndex === 2) {
          // Placeholder for the floating action button
          TransactionEntryScreen()
        } else if (this.selectedIndex === 3) {
          AccountsWalletScreen()
        } else {
          SettingsProfileScreen()
        }

        BottomNavBar({ selectedIndex: this.selectedIndex, onTabChange: (index) => this.selectedIndex = index })
      }
    }
  }
}

use qtbridge::QApp;

fn main() {
/*   qtbridge::include_bytes_qml!(
    "lucide_assets/icons
     "icons"
*/
    QApp::new()
        .load_qml(include_bytes!("Main.qml"))
        .run();
}

use qtbridge::QApp;

fn main() {
   qtbridge::include_bytes_qml!(
    "../third_party/lucide/icons",
    "icons"
);
    QApp::new()
        .load_qml(include_bytes!("Main.qml"))
        .run();
}

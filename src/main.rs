mod lucide_assets;

use qtbridge::QApp;

fn main() {
    lucide_assets::register();

    QApp::new()
        .load_qml(include_bytes!("Main.qml"))
        .run();
}

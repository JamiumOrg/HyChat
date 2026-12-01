mod assets;

use qtbridge::QApp;

fn main() {
    assets::register();
    QApp::new().load_qml(include_bytes!("Main.qml")).run();
}

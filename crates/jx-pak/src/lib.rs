//! XPack (`.pak`) reader compatible with `KPakList` / `XPackFile`.

mod id;
mod pak;
mod ucl;

pub use id::file_name_to_id;
pub use pak::{open_pak, read_first, read_package_list, PakFile, PackageList};

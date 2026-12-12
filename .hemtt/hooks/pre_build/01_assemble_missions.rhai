// Fills the addon folder of every preset in _tools/_presets.json with the mission code from src,
// its mission.sqm from Missionbasefiles and its preset values. HEMTT then lints and packs the addons.
// Nothing is written to the addons folder on disk, HEMTT_VFS only exists in memory.
//
// hemtt build also writes each mission as a folder to build/<mission>.<map>. Hooks run on one thread and writing
// files is slow on Windows, so only files that changed are written and files that are gone from src are removed.
//
// HEMTT turns stringtable.xml into stringtable.bin, and nothing confirms that the game reads that file in a
// mission. It skips the file when a key has no Original or English text, so the packed copy gets such a key.
//
// hemtt check fills the first preset only, as the code is the same in all of them. The check works on a
// copy that is changed in three ways, always on the same line so reported line numbers stay correct:
//   - description.ext is copied to description_check.ext, as addon.toml excludes the original
//   - "import X;" becomes "class X;" and unquoted expressions get quotes, as HEMTT can not read them
//   - the warning about spaces in macro arguments is turned off, as AGENTS.md asks for those spaces

fn set_variable(text, name, value) {
    let lines = text.split("\n");
    let literal = if type_of(value) == "string" { "\"" + value + "\"" } else { value.to_string() };
    let found = false;
    for (line, index) in lines {
        if line.starts_with(name + " = ") {
            let ending = if line.ends_with("\r") { "\r" } else { "" };
            lines[index] = name + " = " + literal + ";" + ending;
            found = true;
        }
    }
    if !found {
        throw "Variable " + name + " not found in the mission configuration";
    }
    join_lines(lines)
}

fn join_lines(lines) {
    let text = "";
    for (line, index) in lines {
        if index > 0 {
            text += "\n";
        }
        text += line;
    }
    text
}

fn original_range(text, key) {
    let start = text.index_of("<Key ID=\"" + key + "\">");
    if start < 0 {
        throw "Key " + key + " not found in stringtable.xml";
    }
    let from = text.index_of("<Original>", start) + "<Original>".len();
    #{ from: from, to: text.index_of("</Original>", from) }
}

fn set_title(text, map) {
    let version = original_range(text, "STR_MISSION_VERSION");
    let version = text.sub_string(version.from, version.to - version.from);
    let title = original_range(text, "STR_MISSION_TITLE");
    text.sub_string(0, title.from) + "CTI 34 KP Liberation " + map + " " + version + text.sub_string(title.to)
}

fn keep_xml(text) {
    let end = text.index_of("</Package>");
    text.sub_string(0, end) + "    <Key ID=\"STR_KPLIB_KEEP_XML\"><German>-</German></Key>\n    " + text.sub_string(end)
}

fn readable_line(line) {
    let code = line;
    code.trim();
    if code.starts_with("import ") {
        return "class " + code.sub_string(7);
    }
    let split = code.index_of(" = ");
    if split < 0 || code.starts_with("#") || code.starts_with("//") || !code.ends_with(";") || code.index_of("[]") >= 0 {
        return line;
    }
    let value = code.sub_string(split + 3, code.len() - split - 4);
    if value.contains("\"") || value.contains(";") || (!value.contains(" ") && "0123456789-.".contains(value.sub_string(0, 1))) {
        return line;
    }
    line.sub_string(0, line.index_of(" = ")) + " = \"" + value + "\";"
}

fn allow_padded_arguments(text) {
    let lines = text.split("\n");
    let after_header = !text.starts_with("/*");
    for (line, index) in lines {
        let code = line;
        code.trim();
        if code == "*/" {
            after_header = true;
        } else if code == "" && after_header {
            lines[index] = "#pragma hemtt suppress pw3_padded_arg config";
            return join_lines(lines);
        }
    }
    text
}

fn make_readable(folder) {
    for entry in folder.list() {
        if entry.is_dir() {
            make_readable(entry);
        } else if entry.file_ext() == "sqf" {
            let text = allow_padded_arguments(entry.open_file().read());
            entry.create_file().write(text);
        } else if entry.file_ext() == "hpp" || entry.file_name() == "description_check.ext" {
            let lines = entry.open_file().read().split("\n");
            for (line, index) in lines {
                lines[index] = readable_line(line);
            }
            let text = join_lines(lines);
            entry.create_file().write(text);
        }
    }
}

fn fill(target, source, sqm, files) {
    for entry in source.list() {
        let name = entry.file_name();
        if name != "mission.sqm" {
            entry.copy(target.join(name));
        }
    }
    sqm.copy(target.join("mission.sqm"));
    for name in files.keys() {
        target.join(name).create_file().write(files[name]);
    }
}

fn read_tree(folder) {
    let tree = #{ folders: #{}, texts: #{}, binaries: #{} };
    for entry in folder.list() {
        let name = entry.file_name();
        if entry.is_dir() {
            tree.folders[name] = read_tree(entry);
        } else if entry.file_ext() == "paa" || entry.file_ext() == "ogg" {
            tree.binaries[name] = entry;
        } else if name != "mission.sqm" {
            tree.texts[name] = entry.open_file().read();
        }
    }
    tree
}

fn remove(entry) {
    if entry.is_dir() {
        entry.remove_dir_all();
    } else {
        entry.remove_file();
    }
    if entry.exists() {
        throw "Could not remove " + entry + ", is the mission open in the game?";
    }
}

fn update(folder, tree) {
    folder.create_dir_all();
    let current = #{};
    for entry in folder.list() {
        let name = entry.file_name();
        if name in tree.texts && entry.is_file() {
            current[name] = entry.open_file().read();
        } else if !(name in tree.folders && entry.is_dir()) {
            remove(entry);
        }
    }
    for name in tree.texts.keys() {
        if !(name in current) || current[name] != tree.texts[name] {
            folder.join(name).create_file().write(tree.texts[name]);
        }
    }
    for name in tree.binaries.keys() {
        tree.binaries[name].copy(folder.join(name));
    }
    for name in tree.folders.keys() {
        update(folder.join(name), tree.folders[name]);
    }
}

if HEMTT.mode() != "check" && HEMTT.mode() != "build" {
    throw "Only hemtt check and hemtt build work for this project";
}

let presets = parse_json("{\"list\":" + HEMTT_RFS.join("_tools").join("_presets.json").open_file().read() + "}").list;
let check = HEMTT.mode() == "check";
if check {
    presets = [presets[0]];
}

let stringtable = HEMTT_RFS.join("src").join("stringtable.xml").open_file().read();
let tree = if check { () } else { read_tree(HEMTT_RFS.join("src")) };

for preset in presets {
    let mission = preset.missionName + "." + preset.map;
    let addon = (preset.missionName + "_" + preset.map).to_lower();
    let map = if "mapDisplay" in preset { preset.mapDisplay } else { preset.map };

    if !HEMTT_RFS.join("addons").join(addon).join("$PBOPREFIX$").exists() {
        throw "addons/" + addon + " is missing, every preset needs one. See the README";
    }

    let config = HEMTT_RFS.join("src").join(preset.configFile).open_file().read();
    for name in preset.variables.keys() {
        config = set_variable(config, name, preset.variables[name]);
    }
    let files = #{};
    files[preset.configFile] = config;
    files["stringtable.xml"] = set_title(stringtable, map);

    let packed_files = files;
    packed_files["stringtable.xml"] = keep_xml(files["stringtable.xml"]);

    fill(
        HEMTT_VFS.join("addons").join(addon),
        HEMTT_VFS.join("src"),
        HEMTT_VFS.join("Missionbasefiles").join(preset.sourceFolder).join("mission.sqm"),
        packed_files
    );

    if HEMTT.mode() == "build" {
        let mission_tree = tree;
        for name in files.keys() {
            mission_tree.texts[name] = files[name];
        }
        mission_tree.texts["mission.sqm"] = HEMTT_RFS.join("Missionbasefiles").join(preset.sourceFolder).join("mission.sqm").open_file().read();
        update(HEMTT_RFS.join("build").join(mission), mission_tree);
        print("Assembled build/" + mission);
    }

    if check {
        let target = HEMTT_VFS.join("addons").join(addon);
        target.join("description.ext").copy(target.join("description_check.ext"));
        make_readable(target);
    }
}

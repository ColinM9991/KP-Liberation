// Copies the PBO of every preset to build/pbo/<mission>.<map>.pbo, the name the game needs.

if HEMTT.mode() == "build" {
    let presets = parse_json("{\"list\":" + HEMTT_RFS.join("_tools").join("_presets.json").open_file().read() + "}").list;
    let target = HEMTT_RFS.join("build").join("pbo");
    target.create_dir_all();

    for preset in presets {
        let addon = (preset.missionName + "_" + preset.map).to_lower();
        if !HEMTT_VFS.join("addons").join(addon).join("stringtable.xml").exists() {
            throw "HEMTT replaced stringtable.xml in " + addon + ", see 01_assemble_missions.rhai";
        }

        let pbo = HEMTT_OUT.join("addons").join(HEMTT.project().prefix() + "_" + addon + ".pbo");
        if pbo.exists() {
            pbo.copy(target.join(preset.missionName + "." + preset.map + ".pbo"));
        }
    }
}

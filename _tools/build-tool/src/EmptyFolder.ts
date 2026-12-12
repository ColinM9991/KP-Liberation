import * as fs from "fs";
import * as path from "path";

/**
 * Remove a file, a link or a folder with everything in it.
 * A link is removed itself, what it points to is left alone.
 * Windows removes a link to a folder as a folder, not as a file.
 */
function remove(target: string): void {
    const stats = fs.lstatSync(target);

    if (stats.isDirectory() && !stats.isSymbolicLink()) {
        for (const entry of fs.readdirSync(target)) {
            remove(path.join(target, entry));
        }

        fs.rmdirSync(target);
        return;
    }

    try {
        fs.unlinkSync(target);
    } catch (error) {
        fs.rmdirSync(target);
    }
}

/**
 * Remove everything inside a folder and keep the folder itself,
 * so a folder that is a symlink or junction stays linked.
 */
export function emptyFolder(folder: string): void {
    if (!fs.existsSync(folder)) {
        return;
    }

    for (const entry of fs.readdirSync(folder)) {
        remove(path.join(folder, entry));
    }
}

# Table of a Trivy result, in Markdown, for the page of the run (cyber brick).
# Used by .github/workflows/cyber.yml:
#   jq -r --arg title "Project" --argjson blocking '["HIGH", "CRITICAL"]' \
#     -f .github/cyber/report.jq result.json
# A package blocks if it has a vulnerability of these levels that has a fix.

def cell: tostring | gsub("\\s+"; " ") | gsub("\\|"; "\\|");
def row: "| " + (map(cell) | join(" | ")) + " |";
def link: "[\(.ID // .VulnerabilityID)](\(.PrimaryURL // ""))";
def serious: .Severity == "HIGH" or .Severity == "CRITICAL";
# Everything found under a name, with the file it comes from.
def all($name): [.Results[]? | .Target as $file | .[$name][]? | {$file} + .];

# "3.0.7, 2.1.5, 1.1.9" lists one fix for each branch of a package: takes the
# closest one above the installed version.
def numbers: [scan("[0-9]+") | tonumber];
def fix: (.InstalledVersion | numbers) as $now
  | [(.FixedVersion // "") | splits(", ") | select(. != "")]
  | (map(select(numbers > $now)) | min_by(numbers)) // last;

(all("Packages") | length) as $read
| (all("Vulnerabilities") | map(select(serious) | . + {fix: fix})
    # One line for each package, even with 20 vulnerabilities.
    | group_by(.PkgName, .InstalledVersion, .PkgPath // .file)
    | map({
        name: .[0].PkgName,
        installed: .[0].InstalledVersion,
        where: (.[0].PkgPath // .[0].file),
        severity: (map(.Severity) | min),    # CRITICAL comes before HIGH
        fix: (map(.fix | values) | max_by(numbers)),
        links: (unique_by(.VulnerabilityID) | sort_by(.Severity)),
        blocks: any(.fix != null and (.Severity | IN($blocking[])))
      })
    | sort_by((.blocks | not), .fix == null, .severity, .name)) as $packages
| (all("Misconfigurations") | map(select(serious))) as $settings
| ($packages | map(select(.blocks)) | length) as $count

| "### \($title): " + if $count > 0 then "\($count) to update" else "nothing blocks" end,
  "",
  if $read == 0 then
    "No package read. If the project has dependencies, commit its lock file."
  else
    "\($read) packages read, \($packages | length) with a HIGH or CRITICAL vulnerability."
  end,
  "",
  if $packages != [] then
    (["Blocks", "Severity", "Package", "Installed", "Update to", "Vulnerabilities", "Found in"] | row),
    "|---|---|---|---|---|---|---|",
    ($packages[:100][] | [
      if .blocks then "Yes" else "" end, .severity, .name, .installed, .fix // "no fix yet",
      (.links[:3] | map(link) | join(", "))
        + if (.links | length) > 3 then " and \(.links | length - 3) more" else "" end,
      .where
    ] | row),
    ""
  else empty end,
  if $settings != [] then
    "Risky settings, for information (they never block):",
    "",
    (["Severity", "File", "Setting", "What to do"] | row),
    "|---|---|---|---|",
    ($settings[:100][] | [.Severity, .file, "\(link) \(.Title // "")", .Resolution // ""] | row),
    ""
  else empty end

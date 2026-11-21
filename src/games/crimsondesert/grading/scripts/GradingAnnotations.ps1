# Shared annotation emitter for the grading regeneration scripts.
#
# Generated shaders include tonemap.hlsli, which declares some of the same
# constant buffers as the game. Mark both the include and the disabled duplicate
# declarations so reviewers can identify these edits in the generated shader.
#
# The grading scripts dot-source this file to match game code and mark their edits.

Set-StrictMode -Version Latest

# A shader may read a constant-buffer field directly or copy it into a temporary
# before testing it. Match the field and any temporary assigned that field exactly
# once. A temporary assigned again later may hold a different value.
function Get-FieldReadPattern {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [string]$Field
    )

    $alts = New-Object System.Collections.Generic.List[string]
    $alts.Add([regex]::Escape($Field) + '(?![\w.\[])')
    foreach ($m in [regex]::Matches($Text, '(?m)^[ \t]*(_\d+)[ \t]*=[ \t]*' + [regex]::Escape($Field) + '[ \t]*;')) {
        $name = $m.Groups[1].Value
        if ([regex]::Matches($Text, '(?m)^[ \t]*' + $name + '[ \t]*=(?!=)').Count -ne 1) { continue }
        $frag = $name + '(?!\d)'
        if (-not $alts.Contains($frag)) { $alts.Add($frag) }
    }
    return '(?<![\w.])(?:' + ($alts -join '|') + ')'
}

# Select shaders that compare the requested field, directly or through a
# temporary. For example, either form can test _localToneMappingParams.w > 0.0f.
function Test-FieldNeedle {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [string]$Needle
    )

    if ($Text.Contains($Needle)) { return $true }
    $m = [regex]::Match($Needle, '^(_[A-Za-z][\w.\[\]]*)\s+(\S.*)$')
    if (-not $m.Success) { return $false }
    $rest = (@($m.Groups[2].Value.Trim() -split '\s+') | ForEach-Object { [regex]::Escape($_) }) -join '\s*'
    return [regex]::IsMatch($Text, (Get-FieldReadPattern -Text $Text -Field $m.Groups[1].Value) + '\s*' + $rest)
}

# Start of the statement whose first line starts at $LineStart, moved back over lines
# that hold only an attribute ('[branch]', '[flatten]', '[loop]'). Current decompiler
# output carries those hints on their own line above the statement; code inserted in
# front of an 'if' has to go above the hint, or the hint would bind to the inserted line.
function Get-AttributedLineStart {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [int]$LineStart
    )

    $start = $LineStart
    while ($start -ge 2) {
        $prevEnd = $start - 1
        $prevStart = $Text.LastIndexOf("`n", $prevEnd - 1) + 1
        $prev = $Text.Substring($prevStart, $prevEnd - $prevStart).Trim()
        if ($prev -notmatch '^\[[A-Za-z_]\w*(?:\([^\]]*\))?\]$') { break }
        $start = $prevStart
    }
    return $start
}

# Statements in $Removed that only copy a constant-buffer field into a temporary which
# $Tail still reads. Current decompiler output places such a copy wherever the game's
# bytecode loads the field, which can be inside a segment a generator replaces while
# the code after the segment reads the temporary. Those copies are native lines that
# must stay; the caller emits them again after its replacement. Returns the trimmed
# statements in source order.
function Get-KeptFieldReads {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Removed,
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Tail
    )

    $kept = New-Object System.Collections.Generic.List[object]
    foreach ($m in [regex]::Matches($Removed, '(?m)^[ \t]*(?<v>_\d+)[ \t]*=[ \t]*(?<f>_[A-Za-z]\w*(?:\[\d+\])*(?:\.\w+)*)[ \t]*;')) {
        $name = $m.Groups['v'].Value
        if ([regex]::Matches($Removed, '(?m)^[ \t]*' + $name + '[ \t]*=(?!=)').Count -ne 1) { continue }
        if (-not [regex]::IsMatch($Tail, '(?<![\w.])' + $name + '(?!\d)')) { continue }
        $kept.Add([pscustomobject]@{ Name = $name; Statement = "$name = $($m.Groups['f'].Value);" })
    }
    return , $kept
}

# Wraps the single statement containing $LineNeedle in a begin/end block. Used for the
# in-place edits that change one native line rather than inserting new code, which the
# generators otherwise apply with no marker at all. Idempotent, and a no-op when the
# needle is absent so callers that patch conditionally do not need a second guard.
function Add-LineAnnotation {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [string]$Newline,
        [Parameter(Mandatory)] [string]$Name,
        [Parameter(Mandatory)] [string]$Version,
        [Parameter(Mandatory)] [string]$Description,
        [Parameter(Mandatory)] [string]$LineNeedle
    )

    if ($Text.Contains("[Patch: $Name]")) { return $Text }
    $idx = $Text.IndexOf($LineNeedle, [System.StringComparison]::Ordinal)
    if ($idx -lt 0) { return $Text }

    $lineStart = $Text.LastIndexOf("`n", $idx)
    $lineStart = if ($lineStart -lt 0) { 0 } else { $lineStart + 1 }
    $lineEnd = $Text.IndexOf("`n", $idx)
    if ($lineEnd -lt 0) { $lineEnd = $Text.Length }

    $line = $Text.Substring($lineStart, $lineEnd - $lineStart).TrimEnd("`r")
    $indent = [regex]::Match($line, '^[ \t]*').Value

    $block = "$indent// RenoDX: >>> [Patch: $Name] [Version: $Version]$Newline" +
        "$indent// Description: $Description$Newline" +
        $line + $Newline +
        "$indent// RenoDX: <<< [Patch: $Name]"

    return $Text.Substring(0, $lineStart) + $block + $Text.Substring($lineEnd)
}

# Wraps the run of consecutive lines containing $LineNeedle in one begin/end block. The
# generators apply some treatments as a repeated in-place regex over sibling statements,
# which leaves the result unmarked; this marks the whole run as the single patch it is.
function Add-RunAnnotation {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [string]$Newline,
        [Parameter(Mandatory)] [string]$Name,
        [Parameter(Mandatory)] [string]$Version,
        [Parameter(Mandatory)] [string]$Description,
        [Parameter(Mandatory)] [string]$LineNeedle
    )

    if ($Text.Contains("[Patch: $Name]")) { return $Text }

    $lines = @($Text -split '\r?\n')
    $first = -1
    $last = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i].Contains($LineNeedle)) {
            if ($first -lt 0) { $first = $i }
            $last = $i
        } elseif ($first -ge 0) {
            break
        }
    }
    if ($first -lt 0) { return $Text }

    $indent = [regex]::Match($lines[$first], '^[ \t]*').Value
    $out = New-Object System.Collections.Generic.List[string]
    if ($first -gt 0) { $out.AddRange([string[]]$lines[0..($first - 1)]) }
    $out.Add("$indent// RenoDX: >>> [Patch: $Name] [Version: $Version]")
    $out.Add("$indent// Description: $Description")
    $out.AddRange([string[]]$lines[$first..$last])
    $out.Add("$indent// RenoDX: <<< [Patch: $Name]")
    if ($last + 1 -lt $lines.Count) { $out.AddRange([string[]]$lines[($last + 1)..($lines.Count - 1)]) }
    return ($out -join $Newline)
}

# Wraps the tonemap.hlsli dependency directives in RenoDXDependencyBindings blocks.
# Idempotent: returns $Text unchanged once the blocks are present. $Consumer names the
# patch family that consumes the shared declarations and is quoted in the descriptions.
function Add-TonemapDependencyAnnotations {
    param(
        [Parameter(Mandatory)] [AllowEmptyString()] [string]$Text,
        [Parameter(Mandatory)] [string]$Newline,
        [Parameter(Mandatory)] [string]$Version,
        [Parameter(Mandatory)] [string]$Consumer
    )

    if ($Text.Contains('[Patch: RenoDXDependencyBindings]')) { return $Text }

    $begin = "// RenoDX: >>> [Patch: RenoDXDependencyBindings] [Version: $Version]"
    $end = '// RenoDX: <<< [Patch: RenoDXDependencyBindings]'

    # Slim finals pull in common.hlsl instead of the tonemap arrangement.
    $commonInclude = '#include "../../common.hlsl"'
    if ($Text.Contains($commonInclude)) {
        $desc = '// Description: Imports "../../common.hlsl" for the common RenoDX color and shader-injection declarations used below.'
        $block = $begin + $Newline + $desc + $Newline + $commonInclude + $Newline + $end
        $idx = $Text.IndexOf($commonInclude, [System.StringComparison]::Ordinal)
        return $Text.Substring(0, $idx) + $block + $Text.Substring($idx + $commonInclude.Length)
    }

    $guard = '#if 0 // Provided by tonemap.hlsli'
    $include = '#include "../tonemap.hlsli"'
    if (-not $Text.Contains($include) -or -not $Text.Contains($guard)) { return $Text }

    $lines = [System.Collections.Generic.List[string]]($Text -split '\r?\n')

    # Which native cbuffer each guard suppresses drives the description wording, so the
    # blocks stay correct whichever cbuffers a given permutation happens to declare.
    $openDesc = @{
        'ExposureConstantBuffer'   = "// Description: Reuses this shader's native SceneConstantBuffer time field, imports the shared tonemap declarations consumed by $Consumer, and begins suppressing the duplicate native exposure declaration."
        'GlobalPushConstants'      = "// Description: Begins suppressing native GlobalPushConstants because tonemap.hlsli provides the ABI-compatible live declaration consumed by $Consumer."
        'ColorBlindConstantBuffer' = "// Description: Begins suppressing the native ColorBlindConstantBuffer because tonemap.hlsli provides the ABI-compatible live declaration used by $Consumer."
    }
    $closeDesc = @{
        'ExposureConstantBuffer'   = '// Description: Closes suppression of the native ExposureConstantBuffer so any intervening unrelated native declarations remain live.'
        'GlobalPushConstants'      = '// Description: Closes suppression of native GlobalPushConstants so the following unrelated native declarations remain live.'
        'ColorBlindConstantBuffer' = '// Description: Closes suppression of the native ColorBlindConstantBuffer so all following native declarations compile normally.'
    }

    $out = New-Object System.Collections.Generic.List[string]
    $firstGuard = $true
    $i = 0
    while ($i -lt $lines.Count) {
        $line = $lines[$i]

        if ($line.TrimEnd() -eq $guard) {
            # Name the suppressed cbuffer from the region this guard opens.
            $suppressed = $null
            for ($j = $i + 1; $j -lt $lines.Count -and $lines[$j].TrimEnd() -ne '#endif'; $j++) {
                foreach ($known in @('ExposureConstantBuffer', 'GlobalPushConstants', 'ColorBlindConstantBuffer')) {
                    if ($lines[$j] -match ('^cbuffer \S*' + $known + ' : register')) { $suppressed = $known; break }
                }
                if ($null -ne $suppressed) { break }
            }
            if ($null -eq $suppressed -or -not $openDesc.ContainsKey($suppressed)) { $out.Add($line); $i++; continue }

            if ($firstGuard) {
                # The defines/include/first guard are one injection: drop the generator's
                # blank-line padding so the block delimits exactly the injected lines.
                while ($out.Count -gt 0 -and $out[$out.Count - 1].Trim() -eq '') { $out.RemoveAt($out.Count - 1) }
                $incAt = $out.Count
                while ($incAt -gt 0 -and $out[$incAt - 1].TrimStart().StartsWith('#')) { $incAt-- }
                $injected = $out.GetRange($incAt, $out.Count - $incAt)
                $out.RemoveRange($incAt, $out.Count - $incAt)
                while ($out.Count -gt 0 -and $out[$out.Count - 1].Trim() -eq '') { $out.RemoveAt($out.Count - 1) }
                $out.Add('')
                $out.Add($begin)
                $out.Add($openDesc[$suppressed])
                $out.AddRange($injected)
                $out.Add($line)
                $out.Add($end)
                $out.Add('')
                $firstGuard = $false
            } else {
                $out.Add($begin)
                $out.Add($openDesc[$suppressed])
                $out.Add($line)
                $out.Add($end)
            }

            # Wrap the matching '#endif' as its own block.
            $i++
            while ($i -lt $lines.Count -and $lines[$i].TrimEnd() -ne '#endif') { $out.Add($lines[$i]); $i++ }
            if ($i -lt $lines.Count) {
                $out.Add($begin)
                $out.Add($closeDesc[$suppressed])
                $out.Add($lines[$i])
                $out.Add($end)
                $i++
            }
            continue
        }

        $out.Add($line)
        $i++
    }

    return ($out -join $Newline)
}

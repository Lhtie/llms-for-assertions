"""Generation-only transformations; never modify checker inputs or source files."""
import re


JAVA_NONCODE = re.compile(
    r'//[^\n]*|/\*.*?\*/|""".*?"""|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'',
    re.DOTALL,
)


def omit_target_implementation(code):
    """Retain the annotated method's declaration and NL, removing its entire body.

    The annotation stays inside an otherwise empty body. Character masking keeps
    braces in strings/comments from affecting method boundaries. This function
    expects the GT line to have already been removed by prompting.transform.
    """
    markers = list(re.finditer(r'(?m)^[ \t]*//[^\n]*@@@[^\n]*', code))
    if len(markers) != 1:
        raise ValueError('Expected exactly one target // @@@ annotation')
    marker = markers[0]
    masked = JAVA_NONCODE.sub(lambda m: re.sub(r'[^\n]', ' ', m.group()), code)
    stack = []
    for index, char in enumerate(masked[:marker.start()]):
        if char == '{':
            stack.append(index)
        elif char == '}':
            if not stack:
                raise ValueError('Unbalanced Java braces before target annotation')
            stack.pop()
    opening = None
    for candidate in stack:
        prefix = masked[:candidate]
        boundary = max(prefix.rfind(';'), prefix.rfind('{'), prefix.rfind('}'))
        header = prefix[boundary + 1:].strip()
        declaration = re.search(r'\b([A-Za-z_$][\w$]*)\s*\([^{};]*\)\s*(?:throws\s+[\w.$,\s]+)?$', header)
        if declaration and declaration.group(1) not in {
            'if', 'for', 'while', 'switch', 'catch', 'synchronized', 'try'
        } and '=' not in header:
            opening = candidate
            break
    if opening is None:
        raise ValueError('Could not locate the method containing the target annotation')
    depth = 1
    closing = None
    for index in range(opening + 1, len(masked)):
        depth += (masked[index] == '{') - (masked[index] == '}')
        if depth == 0:
            closing = index
            break
    if closing is None or closing < marker.end():
        raise ValueError('Unbalanced target method body')
    line_start = code.rfind('\n', 0, opening) + 1
    method_indent = re.match(r'[ \t]*', code[line_start:opening]).group()
    return (code[:opening + 1] + '\n' + marker.group() + '\n'
            + method_indent + code[closing:])

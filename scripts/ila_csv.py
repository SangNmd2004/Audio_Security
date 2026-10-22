"""Read Vivado CSV numeric fields according to the exported Radix row."""
import re
def read_number(value,column,radices):
    value=value.strip().replace('_','')
    literal=re.fullmatch(r"\d+'([hHbBdDuU])([0-9a-fA-F]+)",value)
    if literal:
        return int(literal[2],{'h':16,'b':2,'d':10,'u':10}[literal[1].lower()])
    token=radices[column].upper() if column<len(radices) else 'HEX'
    base=2 if 'BIN' in token else 10 if 'SIGNED' in token or 'DEC' in token else 16
    return int(value,base)

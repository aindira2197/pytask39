class MarkdownParser:
    def __init__(self, text):
        self.text = text
        self.html = ''
        self.current_line = ''

    def parse_header(self, line):
        level = line.find_first_not_of('#')
        if level > 0:
            self.html += '<h' + str(level) + '>' + line[level+1:].strip() + '</h' + str(level) + '>\n'
            return True
        return False

    def parse_bold(self, line):
        if '**' in line:
            self.html += line.replace('**', '<b>', 1).replace('**', '</b>', 1)
            return True
        return False

    def parse_italic(self, line):
        if '*' in line:
            self.html += line.replace('*', '<i>', 1).replace('*', '</i>', 1)
            return True
        return False

    def parse_link(self, line):
        if '[' in line and ']' in line and '(' in line and ')' in line:
            start = line.find('[')
            end = line.find(']')
            url_start = line.find('(')
            url_end = line.find(')')
            self.html += '<a href="' + line[url_start+1:url_end] + '">' + line[start+1:end] + '</a>'
            return True
        return False

    def parse_line(self, line):
        if self.parse_header(line):
            return
        if self.parse_bold(line):
            return
        if self.parse_italic(line):
            return
        if self.parse_link(line):
            return
        self.html += line.strip() + '<br>\n'

    def parse(self):
        for line in self.text.split('\n'):
            self.parse_line(line)
        return self.html


def main():
    parser = MarkdownParser('# Bu birinchi darajali sarlavha\n## Bu ikkinchi darajali sarlavha\nBu *qoralama* va bu **qalin** matn')
    print(parser.parse())

    parser2 = MarkdownParser('Bu [Google](https://www.google.com) ga havola')
    print(parser2.parse())

    parser3 = MarkdownParser('Bu birinchi qator\nBu ikkinchi qator')
    print(parser3.parse())

if __name__ == '__main__':
    main()
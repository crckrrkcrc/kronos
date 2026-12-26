"""Repair RT-11 file transfers in the compiler input, keeping the archive intact."""


def adapt(text):
    # Reject an unformatted image before reading past a directory segment.
    text = text.replace('(desc.fblo=0) OR (desc.ssno=0)', '''(desc.ssno=0) OR (desc.ssno>31) OR (desc.next>desc.ssno)
     OR (desc.fblo<6+2*desc.ssno) OR (desc.fblo>bio.eof(disk) DIV blk_size)
     OR (desc.extr>500)''')
    text = text.replace('  e.info:=GetW();', '''  IF rt_pos>BYTES(rt_buf)-2 THEN MSGerr(12); HALT END;
  e.info:=GetW();
  IF (e.info#EndMark) & (rt_pos+12+2*desc.extr>BYTES(rt_buf)-2) THEN
    MSGerr(12); HALT
  END;''')
    # The archive writes the ASCII terminator through an uninitialized pointer.
    text = text.replace('ptr^[len]:=RTEOF', 'rt_buf[len]:=RTEOF')
    text = text.replace('length:=(eof DIV 512)+1;', '''length:=(eof+511) DIV 512;
  IF ascii OR (eof=0) THEN length:=(eof DIV 512)+1 END;''')
    # When no extent fits, advance to the next directory segment or report full.
    text = text.replace('    END;\n    RETURN TRUE\n  END allocate;', '''      b:=desc.next;
      IF b#0 THEN b:=b*2+4 END;
    END;
    RETURN TRUE
  END allocate;''')
    # desc.extr counts words, whereas positions into rt_buf count bytes.
    text = text.replace('p+14+desc.extr<blk_size-1','p+14+desc.extr*2<blk_size*2-1')
    text = text.replace('i+14+desc.extr)', 'i+14+desc.extr*2)')
    text = text.replace('pos+22+desc.extr)', 'pos+22+desc.extr*2)')
    text = text.replace('  IF allocate(length) THEN MSGerr(9); RETURN END;',
                        '  IF allocate(length) THEN bio.close(s); MSGerr(9); RETURN END;')
    # Decode CR/LF even across a sector boundary, retaining standalone CR.
    start = text.index('    IF ascii & (len=1) THEN')
    end = text.index('    DEC(len); INC(sta);',start)
    return text[:start].replace('  a:=ADR(rt_buf);\n  WHILE len>0 DO', '''  a:=ADR(rt_buf); pos:=0;
  WHILE len>0 DO''') + '''    IF ascii THEN
      i:=0; LOOP
        IF i>=blk_size THEN EXIT END;
        IF rt_buf[i]=RTEOF THEN len:=1; EXIT END;
        IF (pos#0) & (rt_buf[i]#ASCII.LF) THEN bio.putch(s,ASCII.CR); bio_check END;
        pos:=0;
        IF rt_buf[i]=ASCII.CR THEN pos:=1
        ELSIF rt_buf[i]=ASCII.LF THEN bio.putch(s,ASCII.NL); bio_check
        ELSE bio.putch(s,rt_buf[i]); bio_check END; INC(i)
      END;
      IF (len=1) & (pos#0) THEN bio.putch(s,ASCII.CR); bio_check END
    ELSE
      bio.write(s,a,blk_size); bio_check
    END;
''' + text[end:]

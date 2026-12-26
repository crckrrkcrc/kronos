unit ExMxls;
{$mode objfpc}{$H+}{$B-}
interface
uses ExLoader;
procedure Run(Task: TExTask);
implementation
uses SysUtils, ExKronos, ExBIO, ExDefErrors, ExFormats, ExMxRuntime, ExMxListing, ExFsWalk, ExTime;
type
  Tmx_BODY = class;
  Tmx_BODY = class
    m_next: Tmx_BODY;
    m_mode: TExBits;
    m_name: RawByteString;
    m_nlen: TExInteger;
    m_err: TExInteger;
    m_uid: TExInteger;
    m_gid: TExInteger;
    m_eof: TExInteger;
    m_pro: TExBits;
    m_time: TExInteger;
    m_link: TExInteger;
    m_inod: TExInteger;
    m_type: TExInteger;
  end;
  Tmx_ENTRYs = array of Tmx_BODY;
procedure Run(Task: TExTask);
var Mx: TMxListing;
const
  ok = K_ok;
var
  v_long: Boolean;
  v_all: Boolean;
  v_inv: Boolean;
  v_rodr: Boolean;
  v_tt: Boolean;
  v_full: Boolean;
  v_one: Boolean;
  v_time: Boolean;
  v_ino: Boolean;
  v_cre: Boolean;
  v_ltim: Boolean;
  v_user: Boolean;
  v_norm: Boolean;
  v_dirs: Boolean;
  v_fls: Boolean;
  v_nsrt: Boolean;
  v_after, v_before: TExInteger;
const
  MONTHs = 'Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec ';
var
  v_dirco: TExInteger;
  v_filco: TExInteger;
  v_smvol: TExInteger;
  v_cyear: TExInteger;
var
  v_lng: RawByteString;
  v_fname: RawByteString;
  v_dname: RawByteString;
  v_prefix: RawByteString;
var
  v_i: TExInteger;
  procedure local_fw_error(const p_name: RawByteString);
  begin
    if (Mx.LastError <> K_bad_parm) then begin
      Mx.Report(Mx.LastError, '"%s" %%s "%s"\n', [RawByteString(p_name), RawByteString(Mx.EName)]);
    end else begin
      Mx.Report(Mx.LastError, '"%s"\n%*c^ %%s\n', [RawByteString(p_name), (Mx.ErrorPos + 1), #32]);
    end;
  end;

  procedure local_bio_error(const p_name: RawByteString);
  begin
    Mx.Report(Mx.LastError, '"%s" %%s "%s"\n', [RawByteString(p_name), RawByteString(Mx.EName)]);
  end;

  procedure local_get_attrs(p_dir: TWalkNode; p_entry: Tmx_BODY);
  var
    v_f: TWalkNode;
    v_xname: RawByteString;
    procedure local_check_error();
    begin
      if (not Mx.Done) then begin
        p_entry.m_err := Mx.LastError;
      end;
    end;

  begin
    with p_entry do begin
      m_err := 0;
      m_time := ExTime.Clock();
      m_uid := 0;
      m_link := 0;
      m_gid := 0;
      m_inod := 0;
      m_eof := 0;
      m_pro := TExBits(0);
      Mx.OpenNode(p_dir, v_f, m_name, '');
      if (not Mx.Done) then begin
        m_err := Mx.LastError;
        Exit;
      end;
      if ((TExBits(8) and Mx.NodeKind(v_f)) <> TExBits(0)) then begin
        m_type := 1;
      end else if ((TExBits(16) and Mx.NodeKind(v_f)) <> TExBits(0)) then begin
        m_type := 2;
      end else if ((TExBits(32) and Mx.NodeKind(v_f)) <> TExBits(0)) then begin
        m_type := 3;
      end else begin
        m_type := 0;
      end;
      Mx.GetAttr(v_f, attr_links, m_link);
      local_check_error;
      Mx.GetAttr(v_f, attr_inode, m_inod);
      local_check_error;
      Mx.GetAttr(v_f, attr_gid, m_gid);
      local_check_error;
      Mx.GetAttr(v_f, attr_uid, m_uid);
      local_check_error;
      Mx.GetAttr(v_f, attr_pro, m_pro);
      local_check_error;
      if v_cre then begin
        Mx.GetAttr(v_f, attr_ctime, m_time);
      end else begin
        Mx.GetAttr(v_f, attr_wtime, m_time);
      end;
      local_check_error;
      if ((TExBits(5) and (Cardinal(1) shl m_type)) <> 0) then begin
        m_eof := Mx.NodeSize(v_f);
        local_check_error;
      end;
      Mx.CloseNode(v_f);
      local_check_error;
    end;
  end;

  procedure local_sort(var p_ents: Tmx_ENTRYs);
    procedure local_names(p_L: TExInteger; p_R: TExInteger);
    var
      v_t, v_x: Tmx_BODY;
      v_i, v_j: TExInteger;
      v_de, v_dx: Boolean;
    begin
      v_i := p_L;
      v_j := p_R;
      v_x := p_ents[((v_i + v_j) DIV 2)];
      repeat
        ExKronos.ExCheckpoint;
        while True do begin
          ExKronos.ExCheckpoint;
          with p_ents[v_i] do begin
            v_de := ((TExBits(1) and m_mode) = TExBits(0));
            v_dx := ((TExBits(1) and v_x.m_mode) = TExBits(0));
            if (not ((v_de > v_dx) or ((v_de = v_dx) and (v_x.m_name < m_name)))) then begin
              Break;
            end;
          end;
          v_i := (v_i + 1);
        end;
        while True do begin
          ExKronos.ExCheckpoint;
          with p_ents[v_j] do begin
            v_de := ((TExBits(1) and m_mode) = TExBits(0));
            v_dx := ((TExBits(1) and v_x.m_mode) = TExBits(0));
            if (not ((v_dx > v_de) or ((v_dx = v_de) and (m_name < v_x.m_name)))) then begin
              Break;
            end;
          end;
          v_j := (v_j - 1);
        end;
        if (v_i <= v_j) then begin
          v_t := p_ents[v_i];
          p_ents[v_i] := p_ents[v_j];
          p_ents[v_j] := v_t;
          v_i := (v_i + 1);
          v_j := (v_j - 1);
        end;
      until (v_i > v_j);
      if (p_L < v_j) then begin
        local_names(p_L, v_j);
      end;
      if (v_i < p_R) then begin
        local_names(v_i, p_R);
      end;
    end;

    procedure local_times(p_L: TExInteger; p_R: TExInteger);
    var
      v_t: Tmx_BODY;
      v_i, v_j, v_x: TExInteger;
    begin
      v_i := p_L;
      v_j := p_R;
      v_x := p_ents[((v_i + v_j) DIV 2)].m_time;
      repeat
        ExKronos.ExCheckpoint;
        while (p_ents[v_i].m_time > v_x) do begin
          ExKronos.ExCheckpoint;
          v_i := (v_i + 1);
        end;
        while (v_x > p_ents[v_j].m_time) do begin
          ExKronos.ExCheckpoint;
          v_j := (v_j - 1);
        end;
        if (v_i <= v_j) then begin
          v_t := p_ents[v_i];
          p_ents[v_i] := p_ents[v_j];
          p_ents[v_j] := v_t;
          v_i := (v_i + 1);
          v_j := (v_j - 1);
        end;
      until (v_i > v_j);
      if (p_L < v_j) then begin
        local_times(p_L, v_j);
      end;
      if (v_i < p_R) then begin
        local_times(v_i, p_R);
      end;
    end;

  begin
    if v_time then begin
      local_times(0, TExInteger(High(p_ents)));
    end else begin
      local_names(0, TExInteger(High(p_ents)));
    end;
  end;

  procedure local_unpack_size(p_size: TExInteger; p_ext: Boolean);
  var
    v_s: RawByteString;
  begin
    if p_ext then begin
      v_s := '        ';
    end else begin
      v_s := '';
    end;
    if (p_size >= 1000000) then begin
      Mx.AppendText(v_lng, '%2d,%03d,%03d ', [(p_size DIV 1000000), ((p_size DIV 1000) MOD 1000), (p_size MOD 1000)]);
    end else if (p_size >= 1000) then begin
      Mx.AppendText(v_lng, '%.*s%3d,%03d ', [3, RawByteString(v_s), (p_size DIV 1000), (p_size MOD 1000)]);
    end else begin
      Mx.AppendText(v_lng, '%.*s%03d ', [7, RawByteString(v_s), p_size]);
    end;
  end;

  procedure local_ss(p_n: TExInteger; var p_ss: RawByteString);
  begin
    if ((p_n = 0) or ((p_n MOD 100) = 11)) then begin
      p_ss := 's';
      Exit;
    end;
    if ((p_n MOD 10) = 1) then begin
      p_ss := '';
    end else begin
      p_ss := 's';
    end;
  end;

  procedure local_print_out(const p_dname: RawByteString; p_ents: Tmx_ENTRYs; p_hco: TExInteger; p_max: TExInteger);
  var
    v_i: TExInteger;
    v_len: TExInteger;
    v_pos: TExInteger;
    v_vol: TExInteger;
    v_ofs: TExInteger;
    v_fno: TExInteger;
    v_h, v_d: Boolean;
    v_ssu, v_ss0, v_ss1: RawByteString;
    v_wdt: TExInteger;
    v_plen: TExInteger;
    v_mic: TExInteger;
  var
    v_co: TExInteger;
    procedure local_tty_on();
    begin
      if (v_norm or (not v_tt)) then begin
        Exit;
      end;
      v_h := (v_h and (v_mic < 0));
      if v_d then begin
        Mx.set_color((+1));
      end;
      if v_h then begin
        Mx.set_color((-1));
      end;
    end;

    procedure local_tty_off();
    begin
      if (v_norm or (not v_tt)) then begin
        Exit;
      end;
      v_h := ((v_h and (v_mic < 0)) or v_d);
      if v_h then begin
        Mx.set_color(0);
      end;
    end;

    procedure local_f_one();
    begin
      local_tty_on;
      if (Length(v_fname) >= v_wdt) then begin
        v_fname[1+(v_wdt - 1)] := #0;
      end;
      Mx.OutputText('%s', [RawByteString(v_fname)]);
      local_tty_off;
      Mx.OutputText('\n', []);
    end;

    procedure local_unpack_pro(p_type: TExInteger; p_p: TExBits);
    var
      v_i, v_j: TExInteger;
    begin
      v_lng := 'purwxrwxrwx ';
      case p_type of
        1: begin
          v_lng[1+0] := #84;
          v_lng[1+1] := #84;
        end;
        2: begin
          v_lng[1+0] := #68;
          v_lng[1+1] := #75;
        end;
        3: begin
          v_lng[1+0] := #83;
          v_lng[1+1] := #80;
        end;
      else begin
        if ((p_p and TExBits(16384)) = TExBits(0)) then begin
          v_lng[1+0] := #45;
        end;
        if ((p_p and TExBits(32768)) = TExBits(0)) then begin
          v_lng[1+1] := #45;
        end;
      end;
      end;
      for v_j := 0 to 2 do begin
        ExKronos.ExCheckpoint;
        for v_i := 0 to 2 do begin
          ExKronos.ExCheckpoint;
          if ((p_p and (Cardinal(1) shl v_i)) <> 0) then begin
            v_lng[1+((((v_j * 3) + 2) + 2) - v_i)] := #45;
          end;
        end;
        p_p := (p_p shr 4);
      end;
    end;

    procedure local_l_one();
    var
      v_mon: RawByteString;
      v_y, v_m, v_d: TExInteger;
      v_h, v_mn, v_s: TExInteger;
      v_u: TMxUser;
    begin
      with p_ents[v_i] do begin
        if (m_err <> ok) then begin
          Mx.MessageText(v_lng, m_err, ' *** (%%|32.32s) ***   ');
          Mx.OutputText('%s', [RawByteString(v_lng)]);
          local_tty_on;
          Mx.OutputText('%s', [RawByteString(v_fname)]);
          local_tty_off;
          Mx.OutputText('\n', []);
          Exit;
        end;
        local_unpack_pro(m_type, m_pro);
        Mx.AppendText(v_lng, '%2d ', [m_link]);
        if v_user then begin
          v_u.m_usr := m_uid;
          Mx.GetUser(v_u);
          if v_u.m_done then begin
            Mx.AppendText(v_lng, '%-5s ', [RawByteString(v_u.m_name)]);
          end else begin
            Mx.AppendText(v_lng, ' %03d  ', [m_uid]);
          end;
          v_u.m_gro := m_gid;
          Mx.GetGroup(v_u);
          if v_u.m_done then begin
            Mx.AppendText(v_lng, '%-5s ', [RawByteString(v_u.m_name)]);
          end else begin
            Mx.AppendText(v_lng, ' %03d  ', [m_gid]);
          end;
        end;
        if (m_name <> '..') then begin
          Inc(v_fno);
          if ((m_mode and TExBits(4)) = TExBits(0)) then begin
            v_vol := (v_vol + m_eof);
          end;
        end;
        local_unpack_size(m_eof, True);
        ExTime.Unpack(m_time, v_y, v_m, v_d, v_h, v_mn, v_s);
        Mx.SubText(v_mon, MONTHs, ((v_m - 1) * 4), 3);
        if v_ltim then begin
          Mx.AppendText(v_lng, ' %s %2d %02d  %2d:%02d.%02d ', [RawByteString(v_mon), v_d, (v_y - 1900), v_h, v_mn, v_s]);
        end else if (v_y <> v_cyear) then begin
          Mx.AppendText(v_lng, ' %s %2d   %4d ', [RawByteString(v_mon), v_d, v_y]);
        end else begin
          Mx.AppendText(v_lng, ' %s %2d  %2d:%02d ', [RawByteString(v_mon), v_d, v_h, v_mn]);
        end;
        if (v_ino and (m_inod >= 0)) then begin
          Mx.AppendText(v_lng, ' i%-5d ', [m_inod]);
        end;
      end;
      Mx.OutputText('%s  ', [RawByteString(v_lng)]);
      local_tty_on;
      Mx.OutputText('%s', [RawByteString(v_fname)]);
      local_tty_off;
      Mx.OutputText('\n', []);
    end;

    procedure local_s_one();
    begin
      if ((v_tt and (v_pos > 0)) and ((v_pos + p_max) >= Mx.columns)) then begin
        v_pos := 0;
        Mx.OutputText('\n', []);
      end;
      if ((v_pos = 0) and (v_ofs > 0)) then begin
        Mx.OutputText('%*c', [v_ofs, #32]);
        v_pos := v_ofs;
      end;
      if (v_len >= p_max) then begin
        v_len := (p_max - 1);
      end;
      local_tty_on;
      Mx.OutputText('%-*.*s', [v_len, v_len, RawByteString(v_fname)]);
      local_tty_off;
      Mx.OutputText('%*c', [(p_max - v_len), #32]);
      v_pos := (v_pos + p_max);
      if ((v_pos + 16) >= v_wdt) then begin
        Mx.OutputText('\n', []);
        v_pos := 0;
      end;
    end;

  begin
    if (p_dname = '.') then begin
      v_prefix := '';
    end else if (p_dname = '/') then begin
      v_prefix := '/';
    end else begin
      Mx.SetText(v_prefix, '%s/', [RawByteString(p_dname)]);
    end;
    v_plen := Length(v_prefix);
    if (not (v_long or v_full)) then begin
      v_ofs := v_plen;
      Mx.OutputText('%s\n', [RawByteString(v_prefix)]);
      v_prefix := '';
      v_plen := 0;
    end else begin
      v_ofs := 0;
    end;
    v_wdt := 80;
    v_mic := (Mx.min_color + 1);
    if (v_tt and (Mx.columns <= v_wdt)) then begin
      v_wdt := (Mx.columns - 1);
    end;
    v_pos := 0;
    if (p_max < 16) then begin
      p_max := 17;
    end else begin
      p_max := 33;
    end;
    v_vol := 0;
    v_fno := 0;
    v_co := (TExInteger(High(p_ents)) + 1);
    if v_rodr then begin
      v_i := TExInteger(High(p_ents));
    end else begin
      v_i := 0;
    end;
    while (v_co > 0) do begin
      ExKronos.ExCheckpoint;
      with p_ents[v_i] do begin
        v_d := False;
        v_len := m_nlen;
        v_h := (v_tt and ((TExBits(2) and m_mode) <> TExBits(0)));
        if ((TExBits(1) and m_mode) <> TExBits(0)) then begin
          v_d := v_tt;
          Mx.SetText(v_fname, '%s%s/', [RawByteString(v_prefix), RawByteString(m_name)]);
          Inc(v_len, (v_plen + 1));
        end else begin
          Mx.SetText(v_fname, '%s%s', [RawByteString(v_prefix), RawByteString(m_name)]);
          Inc(v_len, v_plen);
        end;
        if v_long then begin
          local_l_one;
        end else if (v_full or v_one) then begin
          local_f_one;
        end else begin
          local_s_one;
        end;
      end;
      Dec(v_co);
      if v_rodr then begin
        Dec(v_i);
      end else begin
        Inc(v_i);
      end;
    end;
    v_smvol := (v_smvol + v_vol);
    v_filco := (v_filco + v_fno);
    if (v_pos > 0) then begin
      Mx.OutputText('\n', []);
    end;
    if v_long then begin
      v_lng := '';
      local_unpack_size(v_vol, False);
      local_ss(v_vol, v_ss0);
      local_ss(v_fno, v_ss1);
      Mx.OutputText('%sbyte%s in %d file%s on ', [RawByteString(v_lng), RawByteString(v_ss0), v_fno, RawByteString(v_ss1)]);
      v_d := v_tt;
      v_h := False;
      local_tty_on;
      if (p_dname <> '/') then begin
        Mx.OutputText('%s/', [RawByteString(p_dname)]);
      end else begin
        Mx.OutputText(RawByteString(#47), []);
      end;
      local_tty_off;
      if (p_hco > 0) then begin
        if (p_hco = 1) then begin
          v_ss0 := '';
        end else begin
          v_ss0 := RawByteString(#115);
        end;
        if v_inv then begin
          v_ssu := '';
        end else begin
          v_ssu := 'in';
        end;
        Mx.OutputText('  (%d %svisible file%s)\n\n', [p_hco, RawByteString(v_ssu), RawByteString(v_ss0), RawByteString(v_ss1)]);
      end else begin
        Mx.OutputText('\n\n', []);
      end;
    end;
  end;

  procedure local_print_dir(p_tree: TWalkTree; p_dir: TWalkNode; const p_dname: RawByteString; p_list: Tmx_BODY; p_co: TExInteger; p_hco: TExInteger);
  var
    v_i, v_max: TExInteger;
    v_entries: Tmx_ENTRYs;
  begin
    SetLength(v_entries, p_co);
    v_max := 0;
    if (p_list <> nil) then begin
      Inc(v_dirco);
      v_i := 0;
      repeat
        ExKronos.ExCheckpoint;
        p_co := (p_co - 1);
        if v_long then begin
          local_get_attrs(p_dir, p_list);
        end else begin
          p_list.m_time := v_after;
        end;
        if ((v_after <= p_list.m_time) and (p_list.m_time <= v_before)) then begin
          v_entries[v_i] := p_list;
          Inc(v_i);
          p_list.m_nlen := Length(p_list.m_name);
          if (p_list.m_nlen > v_max) then begin
            v_max := p_list.m_nlen;
          end;
        end;
        p_list := p_list.m_next;
      until (p_co = 0);
      if not (p_list = nil) then raise ERangeError.Create('mx ASSERT');
      SetLength(v_entries, v_i);
      if ((v_i > 0) and (not v_nsrt)) then begin
        local_sort(v_entries);
      end;
    end;
    local_print_out(p_dname, v_entries, p_hco, v_max);
    v_entries := nil;
  end;

  procedure local_list_tree(const p_patt: RawByteString);
  var
    v_co: TExInteger;
    v_dir: TWalkNode;
    v_ss0: RawByteString;
    v_ss1, v_ss2: RawByteString;
    v_hco: TExInteger;
    v_mode: TExBits;
    v_tree: TWalkTree;
    v_name: RawByteString;
    v_list: Tmx_BODY;
    v_entry: Tmx_BODY;
    v_next: Tmx_BODY;
    v_visible: Boolean;
    v_pat: RawByteString;
    v_len: TExInteger;
  begin
    Mx.CopyText(v_pat, p_patt);
    v_len := Length(v_pat);
    Mx.Walk(v_tree, v_pat, False);
    if (not Mx.Done) then begin
      local_fw_error(v_pat);
      Mx.Stop(Mx.LastError);
    end;
    v_dirco := 0;
    v_smvol := 0;
    v_filco := 0;
    while Mx.NextDir(v_tree) do begin
      ExKronos.ExCheckpoint;
      if (not Mx.Done) then begin
        local_fw_error(v_pat);
      end;
      Mx.DirPath(v_tree, v_dname);
      if (not Mx.Done) then begin
        local_fw_error(v_pat);
      end;
      v_dir := Mx.Directory(v_tree);
      if Mx.Done then begin
        v_list := nil;
        v_co := 0;
        v_hco := 0;
        while Mx.NextEntry(v_tree, v_name, v_mode) do begin
          ExKronos.ExCheckpoint;
          if (not Mx.Done) then begin
            local_fw_error(v_name);
          end;
          if (((not (v_dirs or v_fls)) or (v_dirs and ((TExBits(1) and v_mode) <> TExBits(0)))) or (v_fls and ((TExBits(1) and v_mode) = TExBits(0)))) then begin
            if (not v_inv) then begin
              v_visible := (v_all or ((TExBits(2) and v_mode) = TExBits(0)));
            end else begin
              v_visible := ((TExBits(2) and v_mode) <> TExBits(0));
            end;
            if v_visible then begin
              v_entry := Tmx_BODY.Create; Mx.Track(v_entry);
              Inc(v_co);
              v_entry.m_next := v_list;
              v_list := v_entry;
              v_entry.m_name := v_name;
              v_entry.m_mode := v_mode;
              v_entry.m_err := 0;
            end else if (v_name <> '..') then begin
              Inc(v_hco);
            end;
          end;
        end;
        if (not Mx.Done) then begin
          local_fw_error(v_pat);
        end;
        if ((v_co + v_hco) <> 0) then begin
          local_print_dir(v_tree, v_dir, v_dname, v_list, v_co, v_hco);
        end;
        while (v_list <> nil) do begin
          ExKronos.ExCheckpoint;
          v_next := v_list.m_next;
          Mx.Release(v_list); v_list := nil;
          v_list := v_next;
        end;
      end else begin
        local_fw_error(v_dname);
      end;
    end;
    if (not Mx.Done) then begin
      local_fw_error(v_pat);
    end;
    Mx.FinishWalk(v_tree);
    if ((v_long and (v_dirco > 1)) and (v_smvol > 0)) then begin
      local_ss(v_smvol, v_ss0);
      local_ss(v_filco, v_ss1);
      local_ss(v_dirco, v_ss2);
      if (v_ss2 = '') then begin
        v_ss2 := RawByteString(#121);
      end else begin
        v_ss2 := 'ies';
      end;
      v_lng := '';
      local_unpack_size(v_smvol, False);
      Mx.OutputText('TOTAL %sbyte%s in %d file%s on %d director%s\n', [RawByteString(v_lng), RawByteString(v_ss0), v_filco, RawByteString(v_ss1), v_dirco, RawByteString(v_ss2)]);
    end;
  end;

  procedure local_flags();
  const
    max = High(TExInteger);
  var
    v_s: RawByteString;
    v_mn, v_d, v_h, v_m, v_sc: TExInteger;
    procedure local_date(var p_t: TExInteger; p_night: Boolean);
    begin
      ExTime.ScanDate(p_t, v_s, p_night);
      v_long := True;
      if (p_t >= 0) then begin
        Exit;
      end;
      Mx.OutputText('illegal time specification\n', []);
      Mx.Stop(K_bad_parm);
    end;

  begin
    v_long := Mx.ListFlag(#45, #108);
    v_all := Mx.ListFlag(#45, #97);
    v_rodr := (not Mx.ListFlag(#45, #114));
    v_time := Mx.ListFlag(#45, #116);
    v_one := Mx.ListFlag(#45, #49);
    v_full := Mx.ListFlag(#45, #102);
    v_cre := Mx.ListFlag(#45, #99);
    v_ino := Mx.ListFlag(#45, #105);
    v_user := Mx.ListFlag(#45, #117);
    v_inv := Mx.ListFlag(#45, #118);
    v_ltim := Mx.ListFlag(#45, #121);
    v_norm := Mx.ListFlag(#45, #110);
    v_dirs := Mx.ListFlag(#45, #68);
    v_fls := Mx.ListFlag(#45, #70);
    v_nsrt := Mx.ListFlag(#45, #115);
    if (v_dirs and v_fls) then begin
      Mx.OutputText('illegal flag combination -D & -F\n', []);
      Mx.Stop(K_bad_parm);
    end;
    if v_time then begin
      v_long := True;
    end;
    if v_user then begin
      v_long := True;
    end;
    if v_all then begin
      v_inv := False;
    end;
    if Mx.ArgString('after', v_s) then begin
      local_date(v_after, False);
    end else begin
      v_after := 0;
    end;
    if Mx.ArgString('before', v_s) then begin
      local_date(v_before, True);
    end else begin
      v_before := max;
    end;
    if (v_before < v_after) then begin
      Mx.OutputText('degenerated time range', []);
      Mx.Stop(K_bad_parm);
    end;
    if v_long then begin
      ExTime.Unpack(ExTime.Clock(), v_cyear, v_mn, v_d, v_h, v_m, v_sc);
    end;
  end;

  procedure local_pusage();
  begin
    Mx.OutputText('  "ls"  list files tree utility program (c) KRONOS\nusage:\n   ls [-lart1fciuvynDF] {file_tree} [times]\n', []);
    Mx.OutputText('times:\n    [after=time] [before=time]\n    time = [dd/mm/yy,][hh:mm[.s]]\n         | [yy#dd#mm,][hh:mm[.s]]\n\n                                   Leopold, Mar 1 90\n', []);
  end;

begin
  Mx := TMxListing.Create(Task);
  try
    try
      if Mx.ListFlag(#45, #104) then begin
        local_pusage;
        Mx.Stop(0);
      end;
      v_tt := Mx.IsTty(Mx.StdOut);
      local_flags;
      if v_tt then begin
        Mx.set_cursor(0);
        Mx.set_awp(1);
      end;
      if (TExInteger(High(Task.Args.Words)) < 0) then begin
        local_list_tree('*');
      end else begin
        for v_i := 0 to TExInteger(High(Task.Args.Words)) do begin
          ExKronos.ExCheckpoint;
          local_list_tree(Mx.EncodeName(Task.Args.Words[v_i]));
        end;
      end;
    except
      on EMxStop do ;
    end;
  finally
    Mx.Free;
  end;
end;
end.

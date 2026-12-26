"""Static signatures of legacy services. The host supplies used methods only."""
from dataclasses import dataclass

INT = 'LongInt'
TEXT = 'RawByteString'
BUF = 'array of AnsiChar'
ARGS = 'array of const'
BOOL = 'Boolean'
CHAR = 'AnsiChar'
TYPES = {'INTEGER':INT, 'BOOLEAN':BOOL, 'CHAR':CHAR, 'REAL':'Single',
         'CARDINAL':'Cardinal', 'SYSTEM.ADDRESS':'TExAddress', 'SYSTEM.WORD':'TExWord',
         'Model.String':'TName16', 'Model.Object':'PModel', 'ip.range':'TIpRange',
         'pedModel.string':'TName16', 'pedModel.board':'PBoard', 'pedModel.ctype':'PPackage',
         'pedModel.tpin_rec':'TPinInfo', 'pedModel.signal':'PSignal',
         'ModelPbl.Reaction':'EModelFault'}
POINTERS = {'PModel':'TModel', 'PBoard':'TBoard', 'PPackage':'TPackage', 'PPinInfo':'TPinInfo'}
FIELDS = {
    'TModel': {'Name':'TName16', 'name':'TName16', 'All':'Pointer'},
    'TBoard': {'name':'TName16'},
    'TPackage': {'name':'TName16', 'x':INT, 'y':INT, 'pins':'array[0..255] of TPinInfo'},
    'TPinInfo': {'x':INT,'y':INT,'cu':'Pointer','cno':INT,'tool':INT},
    'TIpRange': {'from':INT,'to':INT},
}
VALUES = {'defErrors.ok':('0',INT), 'Time.milisec':('2',INT),
          'ModelPbl.Message':('Fault.Message',TEXT), 'Model.chiptype':('chiptype','TModelKind')}
GLOBALS = {'pedTopology.check_on':BOOL, 'VisModel.Output':'Pointer', 'StdIO.StdOut':'Pointer'}


@dataclass(frozen=True)
class Signature:
    args: tuple = ()
    result: str = ''

    def declare(self, name, params=None):
        if params is None:
            params = [f'a{i}' for i in range(len(self.args))]
        decl = []
        for arg, param in zip(self.args, params):
            mode = 'var ' if arg.startswith('var ') else ''
            typ = arg.removeprefix('var ')
            if not mode and (typ.startswith('array of ') or typ==TEXT):
                mode = 'const '
            decl.append(mode+param+': '+typ)
        if decl:
            name += '('+'; '.join(decl)+')'
        if self.result:
            return 'function '+name+': '+self.result+';'
        return 'procedure '+name+';'


API = {}
def bind(keys, args=(), result=''):
    for key in keys.split():
        API[key] = Signature(tuple(args),result)


bind('Plotter.reset Args.ScanFlags StdIO.WriteLn')
bind('Plotter.origin', [INT]*2)
bind('Plotter.line', [INT]*4)
bind('Plotter.circ', [INT]*3)
bind('intRAM.SetAdr', [INT, INT, BOOL])
bind('intRAM.CoreWR', [INT,'TExWord'])
bind('intRAM.CoreRD', [INT], 'TExWord')
bind('ip.sethost', [INT], INT)
bind('ip.definedriver', [TEXT,'array of TIpRange',BOOL], INT)
bind('tskArgs.number', [TEXT,'var '+INT], BOOL)
bind('Args.TakeWord', ['var '+BUF])
bind('Args.Flag?', [CHAR], BOOL)
bind('Args.Num?', ['var '+INT], BOOL)
bind('Random.RanGe', [INT,INT], INT)
bind('cdsHeap.Allocate cdsHeap.Deallocate', ['var TExAddress',INT])
bind('ModelIO.ReadModel', [TEXT], 'PModel')
bind('Model.NewObject', ['TModelKind'], 'PModel')
bind('ModelIO.WriteModel BRDin.ReadBRD BRDout.WriteBRD VisModel.VisObject '
     'cdsEmul.Emulate cdsEmul.CalculateState', ['PModel'])
bind('Model.Tie', ['var Pointer','PModel'])
bind('Model.Iterate', ['var Pointer','TVisitModel'])
bind('GPHin.DoGPH', ['PModel',TEXT])
bind('GPHout.WriteGPH', [TEXT,'PModel'])
bind('GPHvis.DoGPH GPHtechnology.Restore GPHtechnology.Save '
     'Toshiba.PrintWindow Terminal.Show StdIO.WriteString', [TEXT])
bind('bmpGrafic.PrintChips bmpGrafic.PrintPins', ['PModel',INT])
bind('bmpGrafic.Print', ['PModel','Cardinal',TEXT])
bind('StdIO.AskStr Edit.ReadString', [TEXT,'var '+BUF])
bind('Terminal.print StdIO.print', [TEXT,ARGS])
bind('StdIO.Write', [CHAR])
bind('Streams.Why?', [INT,'var '+BUF])
bind('Image.image', ['var '+BUF,TEXT,ARGS])
bind('pedScreen.Text', [INT,TEXT])
bind('pedModel.cre_board', ['var PBoard'])
bind('pedModel.cre_ctype', ['var PPackage',INT,'PBoard'])
bind('pedModel.WriteModel', [TEXT,'PBoard'])
bind('Time.sys_time', [INT], INT)


TYPES.update({'pedModel.pin':'PPin','pedModel.chip':'PChip'})
POINTERS.update({'PPin':'TPin','PSignal':'TSignal','PChip':'TChip',
                 'PPinList':'array[0..65535] of PPin','PChipList':'array[0..65535] of PChip',
                 'PSignalList':'array[0..65535] of PSignal'})
FIELDS['TBoard'].update(chps='PChipList', sigs='PSignalList', cno=INT,sno=INT,x=INT,y=INT,lays='TExBits')
FIELDS['TChip'] = {'type':'PPackage','x':INT,'y':INT,'r':INT,'pno':INT,'name':'TName16',
                   'pins':'array[0..255] of TPin'}
FIELDS['TPin'] = dict(no=INT,sig='PSignal',chp='PChip')
FIELDS['TSignal'] = dict(name='TName16',pno=INT,pins='PPinList')
FIELDS['TModel'].update({k:INT for k in 'ctX ctY PinX PinY EPinNo PinNo XB YB RB No'.split()})
FIELDS['TModel'].update({k:'Pointer' for k in 'ExternalPins Signals TiedPins'.split()})
FIELDS['TModel'].update({k:'PModel' for k in 'Host Signal Chip Bus'.split()})
bind('Model.Lset',['var Pointer',INT,'PModel'])
bind('Model.Lget',['var Pointer',INT],'PModel')
bind('Model.Lsize',['var Pointer'],INT)
bind('Model.RemoveModel',['var PModel'])
bind('Model.Tag',['PModel'],'TModelKind')
bind('MathLib0.sqrt realMath.sqrt',['Single'],'Single')
bind('Strings.GetWord',['var '+BUF,'var '+BUF])
bind('StdIO.QueryLn',[TEXT],BOOL)
bind('StdIO.Show',[TEXT])
bind('Terminal.TransparentIn',[BOOL])
bind('Heap.OnOverflow Heap.on_overflow',[BOOL])
VALUES.update({'Heap.returnNIL':('True',BOOL),'Heap.return_nil':('True',BOOL),
               'ModelPbl.MemoryOverflow':('3',INT)})
bind('ModelPbl.RaiseInMe',[INT])
GLOBALS['ModelPbl.Message']='array[0..80] of AnsiChar'

VALUES.update({'Heap.return_NIL':('True',BOOL)})
bind('bitmap.oneH bitmap.oneL',[INT,INT,'Cardinal'])
bind('bitmap.fillH bitmap.fillL',['Cardinal'])
bind('bitmap.revealH bitmap.revealL bitmap.wait')

FIELDS['TModel'].update(ChipType='PModel',Pins='Pointer',Image='TExWord',
                        sType='TExBits',cValue=INT,Tag='TModelKind')
TYPES['StdIO.Stream']='Pointer'
VALUES['ASCII.NL']=('#30',CHAR)

TYPES['Model.List']='Pointer'

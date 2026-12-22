from pathlib import Path
import os, subprocess, tempfile, hashlib, zipfile
root = Path(__file__).resolve().parent
sdk = Path(os.environ['ANDROID_HOME'])
android = sdk/'platforms/android-35/android.jar'
d8 = sdk/'build-tools/36.0.0/lib/d8.jar'
version = next(s.split('=',1)[1] for s in (root/'module/module.prop').read_text(encoding='utf8').splitlines() if s.startswith('version='))
output = root/('HyperOS-NoVideoRingback-v'+version+'.zip')
with tempfile.TemporaryDirectory() as tmp:
    subprocess.run(['javac','--release','11','-encoding','UTF-8','-cp',android,'-d',tmp,root/'MiCrbt.java'],check=True)
    subprocess.run(['java','-cp',d8,'com.android.tools.r8.D8','--min-api','34','--lib',android,'--output',tmp,Path(tmp)/'MiCrbt.class'],check=True)
    with zipfile.ZipFile(output,'w') as z:
        for f in sorted((root/'module').iterdir())+[Path(tmp)/'classes.dex']:
            if f.suffix not in ('.sh','.prop','.dex'): continue
            i=zipfile.ZipInfo(f.name)
            i.create_system=3
            i.external_attr=(0o100755 if f.suffix=='.sh' else 0o100644)<<16
            data=f.read_bytes() if f.suffix=='.dex' else (f.read_text(encoding='utf8').rstrip()+'\n').encode()
            z.writestr(i,data)
with zipfile.ZipFile(output) as z:
    assert z.testzip() is None
print(output.name,hashlib.sha256(output.read_bytes()).hexdigest())

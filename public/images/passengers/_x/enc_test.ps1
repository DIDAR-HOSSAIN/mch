$ErrorActionPreference='Stop'
$out='C:\laragon\www\mch\public\images\passengers\_x\enc_test_res.txt'
"START $(Get-Date -Format o)" | Set-Content -Path $out
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public static class E2 {
 [DllImport("ole32.dll", PreserveSig=true)] public static extern int CoCreateInstance(ref Guid clsid, IntPtr outer, int ctx, ref Guid iid, out IntPtr pv);
 [DllImport("oleaut32.dll")] public static extern IntPtr SysAllocStringByteLen(byte[] p, uint len);
 [DllImport("oleaut32.dll")] public static extern uint SysStringByteLen(IntPtr b);
 [DllImport("oleaut32.dll")] public static extern void SysFreeString(IntPtr b);
 [UnmanagedFunctionPointer(CallingConvention.StdCall)] public delegate int EncDel(IntPtr self, int level, IntPtr pt, out IntPtr ct, out uint err);
 [UnmanagedFunctionPointer(CallingConvention.StdCall)] public delegate int DecDel(IntPtr self, IntPtr ct, out IntPtr pt, out uint err);
 [UnmanagedFunctionPointer(CallingConvention.StdCall)] public delegate uint RelDel(IntPtr self);
 public static IntPtr Create() {
   Guid clsid = new Guid("708860E0-F641-4611-8895-7D867DD3675B");
   Guid iid = new Guid("463ABECF-410D-407F-8AF5-0DF35A005CC8");
   IntPtr p;
   int hr = CoCreateInstance(ref clsid, IntPtr.Zero, 4, ref iid, out p);
   if (hr != 0) throw new Exception("CCI=0x"+hr.ToString("X8"));
   return p;
 }
 public static string Enc(int level, byte[] data) {
   IntPtr p = Create();
   IntPtr vt = Marshal.ReadIntPtr(p);
   IntPtr fn = Marshal.ReadIntPtr(vt, 4 * IntPtr.Size);
   EncDel del = (EncDel)Marshal.GetDelegateForFunctionPointer(fn, typeof(EncDel));
   IntPtr inp = SysAllocStringByteLen(data, (uint)data.Length);
   IntPtr outp = IntPtr.Zero; uint err = 0;
   int hr = del(p, level, inp, out outp, out err);
   string res = "HR=0x"+hr.ToString("X8")+" ERR="+err+" OUTLEN="+(outp==IntPtr.Zero?0:SysStringByteLen(outp));
   if (outp != IntPtr.Zero) { SysFreeString(outp); }
   SysFreeString(inp);
   Rel(p); return res;
 }
 public static string Dec(byte[] data) {
   IntPtr p = Create();
   IntPtr vt = Marshal.ReadIntPtr(p);
   IntPtr fn = Marshal.ReadIntPtr(vt, 5 * IntPtr.Size);
   DecDel del = (DecDel)Marshal.GetDelegateForFunctionPointer(fn, typeof(DecDel));
   IntPtr inp = SysAllocStringByteLen(data, (uint)data.Length);
   IntPtr outp = IntPtr.Zero; uint err = 0;
   int hr = del(p, inp, out outp, out err);
   string res = "HR=0x"+hr.ToString("X8")+" ERR="+err+" OUTLEN="+(outp==IntPtr.Zero?0:SysStringByteLen(outp));
   if (outp != IntPtr.Zero) SysFreeString(outp);
   SysFreeString(inp);
   Rel(p); return res;
 }
 static void Rel(IntPtr p) {
   IntPtr vt = Marshal.ReadIntPtr(p);
   IntPtr fn = Marshal.ReadIntPtr(vt, 2 * IntPtr.Size);
   RelDel del = (RelDel)Marshal.GetDelegateForFunctionPointer(fn, typeof(RelDel));
   del(p);
 }
}
'@
foreach ($lv in 0,2,3) {
  try { $r = [E2]::Enc($lv, [Text.Encoding]::UTF8.GetBytes("TEST123")) } catch { $r = "EX: "+$_.Exception.Message }
  Add-Content -Path $out -Value ("ENC_LV$lv " + $r)
  Write-Output ("ENC_LV$lv " + $r)
}
try { $r = [E2]::Dec([byte[]](1,2,3,4,5,6,7,8)) } catch { $r = "EX: "+$_.Exception.Message }
Add-Content -Path $out -Value ("DEC_GARBAGE " + $r)
Write-Output ("DEC_GARBAGE " + $r)
'

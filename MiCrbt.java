import android.os.IBinder;
import java.lang.reflect.Method;
public final class MiCrbt {
 public static void main(String[] args) {
  try {
   IBinder binder=(IBinder)Class.forName("android.os.ServiceManager").getMethod("getService",String.class).invoke(null,"miui.radio.extphone");
   if(binder==null) throw new IllegalStateException("服务未就绪");
   String iface="miui.telephony.IMiuiTelephony";
   if(!iface.equals(binder.getInterfaceDescriptor()))throw new IllegalStateException("接口不匹配");
   Object phone=Class.forName(iface+"$Stub").getMethod("asInterface",IBinder.class).invoke(null,binder);
   Method setter=Class.forName(iface).getMethod("setCrbtDisable",boolean.class);
   if(setter.getReturnType()!=void.class)throw new IllegalStateException("签名不匹配");
   if(args.length!=1)throw new IllegalArgumentException();
   if("probe".equals(args[0])){System.out.println("小米 CRBT 接口已确认");return;}
   if(!"off".equals(args[0])&&!"restore".equals(args[0]))throw new IllegalArgumentException();
   setter.invoke(phone,"off".equals(args[0]));
   System.out.println("小米电话服务已返回，目标："+args[0]);
  }catch(Throwable e){
   while(e.getCause()!=null)e=e.getCause();
   System.err.println(e);
   System.exit(1);
  }
 }
}

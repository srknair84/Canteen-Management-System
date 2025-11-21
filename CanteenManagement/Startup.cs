using Microsoft.Owin;
using Owin;

[assembly: OwinStartupAttribute(typeof(CanteenManagement.Startup))]
namespace CanteenManagement
{
    public partial class Startup {
        public void Configuration(IAppBuilder app) {
            ConfigureAuth(app);
        }
    }
}

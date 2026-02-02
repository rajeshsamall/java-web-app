package pack11;

import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSessionAttributeListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

@WebListener
public class SessionListner implements HttpSessionListener, HttpSessionAttributeListener
{
	@Override
	public void sessionCreated(HttpSessionEvent se) {
		System.out.println("session object initialized");
	}
	@Override
	public void sessionDestroyed(HttpSessionEvent se) {
		System.out.println("session destroyed");
	}
	@Override
	public void attributeAdded(HttpSessionBindingEvent se) {
		System.out.println("attribute added: "+se.getName());
	}
	@Override
	public void attributeRemoved(HttpSessionBindingEvent se) {
		System.out.println("attribute  removed");
	}

}

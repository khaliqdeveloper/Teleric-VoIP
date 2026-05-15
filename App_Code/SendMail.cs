using System;
using System.Collections.Generic;
using System.Net;
using System.Net.Mail;
using System.Web;

/// <summary>
/// Summary description for SendMail
/// </summary>
public class SendMail
{
    public SendMail()
    {
        //
        // TODO: Add constructor logic here
        //
    }
    public void SendGoDaddyMail(string to, string from, string cc, string smtp, int port, string password, string subject, string bodyContent)
    {
        MailMessage mail = new MailMessage();       
        mail.From = new MailAddress(from);       
        mail.To.Add(to);
        mail.CC.Add(cc);        
        mail.Subject = subject;       
        mail.Body = bodyContent;
        mail.IsBodyHtml = true;       
        SmtpClient SMTP = new SmtpClient(smtp);
        SMTP.Port = port;
        SMTP.Credentials = new NetworkCredential(from, password);       
        SMTP.Send(mail);
    }
    public void Mail(string from,string to,string subject,string body,bool isBodyHTML,string smtp,int port,string user,string password )
    {
        MailMessage mail = new MailMessage();
        mail.From = new MailAddress(from);
        mail.To.Add(to);
        //  mail.CC.Add(cc);
        mail.Subject = subject;
        mail.Body = body;
        mail.IsBodyHtml = isBodyHTML;
        SmtpClient SMTP = new SmtpClient(smtp);
        SMTP.Port = port;
        SMTP.Credentials = new NetworkCredential(user, password);
        SMTP.Send(mail);

    }
}
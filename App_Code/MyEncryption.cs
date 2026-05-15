using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Security.Cryptography;
using System.Text;
using System.Web;

/// <summary>
/// Summary description for MyEncryption
/// </summary>
public class MyEncryption
{
    /// <summary>
    ///     Methos for encrypting text
    /// </summary>
    /// <param name="toEncrypt"></param>
    /// <returns></returns>
    public string Encrypt(string toEncrypt)
    {
        var settingsReader = new AppSettingsReader();
        var encryptionKey = (string)settingsReader.GetValue("Us@#2018", typeof(string));
       
        var clearBytes = Encoding.Unicode.GetBytes(toEncrypt);
        using (var encryptor = Aes.Create())
        {
            var pdb = new Rfc2898DeriveBytes(encryptionKey,
                new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
            if (encryptor == null) return toEncrypt;
            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (var ms = new MemoryStream())
            {
                using (var cs = new CryptoStream(ms, encryptor.CreateEncryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(clearBytes, 0, clearBytes.Length);
                    cs.Close();
                }

                toEncrypt = Convert.ToBase64String(ms.ToArray());
            }
        }

        return toEncrypt;
    }

    /// <summary>
    ///     Decrypt encrypted string
    /// </summary>
    /// <param name="cipherText"></param>
    /// <returns>String</returns>
    public string Decrypt(string cipherText)
    {
        var settingsReader = new AppSettingsReader();
        var encryptionKey = (string)settingsReader.GetValue("Us@#2018", typeof(string));
        var cipherBytes = Convert.FromBase64String(cipherText);
        using (var encryptor = Aes.Create())
        {
            var pdb = new Rfc2898DeriveBytes(encryptionKey,
                new byte[] { 0x49, 0x76, 0x61, 0x6e, 0x20, 0x4d, 0x65, 0x64, 0x76, 0x65, 0x64, 0x65, 0x76 });
            if (encryptor == null) return cipherText;

            encryptor.Key = pdb.GetBytes(32);
            encryptor.IV = pdb.GetBytes(16);
            using (var ms = new MemoryStream())
            {
                using (var cs = new CryptoStream(ms, encryptor.CreateDecryptor(), CryptoStreamMode.Write))
                {
                    cs.Write(cipherBytes, 0, cipherBytes.Length);
                    cs.Close();
                }

                cipherText = Encoding.Unicode.GetString(ms.ToArray());
            }
        }

        return cipherText;
    }

}
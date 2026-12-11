@echo off
echo --------------------------------------------------
echo Generating a secure key, please wait...
echo --------------------------------------------------

:: Create a temporary Java file
echo import java.security.SecureRandom; > TempKeyGen.java
echo import java.util.Base64; >> TempKeyGen.java
echo public class TempKeyGen { >> TempKeyGen.java
echo     public static void main(String[] args) { >> TempKeyGen.java
echo         byte[] key = new byte[32]; >> TempKeyGen.java
echo         new SecureRandom().nextBytes(key); >> TempKeyGen.java
echo         System.out.println(Base64.getEncoder().encodeToString(key)); >> TempKeyGen.java
echo     } >> TempKeyGen.java
echo } >> TempKeyGen.java

:: Run the Java file directly (Works in Java 11+)
java TempKeyGen.java

echo --------------------------------------------------
:: Clean up the temporary file
del TempKeyGen.java
echo.
pause
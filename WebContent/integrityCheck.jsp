<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
 <%-- <h2>Integrity Check Example</h2>
    <p>Original Data Hash: ${dataHash}</p>
    <!-- Optional: Verify on client side using JavaScript (for demo) -->
    <script>
        async function computeHash(text) {
            const encoder = new TextEncoder();
            const data = encoder.encode(text);
            const hashBuffer = await crypto.subtle.digest('SHA-256', data);
            const hashArray = Array.from(new Uint8Array(hashBuffer));
            const hashHex = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');
            return hashHex;
        }

        const originalData = '<%= request.getAttribute("originalData") %>';
        const serverHash = '<%= request.getAttribute("dataHash") %>';

        computeHash(originalData).then(clientHash => {
            const result = (clientHash === serverHash) ? "✔️ Match" : "❌ Mismatch";
            document.body.innerHTML += `<p><strong>Client-side Check:</strong> ${result}</p>`;
        });
    </script>

    <!-- Form to simulate data submission with hash -->
    <form action="VerifyIntegrityServlet" method="POST">
        <input type="hidden" name="dataHash" value="${dataHash}" />
        <label for="data">Enter Data to Verify Integrity:</label>
        <input type="text" id="data" name="data" required />
         <p>Your hashed email is:</p>
    <pre>${dataHash}</pre> <!-- Display the hashed email -->
        <input type="submit" value="VerifyIntegrityServlet" /> --%>
         <h2>Integrity Check Result</h2>

    <p><strong>You submitted:</strong></p>
    <pre>${originalData}</pre>

    <p><strong>SHA-256 Hash:</strong></p>
    <pre>${dataHash}</pre>

    <hr>

    <script>
        async function verifyHash() {
            const inputData = `<%= request.getAttribute("originalData") %>`;
            const serverHash = `<%= request.getAttribute("dataHash") %>`;

            const encoder = new TextEncoder();
            const data = encoder.encode(inputData);
            const hashBuffer = await crypto.subtle.digest('SHA-256', data);
            const hashArray = Array.from(new Uint8Array(hashBuffer));
            const clientHash = hashArray.map(b => b.toString(16).padStart(2, '0')).join('');

            const result = (clientHash === serverHash) ? "✔️ Match" : "❌ Mismatch";
            document.body.innerHTML += `<p><strong>Client-Side Verification:</strong> ${result}</p>`;
        }

        verifyHash();
    </script>
 <!-- Form to simulate data submission with hash -->
    <form action="VerifyIntegrityServlet" method="POST">
        <input type="hidden" name="dataHash" value="${dataHash}" />
        <label for="data">Enter Data to Verify Integrity:</label>
        <input type="text" id="data" name="data" required />
         <p>Your hashed email is:</p>
    <pre>${dataHash}</pre> <!-- Display the hashed email -->
        <input type="submit" value="VerifyIntegrityServlet" />
</pre> <!-- Display the hashed email -->
        <input type="submit" value="VerifyIntegrityServlet" /> 
    <br><br>
    <a href="index.jsp">Back</a>
        
    </form>
</body>
</html>
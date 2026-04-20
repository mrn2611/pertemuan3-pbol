<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Hasil Data Mahasiswa</title>
    <style>
        body {
            font-family: Arial;
            background-color: #eef2f7;
        }
        .container {
            width: 700px;
            margin: 40px auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        table, th, td {
            border: 1px solid #ccc;
        }
        th {
            background-color: #007bff;
            color: white;
            padding: 10px;
        }
        td {
            padding: 10px;
        }
        h2 {
            text-align: center;
        }
        .all-param {
            margin-top: 30px;
            background: #f8f9fa;
            padding: 15px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Hasil Input Mahasiswa</h2>

<%
    // Ambil data
    String nim = request.getParameter("nim");
    String nama = request.getParameter("nama");
    String email = request.getParameter("email");
    String telepon = request.getParameter("telepon");
    String prodi = request.getParameter("prodi");
    String jk = request.getParameter("jk");
    String alamat = request.getParameter("alamat");

    String[] hobi = request.getParameterValues("hobi");
%>

    <table>
        <tr>
            <th>Field</th>
            <th>Data</th>
        </tr>
        <tr>
            <td>NIM</td>
            <td><%= nim %></td>
        </tr>
        <tr>
            <td>Nama</td>
            <td><%= nama %></td>
            <tr>
    <td>Email</td>
    <td><%= email %></td>
</tr>
<tr>
    <td>Nomor Telepon</td>
    <td><%= telepon %></td>
</tr>
        </tr>
        <tr>
            <td>Program Studi</td>
            <td><%= prodi %></td>
        </tr>
        <tr>
            <td>Jenis Kelamin</td>
            <td><%= jk %></td>
        </tr>
        <tr>
            <td>Hobi</td>
            <td>
                <%
                    if (hobi != null) {
                        for (int i = 0; i < hobi.length; i++) {
                            out.print(hobi[i] + "<br>");
                        }
                    }
                %>
            </td>
        </tr>
        <tr>
            <td>Alamat</td>
            <td><%= alamat %></td>
        </tr>
    </table>

    <div class="all-param">
        <h3>Semua Parameter (Looping)</h3>

        <table>
            <tr>
                <th>Parameter</th>
                <th>Nilai</th>
            </tr>

            <%
                Enumeration<String> paramNames = request.getParameterNames();

                while(paramNames.hasMoreElements()) {
                    String paramName = paramNames.nextElement();
                    String[] paramValues = request.getParameterValues(paramName);
            %>
            <tr>
                <td><%= paramName %></td>
                <td>
                    <%
                        for(int i = 0; i < paramValues.length; i++) {
                            out.print(paramValues[i] + " ");
                        }
                    %>
                </td>
            </tr>
            <%
                }
            %>
        </table>
    </div>

</div>

</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Form Mahasiswa</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f4f6f9;
        }
        .container {
            width: 420px;
            margin: 50px auto;
            padding: 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
        }
        input, select, textarea {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
        }
        .radio, .checkbox {
            width: auto;
        }
        .btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Form Data Mahasiswa</h2>

    <form action="prosesMahasiswa.jsp" method="post">
        
        NIM:
        <input type="text" name="nim" required>

        Nama:
        <input type="text" name="nama" required>

        Email:
        <input type="email" name="email" placeholder="contoh@email.com" required>

        Nomor Telepon:
        <input type="tel" name="telepon" placeholder="08xxxxxxxxxx" required>

        Program Studi:
        <select name="prodi">
            <option value="Informatika">Informatika</option>
            <option value="Sistem Informasi">Sistem Informasi</option>
            <option value="Teknik Komputer">Teknik Komputer</option>
        </select>

        Jenis Kelamin:<br>
        <input type="radio" name="jk" value="Laki-laki" class="radio"> Laki-laki
        <input type="radio" name="jk" value="Perempuan" class="radio"> Perempuan
        <br><br>

        Hobi:<br>
        <input type="checkbox" name="hobi" value="Membaca" class="checkbox"> Membaca
        <input type="checkbox" name="hobi" value="Olahraga" class="checkbox"> Olahraga
        <input type="checkbox" name="hobi" value="Gaming" class="checkbox"> Gaming
        <br><br>

        Alamat:
        <textarea name="alamat"></textarea>

        <input type="submit" value="Kirim" class="btn">
    </form>
</div>

</body>
</html>
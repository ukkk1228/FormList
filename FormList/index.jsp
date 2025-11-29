<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Servlet/JSPの基礎を学ぼう</title>
</head>

<body>
    <h2>Webアプリへようこそ！</h2>
    <a href="<%= request.getContextPath() %>/form">お問い合わせフォーム</a>
<a href="<%= request.getContextPath() %>/show-list">問い合わせ一覧</a>

</html>
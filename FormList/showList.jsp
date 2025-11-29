<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="forms.model.Form" %>

<html>
<head>
    <meta charset="UTF-8">
    <title>問い合わせ一覧</title>
</head>
<body>
<h2>問い合わせ一覧</h2>

<table border="1" cellpadding="5">
    <tr>
        <th>名前</th>
        <th>メールアドレス</th>
        <th>お問い合わせ内容</th>
        <th>編集/削除</th>
    </tr>
<%
    List<Form> formList = (List<Form>) request.getAttribute("formList");
    if (formList != null) {
        for (Form f : formList) {
%>
    <tr>
        <td><%= f.getName() %></td>
        <td><%= f.getEmail() %></td>
        <td><%= f.getMessage() %></td>
        <td>
            <a href="<%= request.getContextPath() %>/form?action=edit&id=<%= f.getId() %>">編集</a> |
            <a href="<%= request.getContextPath() %>/form?action=delete&id=<%= f.getId() %>"
               onclick="return confirm('削除してよろしいですか?');">削除</a>
        </td>
    </tr>
<%
        }
    }
%>
</table>

<a href="<%= request.getContextPath() %>/form">戻る</a>
</body>
</html>

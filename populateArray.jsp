<%-- 
    Document   : populateArray
    Created on : 14 Apr 2026, 3:09:17 pm
    Author     : iffah
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Populate Array</title>

    <style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(to right, #e8f5e9, #f1f8e9);
        color: #2e7d32;
        padding: 20px;
    }

    h2 {
        text-align: center;
        color: #1b5e20;
    }

    table {
        border-collapse: collapse;
        width: 70%;
        margin: 30px auto;
        background-color: #ffffff;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    th {
        background-color: #66bb6a;
        color: white;
        padding: 12px;
    }

    td {
        padding: 10px;
        text-align: center;
    }

    tr:nth-child(even) {
        background-color: #f1f8e9;
    }

    tr:hover {
        background-color: #c8e6c9;
        transition: 0.3s;
    }
    </style>
</head>

<body>

<h2>Read Java array and populate it into HTML table</h2>

<%
    String[] salesman = {"Salesman 1", "Salesman 2", "Salesman 3"};
    
    int[][] sales = {
        {2500, 2100, 2200},
        {2000, 1900, 2400},
        {1800, 2200, 2450}
    };
%>

<table>
    <tr>
        <th>Salesman</th>
        <th>Jan</th>
        <th>Feb</th>
        <th>Mar</th>
        <th>Total</th>
    </tr>

<%
    for(int i = 0; i < salesman.length; i++){
        int total = 0;
%>
    <tr>
        <td><%= salesman[i] %></td>
        <td><%= sales[i][0] %></td>
        <td><%= sales[i][1] %></td>
        <td><%= sales[i][2] %></td>

<%
        // kira jumlah
        for(int j = 0; j < sales[i].length; j++){
            total += sales[i][j];
        }
%>

        <td><%= total %></td>
    </tr>
<%
    }
%>

</table>

</body>
</html>
package com.intr.utils;

import java.sql.PreparedStatement;
import java.sql.SQLException;

import org.apache.ibatis.type.JdbcType;

public class EditorTypeHandler extends TypeHandler {

    // 에디터 콘텐츠 저장 시 XSS 방어
    @Override
    public void setNonNullParameter(PreparedStatement ps, int i, String parameter, JdbcType jdbcType) throws SQLException {
        super.setNonNullParameter(ps, i, XssUtils.sanitize(parameter), jdbcType);
    }
}

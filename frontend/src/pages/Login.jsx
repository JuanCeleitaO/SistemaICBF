// src/pages/Login.jsx
import { Form, Input, Button, Select, Card, Typography } from 'antd';
import { UserOutlined, LockOutlined } from '@ant-design/icons';
import { useNavigate } from 'react-router-dom';
import { authService } from '../services/api';
import { useAuth } from '../context/AuthContext';

const { Title, Text } = Typography;

const Login = () => {
  const navigate = useNavigate();
  const { login } = useAuth();
  const [form] = Form.useForm();

  const onFinish = async (valores) => {
    try {
      const res = await authService.login(valores);
      const { token, usuario: datosUsuario } = res.data;
      localStorage.setItem('token', token);
      localStorage.setItem('usuario', JSON.stringify(datosUsuario));
      window.location.replace('/dashboard');
    } catch (error) {
      alert(error.response?.data?.mensaje || 'Error al iniciar sesión');
    }
  };

  return (
    <div style={{
      minHeight: '100vh',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      background: '#f0f2f5'
    }}>
      <Card style={{ width: 400, boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}>
        <div style={{ textAlign: 'center', marginBottom: 24 }}>
          <Title level={3} style={{ color: '#1890ff', marginBottom: 4 }}>
            🏠 Bienestar Familiar
          </Title>
          <Text type="secondary">Sistema de Gestión ICBF</Text>
        </div>

        <Form form={form} onFinish={onFinish} layout="vertical">
          <Form.Item
            name="numero_identificacion"
            label="Número de Identificación"
            rules={[{ required: true, message: 'Ingresa tu cédula' }]}
          >
            <Input prefix={<UserOutlined />} placeholder="Cédula de ciudadanía" size="large" />
          </Form.Item>

          <Form.Item
            name="contrasenia"
            label="Contraseña"
            rules={[{ required: true, message: 'Ingresa tu contraseña' }]}
          >
            <Input.Password prefix={<LockOutlined />} placeholder="Contraseña" size="large" />
          </Form.Item>

          <Form.Item
            name="tipo_usuario"
            label="Tipo de usuario"
            rules={[{ required: true, message: 'Selecciona tu rol' }]}
          >
            <Select size="large" placeholder="Selecciona tu rol">
              <Select.Option value="admin">Administrador</Select.Option>
              <Select.Option value="madresustituta">Madre Sustituta</Select.Option>
              <Select.Option value="parentesco">Parentesco</Select.Option>
              <Select.Option value="redapoyo">Red de Apoyo</Select.Option>
            </Select>
          </Form.Item>

          <Form.Item>
            <Button type="primary" htmlType="submit" block size="large">
              Iniciar Sesión
            </Button>
          </Form.Item>
        </Form>
      </Card>
    </div>
  );
};

export default Login;

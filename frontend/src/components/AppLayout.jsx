// src/components/AppLayout.jsx
import { Layout, Menu, Button, Avatar, Typography, Space } from 'antd';
import {
  DashboardOutlined,
  HeartOutlined,
  TeamOutlined,
  LogoutOutlined,
  FileTextOutlined,
} from '@ant-design/icons';
import { useNavigate, useLocation, Outlet } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

const { Header, Sider, Content } = Layout;
const { Text } = Typography;

const AppLayout = () => {
  const navigate = useNavigate();
  const location = useLocation();
  const { usuario, logout, esAdmin } = useAuth();

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  const menuItems = [
    { key: '/dashboard', icon: <DashboardOutlined />, label: 'Dashboard' },
    { key: '/ninios', icon: <HeartOutlined />, label: 'Niños' },
    { key: '/madres', icon: <TeamOutlined />, label: 'Madres Sustitutas' },
    ...(esAdmin() ? [{ key: '/logs', icon: <FileTextOutlined />, label: 'Logs (MongoDB)' }] : []),
  ];

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider width={220} theme="dark">
        <div style={{ padding: '16px', textAlign: 'center', borderBottom: '1px solid #2d2d2d' }}>
          <Text style={{ color: 'white', fontSize: 16, fontWeight: 'bold' }}>
            🏠 ICBF
          </Text>
          <br />
          <Text style={{ color: '#aaa', fontSize: 12 }}>Bienestar Familiar</Text>
        </div>
        <Menu
          theme="dark"
          mode="inline"
          selectedKeys={[location.pathname]}
          items={menuItems}
          onClick={({ key }) => navigate(key)}
          style={{ marginTop: 8 }}
        />
      </Sider>

      <Layout>
        <Header style={{
          background: '#fff',
          padding: '0 24px',
          display: 'flex',
          justifyContent: 'flex-end',
          alignItems: 'center',
          boxShadow: '0 1px 4px rgba(0,0,0,0.1)'
        }}>
          <Space>
            <Avatar style={{ background: '#1890ff' }}>
              {usuario?.nombre?.charAt(0)}
            </Avatar>
            <Text>{usuario?.nombre}</Text>
            <Text type="secondary" style={{ fontSize: 12 }}>({usuario?.tipo_usuario})</Text>
            <Button icon={<LogoutOutlined />} onClick={handleLogout} type="text" danger>
              Salir
            </Button>
          </Space>
        </Header>

        <Content style={{ margin: '24px', background: '#fff', padding: 24, borderRadius: 8, minHeight: 360 }}>
          <Outlet />
        </Content>
      </Layout>
    </Layout>
  );
};

export default AppLayout;

// src/pages/Dashboard.jsx
import { Row, Col, Card, Statistic, Typography } from 'antd';
import { UserOutlined, MedicineBoxOutlined, HeartOutlined, TeamOutlined } from '@ant-design/icons';
import { useAuth } from '../context/AuthContext';
import { useEffect, useState } from 'react';
import { ninioService, madreService } from '../services/api';

const { Title, Text } = Typography;

const Dashboard = () => {
  const { usuario } = useAuth();
  const [stats, setStats] = useState({ ninios: 0, madres: 0 });

  useEffect(() => {
    const cargarStats = async () => {
      try {
        const [niniosRes, madresRes] = await Promise.all([
          ninioService.getAll(),
          madreService.getAll(),
        ]);
        setStats({
          ninios: niniosRes.data.length,
          madres: madresRes.data.length,
        });
      } catch (error) {
        // Sin datos, continuar
      }
    };
    cargarStats();
  }, []);

  return (
    <div>
      <Title level={4}>Bienvenido, {usuario?.nombre}</Title>
      <Text type="secondary">Rol: {usuario?.tipo_usuario}</Text>

      <Row gutter={16} style={{ marginTop: 24 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="Niños registrados"
              value={stats.ninios}
              prefix={<HeartOutlined style={{ color: '#ff4d4f' }} />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="Madres sustitutas"
              value={stats.madres}
              prefix={<TeamOutlined style={{ color: '#52c41a' }} />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="Base de datos"
              value="PostgreSQL"
              prefix={<MedicineBoxOutlined style={{ color: '#1890ff' }} />}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="Logs (NoSQL)"
              value="MongoDB"
              prefix={<UserOutlined style={{ color: '#faad14' }} />}
            />
          </Card>
        </Col>
      </Row>
    </div>
  );
};

export default Dashboard;

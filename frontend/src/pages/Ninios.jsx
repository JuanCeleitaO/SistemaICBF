// src/pages/Ninios.jsx
import { Table, Button, Tag, Input, Space, Typography } from 'antd';
import { SearchOutlined, EyeOutlined } from '@ant-design/icons';
import { useEffect, useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ninioService } from '../services/api';

const { Title } = Typography;

const Ninios = () => {
  const [ninios, setNinios] = useState([]);
  const [loading, setLoading] = useState(true);
  const [busqueda, setBusqueda] = useState('');
  const navigate = useNavigate();

  useEffect(() => {
    cargarNinios();
  }, []);

  const cargarNinios = async () => {
    try {
      const res = await ninioService.getAll();
      setNinios(res.data);
    } catch (error) {
      console.error('Error al cargar los niños', error);
    } finally {
      setLoading(false);
    }
  };

  const niniosFiltrados = ninios.filter((n) =>
    n['Nombre Completo']?.toLowerCase().includes(busqueda.toLowerCase()) ||
    n.numero_identificacion?.includes(busqueda)
  );

  const columnas = [
    {
      title: 'Identificación',
      dataIndex: 'numero_identificacion',
      key: 'identificacion',
    },
    {
      title: 'Nombre Completo',
      dataIndex: 'Nombre Completo',
      key: 'nombre',
    },
    {
      title: 'Edad',
      dataIndex: 'edad',
      key: 'edad',
      render: (edad) => edad ? `${edad} años` : '-',
    },
    {
      title: 'Peso',
      dataIndex: 'peso',
      key: 'peso',
      render: (peso) => peso ? `${peso} kg` : '-',
    },
    {
      title: 'Acciones',
      key: 'acciones',
      render: (_, record) => (
        <Button
          icon={<EyeOutlined />}
          onClick={() => navigate(`/ninios/${record.numero_identificacion}`)}
          type="link"
        >
          Ver detalle
        </Button>
      ),
    },
  ];

  return (
    <div>
      <Title level={4}>Niños registrados</Title>
      <Space style={{ marginBottom: 16 }}>
        <Input
          placeholder="Buscar por nombre o cédula..."
          prefix={<SearchOutlined />}
          value={busqueda}
          onChange={(e) => setBusqueda(e.target.value)}
          style={{ width: 300 }}
        />
      </Space>
      <Table
        columns={columnas}
        dataSource={niniosFiltrados}
        loading={loading}
        rowKey="numero_identificacion"
        pagination={{ pageSize: 10 }}
      />
    </div>
  );
};

export default Ninios;

// src/pages/Madres.jsx
import { Table, Tag, Typography, message } from 'antd';
import { useEffect, useState } from 'react';
import { madreService } from '../services/api';

const { Title } = Typography;

const Madres = () => {
  const [madres, setMadres] = useState([]);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    madreService.getAll()
      .then((res) => setMadres(res.data))
      .catch(() => message.error('Error cargando madres'))
      .finally(() => setLoading(false));
  }, []);

  const columnas = [
    { title: 'Cédula', dataIndex: 'cedula', key: 'cedula' },
    { title: 'Nombre', dataIndex: 'Nombre Completo', key: 'nombre' },
    { title: 'Edad', dataIndex: 'Edad', key: 'edad', render: (e) => `${e} años` },
    { title: 'Niños a cargo', dataIndex: 'total', key: 'total', render: (t) => <Tag color="blue">{t}</Tag> },
    { title: 'Experiencia', dataIndex: 'Experiencia', key: 'exp' },
    { title: 'Teléfono', dataIndex: 'telefono', key: 'tel' },
    { title: 'Estado', dataIndex: 'nombre_estado', key: 'estado', render: (e) => <Tag color={e === 'Activo' ? 'green' : 'red'}>{e}</Tag> },
  ];

  return (
    <div>
      <Title level={4}>Madres Sustitutas</Title>
      <Table
        columns={columnas}
        dataSource={madres}
        loading={loading}
        rowKey="cedula"
        pagination={{ pageSize: 10 }}
      />
    </div>
  );
};

export default Madres;

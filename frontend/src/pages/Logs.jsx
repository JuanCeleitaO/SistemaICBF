// src/pages/Logs.jsx
import { Table, Tag, Typography, Alert, message } from 'antd';
import { useEffect, useState } from 'react';
import { logService } from '../services/api';

const { Title } = Typography;

const Logs = () => {
  const [logs, setLogs] = useState([]);
  const [loading, setLoading] = useState(true);
  const [mongoDisponible, setMongoDisponible] = useState(true);

  useEffect(() => {
    logService.getAll()
      .then((res) => setLogs(res.data))
      .catch(() => {
        setMongoDisponible(false);
        message.warning('MongoDB no disponible');
      })
      .finally(() => setLoading(false));
  }, []);

  const columnas = [
    { title: 'Usuario', dataIndex: 'usuario', key: 'usuario' },
    { title: 'Identificación', dataIndex: 'numero_identificacion', key: 'id' },
    { title: 'Rol', dataIndex: 'tipo_usuario', key: 'rol', render: (r) => <Tag>{r}</Tag> },
    { title: 'Acción', dataIndex: 'accion', key: 'accion', render: (a) => <Tag color="blue">{a}</Tag> },
    { title: 'Fecha', dataIndex: 'fecha', key: 'fecha', render: (f) => new Date(f).toLocaleString('es-CO') },
  ];

  return (
    <div>
      <Title level={4}>Logs de Sesión (MongoDB)</Title>
      {!mongoDisponible && (
        <Alert
          message="MongoDB no está instalado o no está corriendo"
          description="Descárgalo desde https://www.mongodb.com/try/download/community e instálalo en Windows. Luego reinicia el backend."
          type="warning"
          showIcon
          style={{ marginBottom: 16 }}
        />
      )}
      <Table
        columns={columnas}
        dataSource={logs}
        loading={loading}
        rowKey="_id"
        pagination={{ pageSize: 20 }}
      />
    </div>
  );
};

export default Logs;

// src/pages/NinioDetalle.jsx
import { Tabs, Table, Button, Form, Input, Select, DatePicker, Modal, message, Descriptions, Tag, Typography, Space } from 'antd';
import { PlusOutlined, ArrowLeftOutlined } from '@ant-design/icons';
import { useEffect, useState } from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { ninioService } from '../services/api';
import dayjs from 'dayjs';

const { Title } = Typography;

const NinioDetalle = () => {
  const { id } = useParams();
  const navigate = useNavigate();
  const [ninio, setNinio] = useState(null);
  const [citas, setCitas] = useState([]);
  const [medicamentos, setMedicamentos] = useState([]);
  const [actividades, setActividades] = useState([]);
  const [comportamiento, setComportamiento] = useState([]);
  const [modalCita, setModalCita] = useState(false);
  const [modalMed, setModalMed] = useState(false);
  const [modalComp, setModalComp] = useState(false);
  const [formCita] = Form.useForm();
  const [formMed] = Form.useForm();
  const [formComp] = Form.useForm();

  useEffect(() => {
    cargarTodo();
  }, [id]);

  const cargarTodo = async () => {
    try {
      const [ninioRes, citasRes, medRes, actRes, compRes] = await Promise.all([
        ninioService.getById(id),
        ninioService.getCitas(id),
        ninioService.getMedicamentos(id),
        ninioService.getActividades(id),
        ninioService.getComportamiento(id),
      ]);
      setNinio(ninioRes.data);
      setCitas(citasRes.data);
      setMedicamentos(medRes.data);
      setActividades(actRes.data);
      setComportamiento(compRes.data);
    } catch (error) {
      message.error('Error cargando información del niño');
    }
  };

  const registrarCita = async (valores) => {
    try {
      await ninioService.registrarCita(id, {
        ...valores,
        fecha_cita: valores.fecha_cita.format('YYYY-MM-DD'),
      });
      message.success('Cita registrada');
      setModalCita(false);
      formCita.resetFields();
      cargarTodo();
    } catch (error) {
      message.error('Error registrando cita');
    }
  };

  const registrarMedicamento = async (valores) => {
    try {
      await ninioService.registrarMedicamento(id, {
        ...valores,
        fecha_inicio: valores.fecha_inicio.format('YYYY-MM-DD'),
        fecha_final: valores.fecha_final?.format('YYYY-MM-DD'),
      });
      message.success('Medicamento registrado');
      setModalMed(false);
      formMed.resetFields();
      cargarTodo();
    } catch (error) {
      message.error('Error registrando medicamento');
    }
  };

  const registrarComportamiento = async (valores) => {
    try {
      await ninioService.registrarComportamiento(id, {
        ...valores,
        fecha_registro: valores.fecha_registro.format('YYYY-MM-DD'),
      });
      message.success('Comportamiento registrado');
      setModalComp(false);
      formComp.resetFields();
      cargarTodo();
    } catch (error) {
      message.error('Error registrando comportamiento');
    }
  };

  const columnaCitas = [
    { title: 'Fecha', dataIndex: 'fecha_cita', key: 'fecha' },
    { title: 'Doctor', dataIndex: 'nombre_doctor', key: 'doctor' },
    { title: 'Especialidad', dataIndex: 'nombre_especialidad', key: 'especialidad' },
    { title: 'Descripción', dataIndex: 'descripcion', key: 'descripcion' },
    {
      title: 'Estado', dataIndex: 'nombre_estado', key: 'estado',
      render: (e) => <Tag color={e === 'Activo' ? 'green' : 'default'}>{e}</Tag>
    },
  ];

  const columnaMed = [
    { title: 'Nombre', dataIndex: 'nombre', key: 'nombre' },
    { title: 'Dosificación', dataIndex: 'dosificacion', key: 'dosificacion' },
    { title: 'Frecuencia (h)', dataIndex: 'frecuencia', key: 'frecuencia' },
    { title: 'Inicio', dataIndex: 'fecha_inicio', key: 'inicio' },
    { title: 'Fin', dataIndex: 'fecha_final', key: 'fin', render: (f) => f || 'Sin fecha' },
    {
      title: 'Estado', dataIndex: 'nombre_estado', key: 'estado',
      render: (e) => <Tag color={e === 'Activo' ? 'green' : 'red'}>{e}</Tag>
    },
  ];

  const columnaComp = [
    { title: 'Fecha', dataIndex: 'fecha_registro', key: 'fecha' },
    { title: 'Descripción', dataIndex: 'descripcion', key: 'descripcion' },
    { title: 'Observaciones', dataIndex: 'observaciones', key: 'obs', render: (o) => o || '-' },
  ];

  const tabs = [
    {
      key: 'info',
      label: 'Información',
      children: ninio && (
        <Descriptions bordered column={2}>
          <Descriptions.Item label="Nombre">{ninio.nombre_completo} {ninio.apellido_completo}</Descriptions.Item>
          <Descriptions.Item label="Identificación">{ninio.numero_identificacion}</Descriptions.Item>
          <Descriptions.Item label="Edad">{ninio.edad} años</Descriptions.Item>
          <Descriptions.Item label="Sexo">{ninio.sexo === 'M' ? 'Masculino' : 'Femenino'}</Descriptions.Item>
          <Descriptions.Item label="Peso">{ninio.peso} kg</Descriptions.Item>
          <Descriptions.Item label="Estatura">{ninio.estatura} cm</Descriptions.Item>
          <Descriptions.Item label="IMC" span={2}><Tag color="blue">{ninio.imc}</Tag></Descriptions.Item>
          <Descriptions.Item label="Barrio">{ninio.barrio}</Descriptions.Item>
          <Descriptions.Item label="Dirección">{ninio.direccion}</Descriptions.Item>
          <Descriptions.Item label="Motivo ingreso" span={2}>{ninio.motivo}</Descriptions.Item>
        </Descriptions>
      ),
    },
    {
      key: 'citas',
      label: `Citas médicas (${citas.length})`,
      children: (
        <>
          <Button icon={<PlusOutlined />} type="primary" onClick={() => setModalCita(true)} style={{ marginBottom: 16 }}>
            Nueva cita
          </Button>
          <Table columns={columnaCitas} dataSource={citas} rowKey="id_citamedica" size="small" />
        </>
      ),
    },
    {
      key: 'medicamentos',
      label: `Medicamentos (${medicamentos.length})`,
      children: (
        <>
          <Button icon={<PlusOutlined />} type="primary" onClick={() => setModalMed(true)} style={{ marginBottom: 16 }}>
            Nuevo medicamento
          </Button>
          <Table columns={columnaMed} dataSource={medicamentos} rowKey="id_medicamento" size="small" />
        </>
      ),
    },
    {
      key: 'comportamiento',
      label: `Comportamiento (${comportamiento.length})`,
      children: (
        <>
          <Button icon={<PlusOutlined />} type="primary" onClick={() => setModalComp(true)} style={{ marginBottom: 16 }}>
            Registrar comportamiento
          </Button>
          <Table columns={columnaComp} dataSource={comportamiento} rowKey="id_comportamiento" size="small" />
        </>
      ),
    },
  ];

  return (
    <div>
      <Space style={{ marginBottom: 16 }}>
        <Button icon={<ArrowLeftOutlined />} onClick={() => navigate('/ninios')}>Volver</Button>
        <Title level={4} style={{ margin: 0 }}>
          {ninio ? `${ninio.nombre_completo} ${ninio.apellido_completo}` : 'Cargando...'}
        </Title>
      </Space>

      <Tabs items={tabs} />

      {/* Modal Cita */}
      <Modal title="Nueva cita médica" open={modalCita} onCancel={() => setModalCita(false)} footer={null}>
        <Form form={formCita} onFinish={registrarCita} layout="vertical">
          <Form.Item name="fecha_cita" label="Fecha" rules={[{ required: true }]}>
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="nombre_doctor" label="Doctor" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="fk_especialidad" label="Especialidad">
            <Select>
              <Select.Option value={1}>Pediatría</Select.Option>
              <Select.Option value={2}>Neurología</Select.Option>
              <Select.Option value={3}>Cardiología</Select.Option>
              <Select.Option value={11}>Psiquiatría</Select.Option>
              <Select.Option value={15}>Nutrición Infantil</Select.Option>
            </Select>
          </Form.Item>
          <Form.Item name="descripcion" label="Descripción" rules={[{ required: true }]}>
            <Input.TextArea rows={3} />
          </Form.Item>
          <Form.Item name="observaciones" label="Observaciones">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Form.Item name="asitio" label="¿Asistió?">
            <Select>
              <Select.Option value={true}>Sí</Select.Option>
              <Select.Option value={false}>No</Select.Option>
            </Select>
          </Form.Item>
          <Button type="primary" htmlType="submit" block>Registrar</Button>
        </Form>
      </Modal>

      {/* Modal Medicamento */}
      <Modal title="Nuevo medicamento" open={modalMed} onCancel={() => setModalMed(false)} footer={null}>
        <Form form={formMed} onFinish={registrarMedicamento} layout="vertical">
          <Form.Item name="nombre" label="Medicamento" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="dosificacion" label="Dosificación (mg)" rules={[{ required: true }]}>
            <Input type="number" />
          </Form.Item>
          <Form.Item name="frecuencia" label="Frecuencia (horas)" rules={[{ required: true }]}>
            <Input type="number" />
          </Form.Item>
          <Form.Item name="fecha_inicio" label="Fecha inicio" rules={[{ required: true }]}>
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="fecha_final" label="Fecha fin">
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="descripcion" label="Descripción">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Form.Item name="observaciones" label="Observaciones">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Button type="primary" htmlType="submit" block>Registrar</Button>
        </Form>
      </Modal>

      {/* Modal Comportamiento */}
      <Modal title="Registrar comportamiento" open={modalComp} onCancel={() => setModalComp(false)} footer={null}>
        <Form form={formComp} onFinish={registrarComportamiento} layout="vertical">
          <Form.Item name="fecha_registro" label="Fecha" rules={[{ required: true }]}>
            <DatePicker style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="descripcion" label="Descripción" rules={[{ required: true }]}>
            <Input.TextArea rows={3} />
          </Form.Item>
          <Form.Item name="observaciones" label="Observaciones">
            <Input.TextArea rows={2} />
          </Form.Item>
          <Button type="primary" htmlType="submit" block>Registrar</Button>
        </Form>
      </Modal>
    </div>
  );
};

export default NinioDetalle;

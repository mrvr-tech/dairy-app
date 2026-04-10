import React from 'react';
import { Layout, Menu, Breadcrumb } from 'antd';
import {
  DesktopOutlined,
  PieChartOutlined,
  FileOutlined,
  TeamOutlined,
  UserOutlined,
} from '@ant-design/icons';
import './App.css';

const { Header, Content, Sider } = Layout;

function App() {
  const [collapsed, setCollapsed] = React.useState(false);

  const menuItems = [
    {
      key: '1',
      icon: <PieChartOutlined />,
      label: 'Dashboard',
    },
    {
      key: '2',
      icon: <DesktopOutlined />,
      label: 'Farmers',
    },
    {
      key: '3',
      icon: <TeamOutlined />,
      label: 'Customers',
    },
    {
      key: '4',
      icon: <FileOutlined />,
      label: 'Milk Collection',
    },
    {
      key: '5',
      icon: <FileOutlined />,
      label: 'Payments',
    },
    {
      key: '6',
      icon: <FileOutlined />,
      label: 'Reports',
    },
    {
      key: '7',
      icon: <UserOutlined />,
      label: 'Profile',
    },
  ];

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider collapsible collapsed={collapsed} onCollapse={(value) => setCollapsed(value)}>
        <div className="logo" />
        <Menu theme="dark" defaultSelectedKeys={['1']} mode="inline" items={menuItems} />
      </Sider>
      <Layout>
        <Header style={{ background: '#fff', padding: 0 }} />
        <Content style={{ margin: '16px' }}>
          <Breadcrumb
            style={{ margin: '16px 0' }}
            items={[
              {
                title: 'User',
              },
              {
                title: 'Admin',
              },
              {
                title: 'Dashboard',
              },
            ]}
          />
          <div
            style={{
              padding: 24,
              background: '#fff',
              minHeight: 360,
            }}
          >
            <h1>Welcome to Milk Dairy Admin Panel</h1>
            <p>Admin Panel - To Be Implemented</p>
          </div>
        </Content>
      </Layout>
    </Layout>
  );
}

export default App;

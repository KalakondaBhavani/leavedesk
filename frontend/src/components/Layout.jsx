import { Outlet } from 'react-router-dom';
import Navbar from './Navbar';

function Layout() {
  return (
    <div>
      <Navbar title="LeaveDesk" />
      <div style={{ maxWidth: '700px', margin: '0 auto', padding: '20px' }}>
        <Outlet />
      </div>
    </div>
  );
}

export default Layout;
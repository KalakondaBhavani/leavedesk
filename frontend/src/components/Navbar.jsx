import { NavLink, useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';

const linksByRole = {
  employee: [
    { to: '/dashboard', label: 'Dashboard' },
    { to: '/apply', label: 'Apply' },
  ],
  manager: [
    { to: '/dashboard', label: 'Dashboard' },
    { to: '/apply', label: 'Apply' },
    { to: '/approvals', label: 'Approvals' },
  ],
  admin: [
    { to: '/dashboard', label: 'Dashboard' },
    { to: '/admin', label: 'Admin' },
  ],
};

function Navbar({ title }) {
  const { user, logout } = useAuth();
  const navigate = useNavigate();
  const links = user ? linksByRole[user.role] : [];

  function handleLogout() {
    logout();
    navigate('/login');
  }

  return (
    <nav
      style={{
        background: '#1f2937',
        color: 'white',
        padding: '14px 24px',
        display: 'flex',
        justifyContent: 'space-between',
        alignItems: 'center',
      }}
    >
      <strong style={{ fontSize: '18px' }}>{title}</strong>

      <div style={{ display: 'flex', gap: '18px' }}>
        {links.map((link) => (
          <NavLink
            key={link.to}
            to={link.to}
            style={({ isActive }) => ({
              color: 'white',
              textDecoration: isActive ? 'underline' : 'none',
            })}
          >
            {link.label}
          </NavLink>
        ))}
      </div>

      <div style={{ fontSize: '14px' }}>
        {user ? (
          <>
            {user.name} ({user.role}){' '}
            <button onClick={handleLogout} style={{ marginLeft: '8px', cursor: 'pointer' }}>
              Log out
            </button>
          </>
        ) : (
          'Not logged in'
        )}
      </div>
    </nav>
  );
}

export default Navbar;
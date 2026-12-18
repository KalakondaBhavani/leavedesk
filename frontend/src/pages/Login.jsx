import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import Card from '../components/Card';

function Login() {
  const { login } = useAuth();
  const navigate = useNavigate();

  function choose(role) {
    login(role);
    navigate('/dashboard');
  }

  return (
    <Card title="Log in (demo)">
      <p>Pick a role to sign in as:</p>
      <div style={{ display: 'flex', gap: '10px' }}>
        <button onClick={() => choose('employee')}>Employee</button>
        <button onClick={() => choose('manager')}>Manager</button>
        <button onClick={() => choose('admin')}>Admin</button>
      </div>
    </Card>
  );
}

export default Login;
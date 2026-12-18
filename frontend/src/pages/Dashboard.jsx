import { useAuth } from '../context/AuthContext';
import Card from '../components/Card';

function Dashboard() {
  const { user } = useAuth();

  return (
    <Card title={`Welcome, ${user.name}`}>
      <p>You are signed in as <strong>{user.role}</strong>.</p>
    </Card>
  );
}

export default Dashboard;
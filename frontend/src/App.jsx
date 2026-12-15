import Navbar from './components/Navbar';
import Card from './components/Card';
import StatusBadge from './components/StatusBadge';

function App() {
  return (
    <div>
      <Navbar title="LeaveDesk" />
      <div style={{ maxWidth: '600px', margin: '0 auto', padding: '20px' }}>
        <Card title="Annual leave: Dec 10 to Dec 12">
          <p>Family trip (3 days)</p>
          <StatusBadge status="pending" />
        </Card>
        <Card title="Sick leave: Dec 1 to Dec 2">
          <p>Fever (2 days)</p>
          <StatusBadge status="approved" />
        </Card>
        <Card title="Casual leave: Dec 15">
          <p>Personal work (1 day)</p>
          <StatusBadge status="rejected" />
        </Card>
      </div>
    </div>
  );
}

export default App;
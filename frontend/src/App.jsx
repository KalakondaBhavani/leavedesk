import { useState } from 'react';
import Navbar from './components/Navbar';
import Card from './components/Card';
import StatusBadge from './components/StatusBadge';
import ApplyLeaveForm from './components/ApplyLeaveForm';

function App() {
  const [requests, setRequests] = useState([
    { id: 1, type: 'Annual', start: '2026-12-10', end: '2026-12-12', days: 3, reason: 'Family trip', status: 'pending' },
    { id: 2, type: 'Sick', start: '2026-12-01', end: '2026-12-02', days: 2, reason: 'Fever', status: 'approved' },
  ]);

  function addRequest(newRequest) {
    setRequests([newRequest, ...requests]);
  }

  return (
    <div>
      <Navbar title="LeaveDesk" />
      <div style={{ maxWidth: '600px', margin: '0 auto', padding: '20px' }}>
        <Card title="Apply for leave">
          <ApplyLeaveForm onAdd={addRequest} />
        </Card>

        <h2 style={{ textAlign: 'left' }}>My requests ({requests.length})</h2>
        {requests.map((r) => (
          <Card key={r.id} title={`${r.type} leave: ${r.start} to ${r.end}`}>
            <p>{r.reason} ({r.days} {r.days === 1 ? 'day' : 'days'})</p>
            <StatusBadge status={r.status} />
          </Card>
        ))}
      </div>
    </div>
  );
}

export default App;
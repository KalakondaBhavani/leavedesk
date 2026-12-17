import { useState, useEffect } from 'react';
import Navbar from './components/Navbar';
import Card from './components/Card';
import StatusBadge from './components/StatusBadge';
import ApplyLeaveForm from './components/ApplyLeaveForm';

function App() {
  const [requests, setRequests] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(null);

  useEffect(() => {
    async function loadRequests() {
      try {
        const response = await fetch('/mock-requests.json');
        if (!response.ok) {
          throw new Error('Failed to load requests');
        }
        const data = await response.json();
        setRequests(data);
      } catch (err) {
        setError(err.message);
      } finally {
        setLoading(false);
      }
    }
    loadRequests();
  }, []);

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

        {loading && <p>Loading...</p>}
        {error && <p>Something went wrong: {error}</p>}
        {!loading && !error && requests.length === 0 && <p>No requests yet.</p>}

        {!loading && !error && requests.map((r) => (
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
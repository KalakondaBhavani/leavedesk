import { useState, useEffect } from 'react';
import StatusBadge from './StatusBadge';

function MyRequests() {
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

  if (loading) return <p>Loading...</p>;
  if (error) return <p>Something went wrong: {error}</p>;
  if (requests.length === 0) return <p>No requests yet.</p>;

  return (
    <table>
      <thead>
        <tr>
          <th>Leave Type</th>
          <th>Start</th>
          <th>End</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        {requests.map((req) => (
          <tr key={req.request_id}>
            <td>{req.leave_type}</td>
            <td>{req.start_date}</td>
            <td>{req.end_date}</td>
            <td><StatusBadge status={req.status} /></td>
          </tr>
        ))}
      </tbody>
    </table>
  );
}

export default MyRequests;
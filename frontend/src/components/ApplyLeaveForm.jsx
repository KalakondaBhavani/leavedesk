import { useState } from 'react';

const errorStyle = { color: '#b91c1c', fontSize: '13px', margin: '4px 0 0 0' };
const fieldStyle = { marginBottom: '14px', display: 'flex', flexDirection: 'column' };
const inputStyle = { padding: '8px', fontSize: '15px', borderRadius: '6px', border: '1px solid #d1d5db' };

function ApplyLeaveForm({ onAdd }) {
  const [leaveType, setLeaveType] = useState('Annual');
  const [startDate, setStartDate] = useState('');
  const [endDate, setEndDate] = useState('');
  const [reason, setReason] = useState('');
  const [errors, setErrors] = useState({});

  function handleSubmit(e) {
    e.preventDefault(); // stop the browser from reloading the page

    const newErrors = {};
    if (!startDate) newErrors.startDate = 'Choose a start date';
    if (!endDate) newErrors.endDate = 'Choose an end date';
    if (startDate && endDate && endDate < startDate) {
      newErrors.endDate = 'End date cannot be before the start date';
    }
    if (reason.trim() === '') newErrors.reason = 'Please enter a reason';

    setErrors(newErrors);
    if (Object.keys(newErrors).length > 0) return; // stop if any errors

    const days =
      (new Date(endDate) - new Date(startDate)) / (1000 * 60 * 60 * 24) + 1;

    onAdd({
      id: Date.now(),
      type: leaveType,
      start: startDate,
      end: endDate,
      days: days,
      reason: reason.trim(),
      status: 'pending',
    });

    // clear the form
    setLeaveType('Annual');
    setStartDate('');
    setEndDate('');
    setReason('');
  }

  return (
    <form onSubmit={handleSubmit} style={{ textAlign: 'left' }}>
      <div style={fieldStyle}>
        <label>Leave type</label>
        <select
          style={inputStyle}
          value={leaveType}
          onChange={(e) => setLeaveType(e.target.value)}
        >
          <option>Annual</option>
          <option>Sick</option>
          <option>Casual</option>
        </select>
      </div>

      <div style={fieldStyle}>
        <label>Start date</label>
        <input
          type="date"
          style={inputStyle}
          value={startDate}
          onChange={(e) => setStartDate(e.target.value)}
        />
        {errors.startDate && <p style={errorStyle}>{errors.startDate}</p>}
      </div>

      <div style={fieldStyle}>
        <label>End date</label>
        <input
          type="date"
          style={inputStyle}
          value={endDate}
          onChange={(e) => setEndDate(e.target.value)}
        />
        {errors.endDate && <p style={errorStyle}>{errors.endDate}</p>}
      </div>

      <div style={fieldStyle}>
        <label>Reason</label>
        <input
          type="text"
          style={inputStyle}
          value={reason}
          onChange={(e) => setReason(e.target.value)}
        />
        {errors.reason && <p style={errorStyle}>{errors.reason}</p>}
      </div>

      <button
        type="submit"
        style={{
          padding: '10px 18px',
          background: '#1f2937',
          color: 'white',
          border: 'none',
          borderRadius: '6px',
          fontSize: '15px',
          cursor: 'pointer',
        }}
      >
        Submit request
      </button>
    </form>
  );
}

export default ApplyLeaveForm;
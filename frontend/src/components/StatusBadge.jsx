function StatusBadge({ status }) {
  const colors = {
    pending: { background: '#fff3cd', color: '#856404' },
    approved: { background: '#d4edda', color: '#155724' },
    rejected: { background: '#f8d7da', color: '#721c24' },
  };

  const style = colors[status] || { background: '#e2e3e5', color: '#383d41' };

  return (
    <span
      style={{
        ...style,
        padding: '4px 10px',
        borderRadius: '12px',
        fontSize: '13px',
        fontWeight: '600',
        textTransform: 'capitalize',
        marginRight: '8px',
      }}
    >
      {status}
    </span>
  );
}

export default StatusBadge;
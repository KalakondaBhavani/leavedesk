function Card({ title, children }) {
  return (
    <div
      style={{
        border: '1px solid #e5e7eb',
        borderRadius: '10px',
        padding: '16px',
        margin: '12px 0',
        textAlign: 'left',
        background: 'white',
      }}
    >
      <h3 style={{ margin: '0 0 10px 0' }}>{title}</h3>
      {children}
    </div>
  );
}

export default Card;
function Navbar({ title }) {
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
      <span style={{ fontSize: '14px' }}>Employee</span>
    </nav>
  );
}

export default Navbar;
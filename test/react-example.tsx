// React test file - React configuration tests
import React, { useState, useEffect } from 'react';

// Test React rules
interface Props {
  title: string;
  onClick?: () => void;
}

const TestComponent: React.FC<Props> = ({ title, onClick }) => {
  const [count, setCount] = useState(0);

  // This should trigger react-hooks/exhaustive-deps warning
  useEffect(() => {
    console.log('Count changed');
  }, []); // Missing count dependency

  // Test JSX rules
  return (
    <div>
      {/* This should trigger react/jsx-key warning */}
      {Array.from({ length: 3 }).map((_, index) => (
        <span key={index}>Item {index}</span>
      ))}

      {/* This should trigger react/jsx-boolean-value warning */}
      <input disabled={true} />

      {/* This should trigger react/jsx-curly-brace-presence warning */}
      <div className={'test-class'} />

      {/* This should trigger jsx-a11y rules */}
      <img src="image.jpg" /> {/* Missing alt text */}

      <button onClick={onClick}>{title}</button>
    </div>
  );
};

// Test React component patterns
class ClassComponent extends React.Component<Props> {
  render() {
    return <div>Class Component</div>;
  }
}

export { TestComponent, ClassComponent };

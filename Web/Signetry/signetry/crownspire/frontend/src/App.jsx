import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom'
import MemoryBank from './pages/MemoryBank.jsx'
import ResetPassword from './pages/ResetPassword.jsx'

export default function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<MemoryBank />} />
        <Route path="/admin" element={<MemoryBank />} />
        <Route path="/reset" element={<ResetPassword />} />
        <Route path="*" element={<Navigate to="/" replace />} />
      </Routes>
    </BrowserRouter>
  )
}

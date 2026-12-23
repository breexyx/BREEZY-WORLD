import { useState, type FormEvent } from 'react';
import { X } from 'lucide-react';
import type { LocalProfile } from '../types';

interface AuthModalProps {
  open: boolean;
  onClose: () => void;
  onSignIn: (next: Partial<LocalProfile>) => void;
}

export function AuthModal({ open, onClose, onSignIn }: AuthModalProps) {
  const [mode, setMode] = useState<'login' | 'register'>('login');
  const [email, setEmail] = useState('');
  const [name, setName] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');

  if (!open) return null;

  const handleSubmit = (e: FormEvent) => {
    e.preventDefault();
    if (!email.trim() || !password.trim()) {
      setError('Enter your email and password to start a local preview session.');
      return;
    }
    setError('');
    const displayName =
      name.trim() || email.split('@')[0].replace(/[._-]+/g, ' ');
    onSignIn({
      signedIn: true,
      email: email.trim(),
      displayName:
        displayName.charAt(0).toUpperCase() + displayName.slice(1),
      username: `@${email.split('@')[0].toLowerCase().replace(/[^a-z0-9]/g, '')}`,
    });
    onClose();
  };

  const handleDemoGoogle = () => {
    onSignIn({
      signedIn: true,
      email: 'creator@breezyworld.preview',
      displayName: 'Breezy Creator',
      username: '@breezycreator',
    });
    onClose();
  };

  return (
    <div
      className="fixed inset-0 z-50 flex items-center justify-center bg-[#0c0916]/75 p-4 backdrop-blur-md"
      role="dialog"
      aria-modal="true"
      aria-labelledby="auth-modal-title"
    >
      <div className="glass-panel relative w-full max-w-md rounded-2xl p-6 shadow-2xl">
        <button
          type="button"
          onClick={onClose}
          aria-label="Close sign in dialog"
          className="absolute right-4 top-4 flex h-10 w-10 items-center justify-center rounded-lg text-[#B8B0D4] transition-colors hover:bg-white/10 hover:text-[#F7F5FF]"
        >
          <X className="h-5 w-5" />
        </button>

        <div className="mb-6 space-y-2 pr-8">
          <h2 id="auth-modal-title" className="font-display text-xl font-bold text-[#F7F5FF]">
            {mode === 'login' ? 'Sign In' : 'Create Account'}
          </h2>
          <p className="text-sm leading-relaxed text-[#B8B0D4]">
            Optional account access. Stage 1/2 uses a local preview session—Firebase Authentication connects in Stage 3.
          </p>
        </div>

        <div className="mb-5 grid grid-cols-2 gap-1 rounded-xl bg-white/5 p-1">
          <button
            type="button"
            onClick={() => setMode('login')}
            className={`min-h-[40px] rounded-lg text-xs font-semibold transition-colors ${
              mode === 'login'
                ? 'bg-[#2a2147] text-[#F7F5FF]'
                : 'text-[#B8B0D4] hover:text-[#F7F5FF]'
            }`}
          >
            Login
          </button>
          <button
            type="button"
            onClick={() => setMode('register')}
            className={`min-h-[40px] rounded-lg text-xs font-semibold transition-colors ${
              mode === 'register'
                ? 'bg-[#2a2147] text-[#F7F5FF]'
                : 'text-[#B8B0D4] hover:text-[#F7F5FF]'
            }`}
          >
            Register
          </button>
        </div>

        <form onSubmit={handleSubmit} className="space-y-4">
          {mode === 'register' && (
            <label className="block space-y-1.5">
              <span className="text-xs font-medium text-[#B8B0D4]">Display name</span>
              <input
                type="text"
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="Your creator name"
                className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] placeholder:text-[#7c7399] focus:border-[#22D3EE] focus:outline-none"
              />
            </label>
          )}
          <label className="block space-y-1.5">
            <span className="text-xs font-medium text-[#B8B0D4]">Email</span>
            <input
              type="email"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="name@example.com"
              className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] placeholder:text-[#7c7399] focus:border-[#22D3EE] focus:outline-none"
            />
          </label>
          <label className="block space-y-1.5">
            <span className="text-xs font-medium text-[#B8B0D4]">Password</span>
            <input
              type="password"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              placeholder="Enter password"
              className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-3 text-sm text-[#F7F5FF] placeholder:text-[#7c7399] focus:border-[#22D3EE] focus:outline-none"
            />
          </label>

          {error && (
            <p className="text-xs font-medium text-[#FB923C]" role="alert">
              {error}
            </p>
          )}

          <button
            type="submit"
            className="min-h-[46px] w-full rounded-xl bg-[#E83E9E] px-4 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-[#d62e8e]"
          >
            {mode === 'login' ? 'Continue to Preview' : 'Create Local Profile'}
          </button>
        </form>

        <div className="my-5 flex items-center gap-3 text-xs text-[#8f86ae]">
          <span className="h-px flex-1 bg-white/10" />
          <span>or</span>
          <span className="h-px flex-1 bg-white/10" />
        </div>

        <button
          type="button"
          onClick={handleDemoGoogle}
          className="min-h-[44px] w-full rounded-xl border border-white/15 bg-white/5 px-4 py-2.5 text-sm font-medium text-[#F7F5FF] transition-colors hover:bg-white/12"
        >
          Preview Google Sign-In
        </button>

        <p className="mt-4 text-center text-xs text-[#9c94b8]">
          Public visitors can browse Edits, Clocks, and About without signing in.
        </p>
      </div>
    </div>
  );
}

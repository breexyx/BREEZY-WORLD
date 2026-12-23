import { useState, type FormEvent } from 'react';
import { Check, LogOut, Shield, Trash2, X } from 'lucide-react';
import type { LocalProfile, SubmissionStatus, VideoEdit } from '../types';

interface ProfileViewProps {
  profile: LocalProfile;
  edits: VideoEdit[];
  onUpdateProfile: (next: Partial<LocalProfile>) => void;
  onSignOut: () => void;
  onOpenAuth: () => void;
  onModerateEdit: (id: string, status: SubmissionStatus) => void;
  onDeleteEdit: (id: string) => void;
}

export function ProfileView({
  profile,
  edits,
  onUpdateProfile,
  onSignOut,
  onOpenAuth,
  onModerateEdit,
  onDeleteEdit,
}: ProfileViewProps) {
  const [editing, setEditing] = useState(false);
  const [displayName, setDisplayName] = useState(profile.displayName);
  const [username, setUsername] = useState(profile.username);
  const [bio, setBio] = useState(profile.bio);

  const handleSave = (e: FormEvent) => {
    e.preventDefault();
    onUpdateProfile({
      displayName: displayName.trim() || profile.displayName,
      username: username.trim() || profile.username,
      bio: bio.trim(),
    });
    setEditing(false);
  };

  if (!profile.signedIn) {
    return (
      <div className="animate-view-enter mx-auto max-w-2xl py-8">
        <div className="glass-panel space-y-5 rounded-3xl p-8 text-center sm:p-12">
          <img
            src={profile.avatarUrl}
            alt="Default studio artist portrait"
            referrerPolicy="no-referrer"
            className="mx-auto h-24 w-24 rounded-full border border-white/20 object-cover"
          />
          <h1 className="font-display text-2xl font-bold text-[#F7F5FF] sm:text-3xl">
            Visitor Profile
          </h1>
          <p className="mx-auto max-w-md text-sm leading-relaxed text-[#B8B0D4]">
            You are browsing as a public visitor. Sign in with an optional local preview account to edit your profile, view submission history, and preview moderation controls.
          </p>
          <button
            type="button"
            onClick={onOpenAuth}
            className="min-h-[46px] rounded-xl bg-[#E83E9E] px-6 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-[#d62e8e]"
          >
            Sign In / Register
          </button>
        </div>
      </div>
    );
  }

  const myUploads = edits.filter((e) => e.creatorHandle === profile.username);

  return (
    <div className="animate-view-enter space-y-10">
      <section className="glass-panel flex flex-col justify-between gap-6 rounded-3xl p-6 sm:flex-row sm:items-center sm:p-8">
        <div className="flex items-center gap-5">
          <img
            src={profile.avatarUrl}
            alt={profile.displayName}
            referrerPolicy="no-referrer"
            className="h-20 w-20 shrink-0 rounded-2xl border border-white/15 object-cover sm:h-24 sm:w-24"
          />
          <div className="space-y-1">
            <h1 className="font-display text-2xl font-bold text-[#F7F5FF]">
              {profile.displayName}
            </h1>
            <p className="text-xs text-[#22D3EE]">
              {profile.username}
              <span aria-hidden="true"> · </span>
              {profile.email}
            </p>
            <p className="max-w-lg text-sm text-[#CFC8E8]">{profile.bio}</p>
          </div>
        </div>

        <div className="flex flex-wrap gap-3">
          <button
            type="button"
            onClick={() => setEditing((v) => !v)}
            className="min-h-[42px] whitespace-nowrap rounded-xl border border-white/15 bg-white/8 px-4 py-2 text-xs font-semibold text-[#F7F5FF] transition-colors hover:bg-white/16"
          >
            {editing ? 'Cancel' : 'Edit Profile'}
          </button>
          <button
            type="button"
            onClick={onSignOut}
            className="inline-flex min-h-[42px] items-center gap-1.5 whitespace-nowrap rounded-xl border border-white/15 px-4 py-2 text-xs font-semibold text-[#B8B0D4] transition-colors hover:text-[#FB923C]"
          >
            <LogOut className="h-3.5 w-3.5" />
            Logout
          </button>
        </div>
      </section>

      {editing && (
        <form onSubmit={handleSave} className="glass-panel grid gap-4 rounded-2xl p-6 sm:grid-cols-2">
          <label className="space-y-1.5">
            <span className="text-xs font-medium text-[#B8B0D4]">Display name</span>
            <input
              type="text"
              value={displayName}
              onChange={(e) => setDisplayName(e.target.value)}
              className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-2.5 text-sm text-[#F7F5FF] focus:border-[#22D3EE] focus:outline-none"
            />
          </label>
          <label className="space-y-1.5">
            <span className="text-xs font-medium text-[#B8B0D4]">Username</span>
            <input
              type="text"
              value={username}
              onChange={(e) => setUsername(e.target.value)}
              className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-2.5 text-sm text-[#F7F5FF] focus:border-[#22D3EE] focus:outline-none"
            />
          </label>
          <label className="space-y-1.5 sm:col-span-2">
            <span className="text-xs font-medium text-[#B8B0D4]">Bio</span>
            <textarea
              rows={2}
              value={bio}
              onChange={(e) => setBio(e.target.value)}
              className="w-full rounded-xl border border-white/12 bg-[#161224]/80 px-4 py-2.5 text-sm text-[#F7F5FF] focus:border-[#22D3EE] focus:outline-none"
            />
          </label>
          <div className="sm:col-span-2">
            <button
              type="submit"
              className="min-h-[42px] rounded-xl bg-[#22D3EE] px-5 py-2 text-xs font-bold text-[#161224] transition-opacity hover:opacity-90"
            >
              Save Profile
            </button>
          </div>
        </form>
      )}

      {/* Submission history */}
      <section className="space-y-4">
        <h2 className="font-display text-2xl font-bold text-[#F7F5FF]">
          Your Submissions
        </h2>
        <div className="glass-panel rounded-2xl p-6">
          {myUploads.length === 0 ? (
            <p className="text-sm text-[#B8B0D4]">
              You have not submitted any local preview edits yet.
            </p>
          ) : (
            <div className="divide-y divide-white/10">
              {myUploads.map((item) => (
                <div key={item.id} className="flex flex-wrap items-center justify-between gap-3 py-4 first:pt-0 last:pb-0">
                  <div>
                    <p className="font-semibold text-[#F7F5FF]">{item.title}</p>
                    <p className="text-xs text-[#B8B0D4]">
                      {item.category}
                      <span aria-hidden="true"> · </span>
                      <span className="font-mono tabular-nums">{item.createdAt}</span>
                    </p>
                  </div>
                  <span className="text-xs font-semibold capitalize text-[#E83E9E]">
                    {item.status}
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>
      </section>

      {/* Admin Dashboard Preview */}
      <section className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-4">
          <div className="flex items-center gap-2.5">
            <Shield className="h-5 w-5 text-[#FB923C]" />
            <h2 className="font-display text-2xl font-bold text-[#F7F5FF]">
              Admin Dashboard Preview
            </h2>
          </div>
          <button
            type="button"
            onClick={() =>
              onUpdateProfile({ isAdminPreview: !profile.isAdminPreview })
            }
            className="min-h-[38px] whitespace-nowrap rounded-lg border border-white/15 bg-white/6 px-3.5 py-1.5 text-xs font-medium text-[#F7F5FF] hover:bg-white/14"
          >
            {profile.isAdminPreview ? 'Hide Moderation Tools' : 'Unlock Preview Tools'}
          </button>
        </div>

        <p className="text-xs text-[#B8B0D4]">
          Stage 1/2 local UI preview only. Real protected administrator role rules will be enforced via Firebase Security Rules in Stages 3–4.
        </p>

        {profile.isAdminPreview && (
          <div className="glass-panel divide-y divide-white/10 rounded-2xl">
            {edits.map((item) => (
              <div
                key={item.id}
                className="flex flex-col justify-between gap-4 p-5 sm:flex-row sm:items-center"
              >
                <div className="space-y-1">
                  <p className="font-semibold text-[#F7F5FF]">{item.title}</p>
                  <p className="text-xs text-[#B8B0D4]">
                    {item.creatorName}
                    <span aria-hidden="true"> · </span>
                    {item.category}
                    <span aria-hidden="true"> · </span>
                    <span className="capitalize text-[#22D3EE]">{item.status}</span>
                  </p>
                </div>
                <div className="flex flex-wrap items-center gap-2">
                  <button
                    type="button"
                    onClick={() => onModerateEdit(item.id, 'approved')}
                    className="inline-flex min-h-[38px] items-center gap-1 rounded-lg bg-[#22D3EE]/18 px-3 py-1.5 text-xs font-semibold text-[#22D3EE] hover:bg-[#22D3EE]/28"
                  >
                    <Check className="h-3.5 w-3.5" />
                    Approve
                  </button>
                  <button
                    type="button"
                    onClick={() => onModerateEdit(item.id, 'rejected')}
                    className="inline-flex min-h-[38px] items-center gap-1 rounded-lg bg-[#FB923C]/18 px-3 py-1.5 text-xs font-semibold text-[#FB923C] hover:bg-[#FB923C]/28"
                  >
                    <X className="h-3.5 w-3.5" />
                    Reject
                  </button>
                  <button
                    type="button"
                    onClick={() => onDeleteEdit(item.id)}
                    aria-label={`Remove ${item.title}`}
                    className="inline-flex min-h-[38px] items-center gap-1 rounded-lg border border-white/15 px-3 py-1.5 text-xs font-medium text-[#B8B0D4] hover:text-[#FB923C]"
                  >
                    <Trash2 className="h-3.5 w-3.5" />
                    Remove
                  </button>
                </div>
              </div>
            ))}
          </div>
        )}
      </section>
    </div>
  );
}

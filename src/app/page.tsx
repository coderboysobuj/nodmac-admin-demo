import { redirect, RedirectType } from 'next/navigation'
export default function Home() {
    redirect('/auth', RedirectType.replace)
}

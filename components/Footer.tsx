import { INSTITUTION_NAME } from '@/lib/constants'

export default function Footer() {
    return (
        <footer>
            <p style={{ marginBottom: '0.25rem' }}>
                © {new Date().getFullYear()} <strong>ResultHub</strong> — {INSTITUTION_NAME}
            </p>
            <p style={{ fontSize: '0.8rem' }}>
                Created by <strong>Hasanul Rikash</strong>
            </p>
        </footer>
    )
}

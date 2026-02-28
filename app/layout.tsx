import type { Metadata } from 'next'
import './globals.css'
import { INSTITUTION_NAME } from '@/lib/constants'

export const metadata: Metadata = {
  title: `ResultHub – ${INSTITUTION_NAME}`,
  description: `Official academic result portal for ${INSTITUTION_NAME}. Check marks, grades, and print results.`,
  keywords: 'result, marksheet, student result, academic result, school result',
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  )
}

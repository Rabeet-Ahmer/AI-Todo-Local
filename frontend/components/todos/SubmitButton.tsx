"use client"

import { useFormStatus } from "react-dom"
import { Button } from "@/components/ui/button"
import { Plus, Loader2 } from "lucide-react"

export function SubmitButton() {
  const { pending } = useFormStatus()

  return (
    <Button
      type="submit"
      disabled={pending}
      className="bg-primary hover:bg-red-600 text-white font-bold uppercase tracking-widest rounded-none gap-2 min-w-[180px]"
    >
      {pending ? (
        <>
          <Loader2 className="size-4 animate-spin" />
          Initializing...
        </>
      ) : (
        <>
          <Plus className="size-4" />
          Initialize Task
        </>
      )}
    </Button>
  )
}

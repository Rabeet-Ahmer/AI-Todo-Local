"use client"

import { cn } from "@/lib/utils"
import { Terminal } from "lucide-react"

interface ChatLoadingProps {
  className?: string
}

export function ChatLoading({ className }: ChatLoadingProps) {
  return (
    <div className={cn("flex justify-start animate-fade-in", className)}>
      <div className="bg-charcoal border border-border-subtle p-4 max-w-[80%] relative overflow-hidden group">
        {/* Animated Scanning Line */}
        <div className="absolute inset-0 bg-gradient-to-b from-transparent via-primary/5 to-transparent h-full w-full -translate-y-full animate-[scan_2s_linear_infinite]" />
        
        <div className="flex items-start gap-3 relative">
          <div className="p-2 bg-primary/10 border border-primary/20">
            <Terminal className="size-4 text-primary animate-pulse" />
          </div>
          
          <div className="space-y-2">
            <div className="flex items-center gap-2">
              <span className="text-[10px] font-mono uppercase tracking-[0.2em] text-primary">
                Processing Query
              </span>
              <span className="flex gap-1">
                <span className="h-1 w-1 bg-primary animate-pulse" style={{ animationDelay: "0ms" }} />
                <span className="h-1 w-1 bg-primary animate-pulse" style={{ animationDelay: "200ms" }} />
                <span className="h-1 w-1 bg-primary animate-pulse" style={{ animationDelay: "400ms" }} />
              </span>
            </div>
            
            <div className="flex flex-col gap-1">
              <div className="h-1.5 w-48 bg-border-subtle overflow-hidden">
                <div className="h-full bg-primary/40 w-1/3 animate-[loading_1.5s_ease-in-out_infinite]" />
              </div>
              <p className="text-[10px] font-mono text-gray-500 uppercase tracking-widest animate-pulse">
                Accessing Neural Network...
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}
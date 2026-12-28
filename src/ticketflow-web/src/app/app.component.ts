import { Component, OnInit, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';

interface RuntimeConfig {
  environmentName: string;
  bannerText: string;
  badgeColor: string;
}

interface TicketEvent {
  id: number;
  title: string;
  category: string;
  date: string;
  venue: string;
  priceEgp: number;
  availableTickets: number;
}

interface VersionInfo {
  service: string;
  releaseTag: string;
  gitSha: string;
  environment: string;
  deployedAt: string;
  machineName: string;
}

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './app.component.html',
  styleUrl: './app.component.css'
})
export class AppComponent implements OnInit {
  private readonly http = inject(HttpClient);

  config: RuntimeConfig = {
    environmentName: 'LOADING...',
    bannerText: '',
    badgeColor: '#64748b'
  };
  version: VersionInfo | null = null;
  events: TicketEvent[] = [];
  errorMessage = '';

  ngOnInit(): void {
    // Loaded at runtime (NOT baked into ng build!) so the exact same image promotes everywhere.
    this.http.get<RuntimeConfig>('/assets/config.json').subscribe({
      next: (cfg) => (this.config = cfg),
      error: () => (this.config.environmentName = 'UNKNOWN')
    });

    // Same-origin /api/ proxy — no hardcoded API host required!
    this.http.get<VersionInfo>('/api/version').subscribe({
      next: (v) => (this.version = v),
      error: () => (this.errorMessage = 'Failed to reach /api/version')
    });

    this.http.get<TicketEvent[]>('/api/events').subscribe({
      next: (list) => (this.events = list),
      error: () => (this.errorMessage = 'Failed to reach /api/events')
    });
  }
}

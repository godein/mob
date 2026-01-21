"use client";

import React, { useState, useEffect } from 'react';
import { RefreshCcw, Server, Database, Activity, HardDrive, Terminal } from 'lucide-react';

interface ServiceStatus {
    name: string;
    port: number;
    status: 'online' | 'offline';
}

export default function Home() {
    const [statuses, setStatuses] = useState<ServiceStatus[]>([]);
    const [loading, setLoading] = useState(true);
    const [lastUpdated, setLastUpdated] = useState<Date>(new Date());

    const fetchStatus = async () => {
        setLoading(true);
        try {
            const res = await fetch('/api/status');
            const data = await res.json();
            setStatuses(data.services);
            setLastUpdated(new Date());
        } catch (e) {
            console.error("Failed to fetch status", e);
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        fetchStatus();
        // Auto refresh every 30s
        const interval = setInterval(fetchStatus, 30000);
        return () => clearInterval(interval);
    }, []);

    const getIcon = (name: string) => {
        if (name.includes('Postgre')) return <Database className="w-6 h-6" />;
        if (name.includes('Redis')) return <Activity className="w-6 h-6" />;
        if (name.includes('MinIO')) return <HardDrive className="w-6 h-6" />;
        if (name.includes('Kafka')) return <Server className="w-6 h-6" />;
        return <Terminal className="w-6 h-6" />;
    };

    return (
        <main className="min-h-screen bg-neutral-950 text-white p-8">
            <div className="max-w-4xl mx-auto">
                <header className="flex justify-between items-center mb-12 border-b border-neutral-800 pb-6">
                    <div>
                        <h1 className="text-3xl font-bold bg-clip-text text-transparent bg-gradient-to-r from-blue-400 to-purple-600">
                            Termux Cloud Console
                        </h1>
                        <p className="text-neutral-400 mt-2">Mobile Data Center Manager</p>
                    </div>
                    <button
                        onClick={fetchStatus}
                        className="flex items-center gap-2 px-4 py-2 bg-neutral-800 rounded-lg hover:bg-neutral-700 transition-colors"
                    >
                        <RefreshCcw className={`w-4 h-4 ${loading ? 'animate-spin' : ''}`} />
                        Refresh
                    </button>
                </header>

                <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-12">
                    {statuses.map((svc) => (
                        <div key={svc.name} className="bg-neutral-900 border border-neutral-800 rounded-xl p-6 flex items-start justify-between hover:border-neutral-700 transition-colors">
                            <div className="flex items-center gap-4">
                                <div className="p-3 bg-neutral-800 rounded-lg text-neutral-300">
                                    {getIcon(svc.name)}
                                </div>
                                <div>
                                    <h3 className="font-medium">{svc.name}</h3>
                                    <div className="text-sm text-neutral-500 font-mono">Port: {svc.port}</div>
                                </div>
                            </div>
                            <div className={`w-3 h-3 rounded-full mt-1 ${svc.status === 'online' ? 'bg-green-500 shadow-[0_0_10px_rgba(34,197,94,0.5)]' : 'bg-red-500'}`} />
                        </div>
                    ))}

                    {loading && statuses.length === 0 && Array.from({ length: 6 }).map((_, i) => (
                        <div key={i} className="animate-pulse bg-neutral-900 border border-neutral-800 rounded-xl p-6 h-24" />
                    ))}
                </div>

                <section className="bg-neutral-900 border border-neutral-800 rounded-xl p-8">
                    <h2 className="text-xl font-bold mb-6 flex items-center gap-2">
                        <Terminal className="w-5 h-5" />
                        Quick Deploy
                    </h2>
                    <div className="text-neutral-400 text-sm mb-4">
                        Upload a compiled JAR or zip file to deploy to the process manager.
                    </div>
                    <div className="border-2 border-dashed border-neutral-800 rounded-lg p-12 text-center hover:border-neutral-600 transition-colors cursor-pointer">
                        <p>Drag and drop files here, or click to select files</p>
                    </div>
                </section>

                <footer className="mt-12 text-center text-sm text-neutral-600">
                    Last updated: {lastUpdated.toLocaleTimeString()} • {statuses.filter(s => s.status === 'online').length}/{statuses.length} Services Online
                </footer>
            </div>
        </main>
    );
}

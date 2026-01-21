import { NextResponse } from 'next/server';
import net from 'net';

const checkPort = (port: number, host: string = process.env.CLOUD_HOST || 'localhost'): Promise<boolean> => {
    return new Promise((resolve) => {
        const socket = new net.Socket();
        socket.setTimeout(2000);

        socket.on('connect', () => {
            socket.destroy();
            resolve(true);
        });

        socket.on('timeout', () => {
            socket.destroy();
            resolve(false);
        });

        socket.on('error', () => {
            socket.destroy();
            resolve(false);
        });

        socket.connect(port, host);
    });
};

export async function GET() {
    const services = [
        { name: 'PostgreSQL', port: 5432 },
        { name: 'Redis', port: 6379 },
        { name: 'MinIO (S3)', port: 9000 },
        { name: 'MinIO Console', port: 9001 },
        { name: 'Kafka', port: 9092 },
        { name: 'Zookeeper', port: 2181 },
    ];

    const results = await Promise.all(
        services.map(async (svc) => ({
            ...svc,
            status: await checkPort(svc.port) ? 'online' : 'offline'
        }))
    );

    return NextResponse.json({ services: results });
}

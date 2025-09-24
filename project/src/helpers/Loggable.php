<?php

trait Loggable
{
    public function logError(\Throwable $e): void
    {
        $logDir = __DIR__ . '/../../logs'; // logs folder outside public
        if (!is_dir($logDir)) {
            mkdir($logDir, 0777, true);
        }

        $logFile = $logDir . '/error.log';

        $errorMessage = sprintf(
            "[%s] %s in %s on line %d\nStack trace:\n%s\n\n",
            date('Y-m-d H:i:s'),
            $e->getMessage(),
            $e->getFile(),
            $e->getLine(),
            $e->getTraceAsString()
        );

        file_put_contents($logFile, $errorMessage, FILE_APPEND);
    }
}

<?php

require __DIR__ . '/bootstrap.php';

use APP\core\Application;
use PKP\cliTool\CommandLineTool;
use PKP\mail\Mailer;

class TestEmailTool extends CommandLineTool
{
    protected string $recipient;

    public function __construct(array $argv = [])
    {
        parent::__construct($argv);
        $this->recipient = $this->argv[0] ?? 'itspavankumar369@gmail.com';
    }

    public function usage(): void
    {
        echo "Usage: php tools/testEmail.php [recipient_email]\n";
    }

    public function execute(): void
    {
        echo "Initializing OJS application environment...\n";
        $app = Application::get();
        $request = $app->getRequest();

        echo "Resolving OJS Mailer service...\n";
        /** @var Mailer $mailer */
        $mailer = app('mailer');

        $htmlBody = "<div style='font-family:sans-serif;padding:24px;color:#18233C;max-width:600px;margin:auto;border:1px solid #E2E8F0;border-radius:10px;background:#FCFAF7;'>
            <h2 style='color:#0A2342;margin-top:0;'>Veridica Academic Publishing Portal</h2>
            <div style='background:#ECFDF5;border:1px solid #A7F3D0;color:#059669;padding:12px;border-radius:6px;font-weight:600;margin-bottom:16px;'>
                &#10004; OJS Email Service Successfully Connected to Brevo SMTP Relay!
            </div>
            <p>Hello Pavan,</p>
            <p>This email confirms that the <strong>Veridica Open Journal Systems (OJS 3.5)</strong> email service is fully configured and operational.</p>
            <p>All automated journal notifications are now live:</p>
            <ul>
                <li>Author manuscript submission confirmations</li>
                <li>Peer reviewer invitations and reminder alerts</li>
                <li>Editorial decision letters (Accept / Revisions / Decline)</li>
                <li>User registration and password recovery</li>
            </ul>
            <hr style='border:none;border-top:1px solid #E2E8F0;margin:24px 0;'>
            <p style='font-size:12px;color:#64748B;margin:0;'>Veridica Scholarly Network &bull; Diamond Open Access &bull; Sent at " . date('Y-m-d H:i:s T') . "</p>
        </div>";

        try {
            echo "Sending test email to {$this->recipient} via OJS Mailer...\n";
            $recipient = $this->recipient;
            $mailer->html($htmlBody, function ($message) use ($recipient) {
                $message->to($recipient)
                    ->subject('Veridica OJS Live Test Email — ' . date('M j, Y - H:i:s'));
            });
            echo "\n=======================================================\n";
            echo "SUCCESS: Test email successfully sent to {$this->recipient}!\n";
            echo "Check your inbox (and spam/promotions folder just in case).\n";
            echo "=======================================================\n";
        } catch (\Throwable $e) {
            echo "ERROR: " . $e->getMessage() . "\n";
            echo "Class: " . get_class($e) . "\n";
        }
    }
}

$tool = new TestEmailTool($argv ?? []);
$tool->execute();

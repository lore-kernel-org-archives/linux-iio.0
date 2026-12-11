Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003078;
	b=e48mFS7v8592NRPRG9hP44YsMtGKcCnKQUy1t9fDCnL4dTNPjO6L1rEvXnVIpbnGt7d1
	 AVnjjUS25Jtono7N/tIunZltw+sGxnwCqwQD3EZA/B1u0wPeNNR3ivtitOPapUpLYBH3h
	 Dgk9ar37W7jlxIejBRpG9dU7NBUckWhKYCbpeKPbSxF5ZbVt48NkOlo47EU+7ES3IC3zO
	 rB/XmDUZZqiCquQMozDnhy3EMNBcUi0t5kg787FIzhoFWpsCI1lTA0MH9kdssej/ubK5k
	 cTSFjIesQYpfHnxs0V9P1D+pqaV4n0ROzcix9q/2XRXr2NSYqdc8sxDghfeapcxSnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003078;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pBN2IvqYZTrasVh+IYm+7DeIfLtzdGlxmQNRdelTHEU=;
	b=5PwmhxfvRKxmTpYt9YezUoW11IjL1EjDlr/FsMbtjLvJUG0G6+86xAHlBzRcg5CohBLD
	 l2Ii9p70iTppLMvqSPZo57ksSTnx3V9zgwwS+V3jiVec/GvtgG8ebz9WScCtbG2b1vQqf
	 MMzQGwD2uDcgHXXqyBqDgfByoEmzHuckFWjGONwGLWTw22fKWMgzkpVCm19llBTScFryh
	 6Cv6RC+jfGQDXVDN/TXr7ShALwDuq9KJBKfOei9l64ExiTeX/N2BGWqIIKOsa1igTseTR
	 A5A5t+GARhHtxexnXwFvhFnhi9NCLBQdv0+S+9zSKqOWIVh7v2LmZbbpZFwO8qbCTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOVrXHq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89ACF606A69A;
	Fri, 11 Dec 2026 15:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOVrXHq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4F061F0156F;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003078;
	bh=pBN2IvqYZTrasVh+IYm+7DeIfLtzdGlxmQNRdelTHEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cOVrXHq0VB+jFWzuPtTMXJFS6qfmO2mcP1Ac17R9iuXBbNJB3DyVsUdsJt7yCFdY8
	 7Hpu4wTQKwHH39URE96NrlL6RxcBg3mlkl9Zz0oGZ5T1XinGHRpONRRzmzO0eidHrT
	 ovmnmc0sojmTDWIpcZLs2le6Er91sYwTX/IzTALMCcc9192r5CGDz9NcIHgFXd/y6t
	 jxPE8d5Dhfx48FHfhMbPKYd2JE+KgstsSGUHRQKHqbSaTZW7kZahJ2xpCR3ddrvwe1
	 muA/GUb1BMFudQMbRE0QFItNx6abRpS5n2300ZL/D9PxgaJQpomD2tEWN7V8qYPJLQ
	 ESJ1llXTwG7eg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/12] iio: accel: kxcjk-1013: Request IRQ after trigger setup and free before teardown
Date: Fri, 11 Dec 2026 15:29:19 +0000
Message-ID: <20261211153035.4095032-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

kxcjk1013_probe() requests the threaded IRQ before allocating and
registering data->dready_trig and data->motion_trig, and
kxcjk1013_remove() unregisters both triggers before devres frees the
IRQ.  An interrupt arriving during probe or removal can invoke
kxcjk1013_data_rdy_trig_poll() with NULL or unregistered triggers.

Move devm_request_threaded_irq() after both iio_trigger_register()
calls and call devm_free_irq() before unregistering the triggers on
both probe unwind and removal.

Fixes: b4b491c0832e ("iio: accel: kxcjk-1013: Support thresholds")
Closes: https://sashiko.dev/#/bug/linux-87db300a-618a-4162-8977-4f5113b7a342
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/accel/kxcjk-1013.c | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
index 0f49f5a2bd78..e6eeabc7f99b 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -1455,15 +1455,6 @@ static int kxcjk1013_probe(struct i2c_client *client)
 	indio_dev->info = &kxcjk1013_iio_info;
 
 	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500) {
-		ret = devm_request_threaded_irq(&client->dev, client->irq,
-						kxcjk1013_data_rdy_trig_poll,
-						kxcjk1013_event_handler,
-						IRQF_TRIGGER_RISING,
-						"kxcjk1013_event",
-						indio_dev);
-		if (ret)
-			goto err_poweroff;
-
 		data->dready_trig = devm_iio_trigger_alloc(&client->dev,
 							   "%s-dev%d",
 							   indio_dev->name,
@@ -1497,6 +1488,15 @@ static int kxcjk1013_probe(struct i2c_client *client)
 			data->motion_trig = NULL;
 			goto err_trigger_unregister;
 		}
+
+		ret = devm_request_threaded_irq(&client->dev, client->irq,
+						kxcjk1013_data_rdy_trig_poll,
+						kxcjk1013_event_handler,
+						IRQF_TRIGGER_RISING,
+						"kxcjk1013_event",
+						indio_dev);
+		if (ret)
+			goto err_trigger_unregister;
 	}
 
 	ret = iio_triggered_buffer_setup(indio_dev,
@@ -1505,7 +1505,7 @@ static int kxcjk1013_probe(struct i2c_client *client)
 					 &kxcjk1013_buffer_setup_ops);
 	if (ret < 0) {
 		dev_err(&client->dev, "iio triggered buffer setup failed\n");
-		goto err_trigger_unregister;
+		goto err_irq_free;
 	}
 
 	ret = pm_runtime_set_active(&client->dev);
@@ -1529,6 +1529,9 @@ static int kxcjk1013_probe(struct i2c_client *client)
 	pm_runtime_disable(&client->dev);
 err_buffer_cleanup:
 	iio_triggered_buffer_cleanup(indio_dev);
+err_irq_free:
+	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500)
+		devm_free_irq(&client->dev, client->irq, indio_dev);
 err_trigger_unregister:
 	if (data->dready_trig)
 		iio_trigger_unregister(data->dready_trig);
@@ -1550,6 +1553,9 @@ static void kxcjk1013_remove(struct i2c_client *client)
 	pm_runtime_disable(&client->dev);
 	pm_runtime_set_suspended(&client->dev);
 
+	if (client->irq > 0 && data->info->acpi_type != ACPI_SMO8500)
+		devm_free_irq(&client->dev, client->irq, indio_dev);
+
 	iio_triggered_buffer_cleanup(indio_dev);
 	if (data->dready_trig) {
 		iio_trigger_unregister(data->dready_trig);
-- 
2.56.1.987.g2ec0ab4260-goog


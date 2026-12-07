Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685740;
	b=gM91/GPbAxugMijpdFzpftcQnGKn8zfcuifbDVCi/9y5cwNiyZ2Y942+rNYAKtZKHN/a
	 Rp6Cnd8w77apuWYXixBmWtEztbsLJdE0EXK4qKrEDRw8+az6TxTrHDvsLE+NBKE1DC/Sk
	 ofiJlojU/Kg4sBLYlaLJLTuZRsh77EQfkk686NG/FlphYmSDB3pMl0ufeT511Fm+HAyO+
	 l8lDHAuxwZfC5HcsOb3l3g9DQ8Mr9nrI0f0l1YI8LQOYs5JkjbaNOjjls4FqWBeIKI8ru
	 ZpcezbN8j1irkORwXJq4AX8v1rUn2p20Fe5HqHqxx6YBvKhwAsVzzojIAC/UYZCe5Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
	b=O/E7VpUOFBJpwE1AHnkx7QFG6MBnTgP+2VdaSTe6bk1ngNV+rMmk4ywW09koAmWDz78Q
	 XrKOm8CJxNaczbjUgXPC4UTaleuzT/R9954ouPkX35tXVECq0DfjYQAHigZ4+odnE+6h3
	 8LXMglCPSAC87Lr8t32c2wtbPm7P8H7zdBR60kyBcG5SPszoTf/t8+eLLGw3kFSRRWnM0
	 u+7JJMrocynXjxgu5bAJFySVgtx5SXIIkT1GOlC/ElNc4v4LuTe5OBMETkY7NpV94IR92
	 6eZPRY5fbGpcdOwxkaNVEguuoGAhDxUqwSWx/pMYk9FOmhcAnng7jOslwIe+ATEKpNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OqHzBd9V;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1220606A33C
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1220606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OqHzBd9V
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so11270281eec.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796685739; x=1797290539; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=OqHzBd9VmIy1+U/zBp46SM2driPFj5nw0IGdnwD8mdNEuG+gNqbcORRAYh41zaWzWR
         KtyiZOKA5YpzbLgbxCnd0n8qULHqxJlkMwsFxVFLN3XRgcAClBHD9n2qUqPO5Om/3Zj5
         2JECn4r93BqXVOFkcN7QSYZVZt0uaLN0qQK+pXp3fvG1KBZ3joE0ffXOy4CavwY30TAb
         IqMBftOHLAuLUeg8+SJltVGUv933GsnIo4h3pIQMnQMbhudn6WNqQLlcz8sFrTRaylBa
         2SwmW6TUaXNsDKBI2t8eKQsg0fYdrDzU6m7KLceBP6OPtEa48LUnCcWSEeJDfk/ZLtJs
         Mc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685739; x=1797290539;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ketLqth8j1mVu/N7+xzyzVKAXISbqIfNlwiyCFhemE=;
        b=PopV+A98nRsqwuV5uOna6tufqNQeDk8wjbHWISGPuD6dIUeD188JmsZzbqu2afMGFO
         MVi9g0GLPDif5nPFav2AAnWFXm3S4x1CLqxDdD09DnHuPqkKsss/nvrI9nUFTgdG8lkD
         KuUxlg9EmBE9UDvETltnkJOQMLoQCcaYS3yhu/VXLJC47p0P6t3dgOVGfnZP06cOo7XT
         dxD4gsCblq0aVSxyhqNWhwKGeRQuln1dX/lBreNRyhQxl4jIgU6arum2DTzi7kBgBqEz
         YAWQOc2ey+AffzRS8fM5iN+kJkKn6QluCkkv32UeLkHfPKsOQ2/mQnDvcnHDJ/5AENDd
         0CZg==
X-Forwarded-Encrypted: i=1; AL+hErGDziTL9k8sRShh1QlbZOgFZ9KgWES+0gdx1Q/Et79YvPDiDDSCXtGD2mj/Hhzm+m6RXcBgjTLlwVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcUaaQVRjRio+YOH+Qpzt1tQwPMRlJSTUGJxdIUDvyl9zm9Nr6
	rHvNOq0CwzfUDVRWO/HhIzAAdGNOqZd9+gP0GUl1R1/DHs5z4j9tJnBto9JMFdBQdK+dNaRbj0t
	qfx52KBmGQ09kCg==
X-Received: from dyvt2.prod.google.com ([2002:a05:7301:d802:b0:385:6c3c:3ea1])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:41d8:b0:387:4d80:eebf with SMTP id 5a478bee46e88-38751fc92a7mr12043060eec.5.1796685738763;
 Mon, 07 Dec 2026 15:22:18 -0800 (PST)
Date: Mon,  7 Dec 2026 15:21:45 -0800
In-Reply-To: <20261207232146.3649746-1-scollyer@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207232146.3649746-1-scollyer@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207232146.3649746-2-scollyer@google.com>
Subject: [PATCH 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
From: Scott Collyer <scollyer@google.com>
To: Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>, 
	Jonathan Cameron <jic23@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, David Lechner <dlechner@baylibre.com>, 
	"=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, 
	Gwendal Grignou <gwendal@chromium.org>, chrome-platform@lists.linux.dev, 
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Scott Collyer <scollyer@google.com>
Content-Type: text/plain; charset="UTF-8"

When an integrated sensor hub running ChromeOS EC firmware (such as an
Intel ISH or similar auxiliary sensor coprocessor) resets in-place while
the AP stays running (for example, following a firmware panic or a
host-initiated ISHTP reset), the firmware restarts with its motion-sense
FIFO interrupt disabled and its timestamp counter reset to zero, then
emits EC_HOST_EVENT_INTERFACE_READY.

Without handling this event, cros_ec_sensorhub_ring retains stale 32-bit
overflow tracking offsets, median timestamp filter history, and batch
state from before the reset, and FIFO interrupts remain disabled.

Handle EC_HOST_EVENT_INTERFACE_READY in cros_ec_sensorhub_event() by
clearing the overflow, filter, batch, and future-timestamp tracking
state, resetting CROS_EC_SENSOR_LAST_TS, and re-enabling the sensor FIFO
interrupt via cros_ec_sensorhub_ring_fifo_enable(). Set
notifier.priority to -1 so cros_ec_ready_event() (priority 0) refreshes
EC protocol state first while the FIFO is still reset and re-enabled
before individual IIO sensor drivers restore their configuration.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 35 ++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index 448f11ba5e62..9409633f1665 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -978,6 +978,32 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
+		memset(&sensorhub->overflow_a, 0, sizeof(sensorhub->overflow_a));
+		memset(&sensorhub->overflow_b, 0, sizeof(sensorhub->overflow_b));
+		memset(&sensorhub->filter, 0, sizeof(sensorhub->filter));
+		if (sensorhub->tight_timestamps)
+			memset(sensorhub->batch_state, 0,
+			       sensorhub->sensor_num *
+			       sizeof(*sensorhub->batch_state));
+		sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
+			cros_ec_get_time_ns();
+		sensorhub->future_timestamp_count = 0;
+		sensorhub->future_timestamp_total_ns = 0;
+		mutex_unlock(&sensorhub->cmd_lock);
+
+		ret = cros_ec_sensorhub_ring_fifo_enable(sensorhub, true);
+		if (ret)
+			dev_warn(sensorhub->dev,
+				 "Failed to re-enable FIFO after reset: %d\n",
+				 ret);
+		return NOTIFY_OK;
+	}
+
 	if (ec_dev->event_data.event_type != EC_MKBP_EVENT_SENSOR_FIFO)
 		return NOTIFY_DONE;
 
@@ -1082,8 +1108,15 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state first, while FIFO state is still reset and re-enabled
+	 * before individual IIO sensor drivers (priority -2) restore their
+	 * configuration on reset.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798484828;
	b=ZGEv6J0r8TgMnMmET2i32vM3qkGyngxbR38CruEUXc3cPnfxl0VLQThyD7KIAvJbe6j+
	 WxtSTyTA9XgKrQVL3JpfFALRZI9rPjrKyysveEViaOduDx+oONWvFNeSgp+2vxb9k2eAY
	 nkZuV8I3BvFPQM6ZSqJpnqKN8uBXqcHMc/2l6yHgDl/3nOeNN2s7wSDw+2LDJ2MZgAGbk
	 aPiu9oNwIg6owpObm7pR2EoiII1bb9XRzcznNfgl5jxAT9pTke5QwPNeqTTw8LgdkQaaG
	 eDYHG55+ZC2U0n+dqyMzgPIdxF+xaguzWrBfA3ZmaGQEtA1e7b5lgd7Xe+vE5CRre0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
	b=t8p629xdT/hVHDS3LS1CfPjdBZQqSx8roH31Y0uc6VyEjo/UqNcY1V8quSAUs3mbkM+j
	 S7yLkIGvh4yaOCT25W5zJdnSGIHX+jOQ75DPjM0zxo459S7mcKbhFX+UosU9DcQIGUEpD
	 ZMJcCKTuLWFDryBKPcwsIoXd3jOh0EhFzKrhRriOPmA+hFQKLQpS6rVPuvsIRUiAe3JmA
	 907yNh3POuqhPKZzrJ4T9DNMuI79iC/pZ0ncTM0Byo9sZAoYdETfvR8FqWh0xSsbzzIks
	 Nt7vwYbmrC72UpiuEMSmJuYxrmdL/bzNVXWwhQge2+fdPdgGfiGlckGQ70aDwb2QqHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbdmw2VD;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14254606A687
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14254606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--scollyer.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lbdmw2VD
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so181246a91.0
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 11:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798484827; x=1799089627; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=lbdmw2VDSZMScbX0UekSLhTg6KhgnHpPfOcXu9HQKtRgIO8IOo6N3O7Ywnhh1PzXwn
         hUuc8T1bScNYAQOkXRzp/i3Evc4MJgbzKrZSnHc7Eee8Y+5ZtP1D+/BFGE4UoymeUbAa
         yFMJdU5u2dbuhxGhQnBmVG2VRAQCvxXRFTbtWwvnBX7rwnh7rojpVb8edNzRxHjnoZh7
         orJ+3ODvkcUsD0jl7NFhr4OFMsdkEFCERqHR9iOKIbC8pstLCStiAlos6SwPd7sUsiQ9
         K5FcLCeNFTahMTHwLIrNIYVaV7/zcQHKKKrP+g3E5P2xZm58uhD0iRUxy+Rw8adCPWDy
         ZafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484827; x=1799089627;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6a9/oMQ4WxJrfuQDPp2bxixucGIiSluJS9Mb4Qeeno=;
        b=03KFGsGCTMUVTrIKGJUPaDJYy7LZI39SFQSCooqISIdW5BBBkYVQ7PYUZmmsGjEKYw
         YzXlENFByqZLaoJ87HI9yR6g/biZF/dHpYsrEc5M2MSNrhdrPrbYomPtGkjmo0fRO6VJ
         IMSOhSD92m+og1UpkomLTeNQE4lUWpokeH5L7RqvD5FgHBiPZi1/ODsnPP4TVdLor0SH
         p4WlC1R0NgUulLjieUIWvdE24ijr6XyPHApMxDRpUJ8mBPsx19a0xdAKScFm3TcZpgHB
         WIDdPmCYeS3TNNKcCjF6sQzZ5CuDeTzkhv3Et9jeHuU17phiOOI8mRgF4iabWDdU1neK
         LHug==
X-Forwarded-Encrypted: i=1; AL+hErHvOqC43v35SDg3Pcur1yjjD/y9rpsrRLLKOWRMkRWG1zkatro13+CTbH6DzW01ZpF2uhprj+It2Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9NXcRpfwesRFrQw5DEjFuNHt9Wy4PIkuTXCNE1EQ+eaYDFYpj
	qt16HtW6h5C/SWfyXqMjuFFFOFxCLGcMMstoXMNtyhAxjsjTV5OPWciY8fd3RvSUQrms2Ghujcy
	dgVJiwEz2Mb0yYw==
X-Received: from pjxd22.prod.google.com ([2002:a17:90a:c256:b0:3b4:861e:fb4])
 (user=scollyer job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4483:b0:3bb:7cba:a462 with SMTP id 98e67ed59e1d1-3bbbaf8e32amr15220919a91.6.1798484827142;
 Mon, 28 Dec 2026 11:07:07 -0800 (PST)
Date: Mon, 28 Dec 2026 11:06:55 -0800
In-Reply-To: <20261228190656.3444885-1-scollyer@google.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261228190656.3444885-1-scollyer@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228190656.3444885-2-scollyer@google.com>
Subject: [PATCH v2 1/2] platform/chrome: sensorhub: Reset FIFO state on EC_HOST_EVENT_INTERFACE_READY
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
EC protocol state before this handler runs.

Signed-off-by: Scott Collyer <scollyer@google.com>
---
 .../platform/chrome/cros_ec_sensorhub_ring.c  | 36 ++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/chrome/cros_ec_sensorhub_ring.c b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
index a2fe7be96ba7..1e6d9a48edbb 100644
--- a/drivers/platform/chrome/cros_ec_sensorhub_ring.c
+++ b/drivers/platform/chrome/cros_ec_sensorhub_ring.c
@@ -1058,6 +1058,35 @@ static int cros_ec_sensorhub_event(struct notifier_block *nb,
 	sensorhub = container_of(nb, struct cros_ec_sensorhub, notifier);
 	ec_dev = sensorhub->ec->ec_dev;
 
+	/*
+	 * Reset FIFO timestamp tracking and re-enable FIFO interrupts after an
+	 * in-place sensor hub reset.
+	 */
+	if (cros_ec_get_host_event(ec_dev) &
+	    EC_HOST_EVENT_MASK(EC_HOST_EVENT_INTERFACE_READY)) {
+		int ret;
+
+		mutex_lock(&sensorhub->cmd_lock);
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
 
@@ -1162,8 +1191,13 @@ int cros_ec_sensorhub_ring_add(struct cros_ec_sensorhub *sensorhub)
 	sensorhub->fifo_timestamp[CROS_EC_SENSOR_LAST_TS] =
 		cros_ec_get_time_ns();
 
-	/* Register the notifier that will act as a top half interrupt. */
+	/*
+	 * Register the notifier that will act as a top half interrupt.
+	 * Use priority -1 so cros_ec_ready_event() (priority 0) refreshes EC
+	 * protocol state before this handler resets and re-enables the FIFO.
+	 */
 	sensorhub->notifier.notifier_call = cros_ec_sensorhub_event;
+	sensorhub->notifier.priority = -1;
 	ret = blocking_notifier_chain_register(&ec->ec_dev->event_notifier,
 					       &sensorhub->notifier);
 	if (ret < 0)
-- 
2.98.0.rc2.307.g244b56dba8-goog


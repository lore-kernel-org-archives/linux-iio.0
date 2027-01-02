Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798910775;
	b=Tqx8bxt6DKWMKNkeZM9GThSiG7qrepxNPtO8Zt1EE22UnFJ31HzxNWiZSpX2TSBP7OwD
	 zpR0sf7pEzsp5JnNRlJbP+bwFa49ZbBdZm34LTJfeRzgTEbCLjfc2lxV/ZbzMG+aYQVrn
	 NFT3Eppn09EdH9tQwV36HJrWr+yaUiH1GiVYxJXUE2vzVn3WxSVYH6LGxF6mNuhDF3fku
	 n+FUpsSh9oyO+MjErW1tgW3Ds75+13YxR+EYuTtn5jueTrcpElgjCii+RF/Yug+9uJAkq
	 0h52K8K1jHyyMP0gC8v7xmdV3fWm1iH6+NognSI/zILpe59+mdPOihS7sGB6xn+MDEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gsbl+hTrsW0DoweUK0bIy3L3yDMZFMk2Xl5hUrW9w4A=;
	b=wCJMCL0bVL0dSFZwL1wBNwOvNYa4I9uChdBdH97CKpZzQn8vG+1lBUAJEX5Y+MQTfW3O
	 qw0i1DSugqcnTn+V+IiiGUcPAA1/NfgBF3ooEC2xs1PdyR9rMHRJH/oAG+ljQP+JYkpe+
	 NMv72q/bwEyP+0URiNIYaCamy1q28hkiINOPqUDFh95xqzDSG8Qp5HDlkU48U897bIsgO
	 1taBh2iP4qAwyeu5rJ+VUmd0i/hQvNOTx24EG+KwA6pu0M3Xq5cdb8gKavK3LHolVcjp9
	 mOaYueOCxPAZzJCyJVIrdTPI8v2V8WCP8vwbaLOjBjKdoP1GV/q1Yu81MH6e7QPffPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2bNt+xY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BAA606A689
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 17:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2bNt+xY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798910775;
	b=VjCoWriJV7Y721QiixH5UjK4byIm8P5+yYpDXqwspHhDoiOnyn9B06OgHLtl4Tu5GjQJ
	 8jhrAaqQ9bhfyBZuZ38Pj9+smKzCbDNFWpIzOXChHHf8egPjEPhzuytbVYAomizXldanf
	 EEpGtov6TqilKkqzV2FloEtcUq6gns4u6qE+hw4RlOpN+DZcnglmXYhknTPJ48e2P6xGx
	 8qLEK9E0oK+FIaxOjDWlHqNtxFS+DT5e2zvEbbJ/Qp3aL7MMgRwHQBxnWThsyvHZCbmIZ
	 rK2BN7Xx2wBvblwULa0zoVYgiGvieL3EfYgPXmWtshAaPoQ8qDFSDwHE3aVKXjqWGAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gsbl+hTrsW0DoweUK0bIy3L3yDMZFMk2Xl5hUrW9w4A=;
	b=p8ilHR3wrGevgNPmsbclocmbjVRiJlzq67j+sFAXFVTVrVOHbvqkyr0tP1bI0O+2QVzp
	 H6MDIJRona5Xtky9cRk3fGKtdKlhC99LxFZz0CyTT4pml0yyFkB4gM+JgUzD2vq9NZTmV
	 LVQZQ+cRhneNRba9OIDk4rFfZBwmRJHmF0y6lhosDU8EErh/HTbXHBtWMh8/7DneBmGxv
	 dA7vKo5+m4zrLT5qIBbpL2HaW7HbQyim3euWVuadAVZP1rqkSu+Dm9GM6Emzw/wKS+Cag
	 BMN+fHNZ+T7/ecQU6RJtFaLJ//spOiaqaaa4+5+8dxrE44nE4XQDnGKQvDwMXqwaRmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF4831F000CA;
	Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910775;
	bh=gsbl+hTrsW0DoweUK0bIy3L3yDMZFMk2Xl5hUrW9w4A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k2bNt+xYMhwxLFlRCqHuFMgcG21U+8rZBwrswwZCTKR+cHIzECPO2AenDrFrnYJea
	 MbS7UYLX+MtFrRFTHBrU4bzyRdNPzwr537dSPZEUwvLr7lUg12HS1enk1aj4jLaU92
	 Cw8MWuFhkdh3MoP+HbrdKq/epIP81vqtrsHblfvBjOy8lmMp2n2IwvrK16aR9MApd/
	 CAcjO/qzXr/1KE1lkq41vr7+kQu241+3oqMWpCDI36IrzkEtYw4ZjspN9tiEuNwVG+
	 4j5k2+V2I59/E3VPih9Zsnq05SIXJe/M++uhqxuGVwQngnuNuW3xtXt4ss1X7Op78T
	 UL8iHsiAgDwyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D1CD59680;
	Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 12:25:51 -0500
Subject: [PATCH 3/3] iio: amplifiers: hmc425a: use guard(mutex) and
 scoped_guard() for locking
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270102-iio-guard-mutex-series-v1-3-53fb28228eef@mailum.com>
References: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
In-Reply-To: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Andreas Klinger <ak@it-klinger.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798910767; l=2968;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=OWg8J7peCaZLyq8bn6mGyeKKPB4ruF/g5skkoCxRu5Q=;
 b=nRr0OU8Z2+0jjCGtDqz9TK88h6QRSpsXYXKtaPQZTGCWeonAzqgBK83FhBjhYb4vkMXaBbcu2
 Nzs5FPlcw1uDWaChHEpTAHvqpAdSEzqpM2xweL0oYPsrrGg60gdBzTb
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Replace manual mutex_lock() and mutex_unlock() calls with guard(mutex)
and scoped_guard(mutex) in the read, write, and powerdown callbacks.
This lets each branch return directly instead of breaking out to a
shared unlock dance at the bottom of the function. As a bonus, nobody
can accidentally add a new early return later and leave the mutex
locked forever.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/iio/amplifiers/hmc425a.c | 42 +++++++++++++++++++---------------------
 1 file changed, 20 insertions(+), 22 deletions(-)

diff --git a/drivers/iio/amplifiers/hmc425a.c b/drivers/iio/amplifiers/hmc425a.c
index 85bfc8dcc5fb00b0b0753ceee5bfae90b7dd171a..094ee64a70f22b9b51f4dfabbb430ad37c242d54 100644
--- a/drivers/iio/amplifiers/hmc425a.c
+++ b/drivers/iio/amplifiers/hmc425a.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/bitops.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -15,6 +16,7 @@
 #include <linux/kernel.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/slab.h>
@@ -171,20 +173,18 @@ static int hmc425a_read_raw(struct iio_dev *indio_dev,
 	struct hmc425a_state *st = iio_priv(indio_dev);
 	int ret;
 
-	mutex_lock(&st->lock);
+	guard(mutex)(&st->lock);
+
 	switch (m) {
 	case IIO_CHAN_INFO_HARDWAREGAIN:
 		ret = code_to_gain_dB(st, val, val2);
 		if (ret)
-			break;
-		ret = IIO_VAL_INT_PLUS_MICRO_DB;
-		break;
+			return ret;
+
+		return IIO_VAL_INT_PLUS_MICRO_DB;
 	default:
-		ret = -EINVAL;
+		return -EINVAL;
 	}
-	mutex_unlock(&st->lock);
-
-	return ret;
 };
 
 static int hmc425a_write_raw(struct iio_dev *indio_dev,
@@ -194,22 +194,19 @@ static int hmc425a_write_raw(struct iio_dev *indio_dev,
 	struct hmc425a_state *st = iio_priv(indio_dev);
 	int code = 0, ret;
 
-	mutex_lock(&st->lock);
+	guard(mutex)(&st->lock);
+
 	switch (mask) {
 	case IIO_CHAN_INFO_HARDWAREGAIN:
 		ret = gain_dB_to_code(st, val, val2, &code);
 		if (ret)
-			break;
-		st->gain = code;
+			return ret;
 
-		ret = hmc425a_write(indio_dev, st->gain);
-		break;
+		st->gain = code;
+		return hmc425a_write(indio_dev, st->gain);
 	default:
-		ret = -EINVAL;
+		return -EINVAL;
 	}
-	mutex_unlock(&st->lock);
-
-	return ret;
 }
 
 static int hmc425a_write_raw_get_fmt(struct iio_dev *indio_dev,
@@ -254,11 +251,12 @@ static ssize_t ltc6373_write_powerdown(struct iio_dev *indio_dev,
 	if (ret)
 		return ret;
 
-	mutex_lock(&st->lock);
-	st->powerdown = powerdown;
-	code = (powerdown) ? LTC6373_SHUTDOWN : st->gain;
-	hmc425a_write(indio_dev, code);
-	mutex_unlock(&st->lock);
+	scoped_guard(mutex, &st->lock) {
+		st->powerdown = powerdown;
+		code = (powerdown) ? LTC6373_SHUTDOWN : st->gain;
+		hmc425a_write(indio_dev, code);
+	}
+
 	return len;
 }
 

-- 
2.47.3



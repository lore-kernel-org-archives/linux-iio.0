Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798910775;
	b=KW9IAAP/GN2crvOrz7OC7+GoOaKB9EN2N5Fnm2a/zA4bLoR4i93At82c+IdzZihZt9o5
	 c+RQlUaT7eR4z1l3u5CULPmKaavmcsGlzg+bbxx054zcv8UhBpDyv8vJ30kHU49sf2dia
	 wiXkRxrRMI026/B6yNiLsbgAHLHRYK6v7wQ69Q62iZE3hLxyf+bbHvdcAUGImokdxCFnA
	 HZL5uN6/EYvEptT3YbG3cLSWUQN1NM1PZR+d6NTLETUTZd/Hm7OcdZFjSxkpuqD1fdC2b
	 NAYNylKu6R/GEgrUuw933Xn1jnpL6/sHxH+VC567wmXoVc6TMLeiUQ23zSBwdX1D2Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798910775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mLIolOYsD7iid0cImcBKGCIrYocpcCO/HJUVVsXMurU=;
	b=qV+FY1KN8XW1oD1sEAC+lgE+h0kcQ+tAynhNAZeerJactYwnaC4wMlPCELjaow3nfY+R
	 xgbbtYkH66+On0KKt3FCwvjD/UvAXW7KhqqViAlI4h2sX4afcSTbPegQb7z4prKOB6B52
	 kNM5Uu2ZQgw5lVPCgb5IbcbM9qmtuFzaayioE8f1EIJTWjNC3bVuXMppzbpuH53z7QW6z
	 Ui8e7NYmrVmsD/eKqFyiZbQ1lq/lHEd3HSNuwXyd10XiOFjBq0thaw2oHHZM5p6hkhC83
	 IaXrvjEpWK4zPtJjTz5Cz9xhFLTRrioAOsKW1meAlOY/uuvaK3OhUrRBuKJ3P4COmHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJrQ4ufw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F3A0606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 17:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJrQ4ufw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798910774;
	b=SWzhrYC/RJY5J+WHC00XYW3D8IIn6+dF6ovAUYFo0LaFekz5qWF4Q9YTjeEca9O6yXcN
	 5GtZid7hzQQPM8hec+0hklIel2SnJHUR2VyoCS12SKCsN+kDCS+KeB6T7xLxnSbjbQL1R
	 mz+Lew3bm5QG2Eo0sfG7e6Lr7zXxsuqMEKVg/ypJRGQYl41HXRbi0vjsIbWhqkOBAHqBc
	 qF/ws9mnK4B5YUBHzKrQK9a/aX7e2qU3NmAMySLFDVHEPxV6XXqedcpDXha+E3TMDeeAS
	 8GwTlS9S22TC56uOTfBasCoVvD2rt6ieaUyLmUl29sRmwi2sHdHd5DcNeknaGGkKiWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798910774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mLIolOYsD7iid0cImcBKGCIrYocpcCO/HJUVVsXMurU=;
	b=TCxZVn0nNOJ/xfSNsrgVk2muZ03o+MGmDX8aTM8dUdMk2Og0J3kA/ZlHUL58mg49E5Es
	 pJZFw6pvrjTt41hatZQtUL5FmmAaDOg7gcdjlloPo0c7Oby2S9n22Xx7hmk1DTf2RRGZg
	 eCwPyU34gpHgvyhWVJ/GWfWkz3A4K608HEHboxI6mdsFiCywMQfNWJGhr1LJ/8XQU6nWJ
	 dviDAFkYUk0R65vLsuxoV57rPyThbNY6so95yJxhNFl4y1RL5Q4P0H8umG0w6iGU8OFHd
	 BrH4qtZq/M/Rtl3ptJHSJannLryLiz0EeM9GmIycegk4fq4fiyvu8594OF7OcM+po4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6460C1F000D2;
	Sat,  2 Jan 2027 17:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798910774;
	bh=mLIolOYsD7iid0cImcBKGCIrYocpcCO/HJUVVsXMurU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TJrQ4ufw/lny0OzSyU2cGgeEtIBXRK1ZhMxg6Z7qgcicrutoVzrQPHHoWeToKqbgo
	 FnYJlCn8EecCiBehl9g8K/I2fsAdZsxE0mGXSEaD0FPp8XAFp/WWmtHrVAYrbEEDuu
	 4Iy0r5t6A6DFsu1DCCPhg12TmIlp8BGcdtR3FV3K39oeBvwkCfEuaM9z6StyInOi8h
	 7hilZl6oKyg9xzxdRKPIDpdnv02NO1JvRIn2sx4z1NgUGD/SxIsgnWUKzPi+BT899j
	 pda6CwcCfxAFmG+agJkJvTVRFyqZU8qOdtpyEqL5ljRmz78BTGVTJmCPjAgwiVaOF8
	 T0+imHIutsQ1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6A0859672;
	Sat,  2 Jan 2027 17:26:13 +0000 (UTC)
From: Joseph Morse via B4 Relay <devnull+still_.mailum.com@kernel.org>
Date: Sat, 02 Jan 2027 12:25:49 -0500
Subject: [PATCH 1/3] iio: resolver: ad2s90: use guard(mutex) for locking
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
Message-Id: <20270102-iio-guard-mutex-series-v1-1-53fb28228eef@mailum.com>
References: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
In-Reply-To: <20270102-iio-guard-mutex-series-v1-0-53fb28228eef@mailum.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Andreas Klinger <ak@it-klinger.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 Joseph Morse <still_@mailum.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798910767; l=1926;
 i=still_@mailum.com; h=from:subject:message-id;
 bh=qvn7ledfw3BU6+5Fn/CnYse3qhZ8tM3KeHKk+Xcqw4Y=;
 b=kR768Wn4xJ4enW8QX+nL0cbp9eeZ0DhT3XNP3LRpD980js2td0JFxWWYKiZQzuQOjB/AhH9UM
 S54HNtcYRI6DoaCvd8V75V8gfhxzMdkH4i826/9zGftsuCWSqgE44dk
X-Developer-Key: i=still_@mailum.com; a=ed25519;
 pk=d7bcGc+qnTDxWd1aJoR3V3NFdLQI+2CPCFcfY0+641o=
X-Endpoint-Received: by B4 Relay for still_@mailum.com/default with
 auth_id=2077
X-Original-From: Joseph Morse <still_@mailum.com>
Reply-To: still_@mailum.com
Content-Transfer-Encoding: 7bit

From: Joseph Morse <still_@mailum.com>

Replace the manual mutex_lock() and mutex_unlock() calls in
ad2s90_read_raw() with guard(mutex). Right now, the IIO_CHAN_INFO_RAW
case has to remember to unlock st->lock in two separate places: once if
spi_read() fails and again after unpacking the angle value. With
guard(mutex), the compiler handles unlocking automatically as soon as
execution leaves the scope. That lets the error path return directly
without repeating cleanup boilerplate. It also keeps the lock lifetime
obvious when reading the switch statement from top to bottom. Best of
all, nobody editing this function later can accidentally add a new early
return and leave the mutex locked until the next reboot. Include
linux/cleanup.h so guard() is available.

Signed-off-by: Joseph Morse <still_@mailum.com>
---
 drivers/iio/resolver/ad2s90.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/resolver/ad2s90.c b/drivers/iio/resolver/ad2s90.c
index b7a2dcc42871157141d870556c6a5c51ee036154..98c8e3fdbe6ed9fa32be5e85b83b71a16499514a 100644
--- a/drivers/iio/resolver/ad2s90.c
+++ b/drivers/iio/resolver/ad2s90.c
@@ -5,6 +5,7 @@
  * Copyright (c) 2010-2010 Analog Devices Inc.
  */
 #include <linux/types.h>
+#include <linux/cleanup.h>
 #include <linux/mutex.h>
 #include <linux/device.h>
 #include <linux/spi/spi.h>
@@ -46,16 +47,13 @@ static int ad2s90_read_raw(struct iio_dev *indio_dev,
 		*val2 = 12;
 		return IIO_VAL_FRACTIONAL_LOG2;
 	case IIO_CHAN_INFO_RAW:
-		mutex_lock(&st->lock);
+		guard(mutex)(&st->lock);
+
 		ret = spi_read(st->sdev, st->rx, 2);
-		if (ret < 0) {
-			mutex_unlock(&st->lock);
+		if (ret < 0)
 			return ret;
-		}
-		*val = (((u16)(st->rx[0])) << 4) | ((st->rx[1] & 0xF0) >> 4);
-
-		mutex_unlock(&st->lock);
 
+		*val = (((u16)(st->rx[0])) << 4) | ((st->rx[1] & 0xF0) >> 4);
 		return IIO_VAL_INT;
 	default:
 		break;

-- 
2.47.3


